import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/geo.dart';
import '../../core/models.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import 'team_controller.dart';

/// Icône de chaque type d'alerte.
const alertIcons = <String, IconData>{
  'signal_lost': Icons.wifi_off_rounded,
  'immobile': Icons.do_not_step_rounded,
  'low_battery': Icons.battery_alert_rounded,
  'mocked': Icons.gpp_maybe_outlined,
  'out_of_zone': Icons.wrong_location_rounded,
  'late_start': Icons.wb_twilight_rounded,
  'sos': Icons.sos_rounded,
};

/// Libellé traduit d'un type d'alerte.
String alertLabelOf(String type, L l) => switch (type) {
  'signal_lost' => l.signalLost,
  'immobile' => l.immobileWord,
  'low_battery' => l.lowBattery,
  'mocked' => l.simulatedPosition,
  'out_of_zone' => l.outOfZoneWord,
  'late_start' => l.dayNotStartedAlert,
  'sos' => l.securityAlert,
  _ => l.alertWord,
};

/// Libellé court d'une pastille : « Batterie 12 % », « Hors zone · 2,6 km ».
String _chipLabel(AgentAlert a, L l) => switch (a.type) {
  'low_battery' => l.batteryPercent('${a.data['percent']}'),
  'out_of_zone' => l.outsideZoneDist(
    formatMeters((a.data['maxDistanceM'] as num? ?? 0).toDouble()),
  ),
  'sos' => l.securityAlert,
  'late_start' => l.notStartedShort,
  _ => alertLabelOf(a.type, l),
};

/// Alertes d'un même agent, la plus ancienne d'abord.
class _AgentAlerts {
  _AgentAlerts(this.alerts);

  final List<AgentAlert> alerts;

  AgentAlert get first => alerts.first;
  String get agentId => first.agentId;
  String get name => first.agentName;
  String get initials => name
      .split(' ')
      .where((w) => w.isNotEmpty)
      .take(2)
      .map((w) => w[0].toUpperCase())
      .join();
  DateTime get since =>
      alerts.map((a) => a.startedAt).reduce((a, b) => a.isBefore(b) ? a : b);
  AgentAlert? get acknowledged =>
      alerts.where((a) => a.acknowledgedAt != null).firstOrNull;
  List<AgentAlert> get toAcknowledge =>
      alerts.where((a) => a.isOpen && a.acknowledgedAt == null).toList();
  String? get dayId => alerts.map((a) => a.dayId).nonNulls.firstOrNull;
}

List<_AgentAlerts> _byAgent(List<AgentAlert> alerts) {
  final groups = <String, List<AgentAlert>>{};
  for (final a in alerts) {
    (groups[a.agentId] ??= []).add(a);
  }
  final list = [
    for (final g in groups.values)
      _AgentAlerts(g..sort((a, b) => a.startedAt.compareTo(b.startedAt))),
  ];
  // Alertes sécurité d'abord, puis à prendre en charge, puis les plus anciennes.
  list.sort((a, b) {
    final sos = (b.alerts.any((x) => x.isSos && x.isOpen) ? 1 : 0).compareTo(
      a.alerts.any((x) => x.isSos && x.isOpen) ? 1 : 0,
    );
    if (sos != 0) return sos;
    final todo = (b.toAcknowledge.isNotEmpty ? 1 : 0).compareTo(
      a.toAcknowledge.isNotEmpty ? 1 : 0,
    );
    return todo != 0 ? todo : a.since.compareTo(b.since);
  });
  return list;
}

/// « 12 min », « 1 h 05 ».
String _duration(DateTime from, [DateTime? to]) {
  final minutes = (to ?? DateTime.now())
      .difference(from)
      .inMinutes
      .clamp(1, 1 << 20);
  return minutes < 60
      ? '$minutes min'
      : '${minutes ~/ 60} h ${(minutes % 60).toString().padLeft(2, '0')}';
}

/// Détail lisible, selon le type.
String alertDetail(AgentAlert a, L l) {
  final d = a.data;
  return switch (a.type) {
    'signal_lost' =>
      (d['lastPositionAt'] == null
              ? l.noPositionReceived
              : l.lastPositionAtTime(
                  formatTime(
                    DateTime.parse(d['lastPositionAt'] as String).toLocal(),
                  ),
                )) +
          (d['web'] == true ? l.webLeftSuffix : ''),
    'immobile' => l.withinRadiusSince(
      '${d['radiusM']}',
      formatTime(DateTime.parse(d['since'] as String).toLocal()),
    ),
    'low_battery' => l.batteryAt('${d['percent']}'),
    'mocked' =>
      d['reason'] == 'teleport'
          ? l.impossibleMove(
              ((d['distanceM'] as num? ?? 0) / 1000)
                  .toStringAsFixed(1)
                  .replaceAll('.', ','),
              '${d['seconds']}',
            )
          : l.fakeGpsApp,
    'out_of_zone' => l.outsideZoneUpTo(
      (d['zoneName'] as String?) ?? l.hisZoneWord,
      formatMeters((d['maxDistanceM'] as num? ?? 0).toDouble()),
    ),
    'late_start' => l.expectedStartAt('${d['expectedAt']}'),
    'sos' => [
      if (d['message'] is String && (d['message'] as String).isNotEmpty)
        l.quotedComment(d['message'] as String)
      else
        l.helpRequest,
      if (a.position == null) l.positionUnavailable,
      if (d['cancelled'] == true) l.cancelledByAgent,
      if (d['closingNote'] is String) l.closedQuote(d['closingNote'] as String),
    ].join(' · '),
    _ => '',
  };
}

/// Alertes en cours, relues régulièrement (elles se ferment d'elles-mêmes).
class OpenAlertsController extends AsyncNotifier<List<AgentAlert>> {
  Timer? _timer;

  @override
  Future<List<AgentAlert>> build() {
    _timer?.cancel();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => unawaited(refresh()),
    );
    ref.onDispose(() => _timer?.cancel());
    return ref.read(repositoryProvider).alerts();
  }

  Future<void> refresh() async {
    final next = await AsyncValue.guard(
      () => ref.read(repositoryProvider).alerts(),
    );
    if (next.hasValue || !state.hasValue) state = next;
  }

  /// « Je m'en occupe » sur toutes les alertes en cours d'un agent, avec la même note.
  Future<void> acknowledge(Iterable<String> ids, String? note) async {
    for (final id in ids) {
      await ref.read(repositoryProvider).acknowledgeAlert(id, note: note);
    }
    await refresh();
  }
}

final openAlertsProvider =
    AsyncNotifierProvider<OpenAlertsController, List<AgentAlert>>(
      OpenAlertsController.new,
    );

final resolvedAlertsProvider = FutureProvider.autoDispose<List<AgentAlert>>(
  (ref) => ref.read(repositoryProvider).alerts(status: 'resolved'),
);

/// Centre d'alertes du chef : une carte par agent, ses alertes en pastilles.
class AlertsScreen extends ConsumerStatefulWidget {
  const AlertsScreen({super.key});

  @override
  ConsumerState<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends ConsumerState<AlertsScreen> {
  var _open = true;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final open = ref.watch(openAlertsProvider);
    final query = _open ? open : ref.watch(resolvedAlertsProvider);
    final text = Theme.of(context).textTheme;
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Scaffold(
      appBar: AppBar(title: Text(l.alertsWord)),
      body: RefreshIndicator(
        onRefresh: () async {
          if (_open) {
            await ref.read(openAlertsProvider.notifier).refresh();
          } else {
            ref.invalidate(resolvedAlertsProvider);
          }
        },
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            0,
            Space.page,
            Space.xxxl,
          ),
          children: [
            AppSegmented<bool>(
              selected: _open,
              segments: {
                true:
                    '${l.inProgressWord}${open.value == null ? '' : ' (${open.value!.length})'}',
                false: l.reclosedWord,
              },
              onChanged: (v) => setState(() => _open = v),
            ),
            ...query.when(
              loading: () => const [
                Padding(
                  padding: EdgeInsets.only(top: Space.xxxl),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
              error: (e, _) => [
                const SizedBox(height: Space.md),
                InfoBanner(
                  icon: Icons.wifi_off_rounded,
                  message: ApiException.from(e).message,
                ),
              ],
              data: (items) {
                if (items.isEmpty) return [_Empty(open: _open)];
                final groups = _byAgent(items);
                final taken = groups
                    .where((g) => g.acknowledged != null)
                    .length;
                return [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Space.xs,
                      Space.lg,
                      Space.xs,
                      Space.sm,
                    ),
                    child: Text(
                      _open
                          ? l.agentsToWatch(groups.length) +
                                (taken > 0 ? l.takenCareSuffix(taken) : '')
                          : l.lastSevenDays,
                      style: text.bodySmall?.copyWith(color: muted),
                    ),
                  ),
                  for (final g in groups) _AgentCard(group: g, open: _open),
                ];
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.open});

  final bool open;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: Space.xxxl * 2),
      child: Column(
        children: [
          Icon(
            open ? Icons.verified_outlined : Icons.history_rounded,
            size: 44,
            color: open
                ? toneColor(context, Tone.success)
                : Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: Space.md),
          Text(
            open ? l.noOpenAlerts : l.noClosedAlerts,
            style: text.titleMedium,
          ),
          const SizedBox(height: Space.xs),
          Text(
            open ? l.allGoodField : l.nothingSevenDays,
            style: text.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Pastille d'une alerte : icône et libellé court.
class _AlertChip extends StatelessWidget {
  const _AlertChip({required this.alert, required this.active});

  final AgentAlert alert;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final color = active
        ? toneColor(context, Tone.danger)
        : Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      padding: const EdgeInsets.fromLTRB(7, 3, 9, 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(Radii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            alertIcons[alert.type] ?? Icons.warning_rounded,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              _chipLabel(alert, l),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// Une carte par agent : avatar, depuis quand, pastilles, prise en charge.
class _AgentCard extends ConsumerWidget {
  const _AgentCard({required this.group, required this.open});

  final _AgentAlerts group;
  final bool open;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final g = group;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final ack = g.acknowledged;
    final pending = open && g.toAcknowledge.isNotEmpty;
    final subtitle = open
        ? l.sinceDuration(_duration(g.since))
        : l.dateAtTime(formatShortDate(g.since), formatTime(g.since));

    return Padding(
      padding: const EdgeInsets.only(bottom: Space.sm),
      child: SurfaceCard(
        onTap: () => _showAgentAlerts(context, g, open: open),
        semanticLabel: l.agentAlertsSemantics(
          g.name,
          g.alerts.map((a) => _chipLabel(a, l)).join(', '),
        ),
        padding: const EdgeInsets.fromLTRB(
          Space.lg,
          Space.md,
          Space.sm,
          Space.md,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                StatusAvatar(
                  initials: g.initials,
                  ringColor: pending
                      ? toneColor(context, Tone.danger)
                      : open
                      ? toneColor(context, Tone.warning)
                      : scheme.outline,
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.name, style: text.titleSmall),
                      Text(
                        subtitle,
                        style: text.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
            const SizedBox(height: Space.sm),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final a in g.alerts)
                  _AlertChip(alert: a, active: a.isOpen),
              ],
            ),
            if (ack != null) ...[
              const SizedBox(height: Space.sm),
              Row(
                children: [
                  Icon(
                    Icons.pan_tool_alt_outlined,
                    size: 15,
                    color: scheme.primary,
                  ),
                  const SizedBox(width: Space.xs),
                  Expanded(
                    child: Text(
                      l.handlingBy(
                        ack.acknowledgedBy ?? '',
                        formatTime(ack.acknowledgedAt!),
                      ),
                      style: text.bodySmall?.copyWith(color: scheme.primary),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Future<void> _showAgentAlerts(
  BuildContext context,
  _AgentAlerts group, {
  required bool open,
}) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,
  isScrollControlled: true,
  backgroundColor: Theme.of(context).colorScheme.surface,
  builder: (_) => _AgentAlertsSheet(group: group, open: open),
);

/// Détail des alertes d'un agent et actions : je m'en occupe, carte, appel.
class _AgentAlertsSheet extends ConsumerStatefulWidget {
  const _AgentAlertsSheet({required this.group, required this.open});

  final _AgentAlerts group;
  final bool open;

  @override
  ConsumerState<_AgentAlertsSheet> createState() => _AgentAlertsSheetState();
}

class _AgentAlertsSheetState extends ConsumerState<_AgentAlertsSheet> {
  final _note = TextEditingController();
  var _saving = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _acknowledge() async {
    final l = L.of(context);
    setState(() => _saving = true);
    try {
      await ref
          .read(openAlertsProvider.notifier)
          .acknowledge(widget.group.toAcknowledge.map((a) => a.id), _note.text);
      if (!mounted) return;
      Navigator.pop(context);
      showMessage(context, l.alertsTakenCare);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) {
        setState(() => _saving = false);
        showMessage(context, e.message, error: true);
      }
    }
  }

  Future<void> _close(AgentAlert alert) async {
    final l = L.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(repositoryProvider).closeAlert(alert.id, note: _note.text);
      await ref.read(openAlertsProvider.notifier).refresh();
      if (!mounted) return;
      Navigator.pop(context);
      showMessage(context, l.alertClosedInformed);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) {
        setState(() => _saving = false);
        showMessage(context, e.message, error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final g = widget.group;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final phone =
        ref.watch(teamProvider).value?.members[g.agentId]?.phone ??
        g.first.agentPhone;
    final sos = g.alerts.where((a) => a.isSos && a.isOpen).firstOrNull;
    final todo = widget.open && g.toAcknowledge.isNotEmpty;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        Space.page,
        0,
        Space.page,
        Space.xl + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              StatusAvatar(
                initials: g.initials,
                ringColor: todo
                    ? toneColor(context, Tone.danger)
                    : scheme.outline,
                size: 44,
              ),
              const SizedBox(width: Space.md),
              Expanded(child: Text(g.name, style: text.headlineSmall)),
            ],
          ),
          GroupedList(
            header: widget.open ? l.inProgressWord : l.reclosedWord,
            indent: Space.lg,
            children: [
              for (final a in g.alerts)
                ListRow(
                  leading: IconSquircle(
                    icon: alertIcons[a.type] ?? Icons.warning_rounded,
                    color: a.isOpen
                        ? toneColor(context, Tone.danger)
                        : scheme.onSurfaceVariant,
                    size: 28,
                    solid: true,
                  ),
                  title: alertLabelOf(a.type, l),
                  subtitle: alertDetail(a, l),
                  value: a.isOpen
                      ? _duration(a.startedAt)
                      : _duration(a.startedAt, a.resolvedAt),
                ),
            ],
          ),
          if (g.acknowledged case final ack?)
            Padding(
              padding: const EdgeInsets.only(top: Space.md),
              child: InfoBanner(
                icon: Icons.pan_tool_alt_outlined,
                tone: Tone.info,
                message:
                    l.handlingSince(
                      ack.acknowledgedBy ?? '',
                      formatTime(ack.acknowledgedAt!),
                    ) +
                    (ack.note == null ? '' : l.noteQuoteSuffix(ack.note!)),
              ),
            ),
          if (todo) ...[
            const SizedBox(height: Space.lg),
            TextField(
              controller: _note,
              maxLength: 300,
              minLines: 1,
              maxLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.whatYouDidOptional,
                hintText: l.ackNoteHint,
              ),
            ),
            const SizedBox(height: Space.sm),
            PillButton(
              label: l.iHandleIt,
              icon: Icons.pan_tool_alt_outlined,
              loading: _saving,
              onPressed: _saving ? null : _acknowledge,
            ),
          ],
          if (widget.open && sos != null) ...[
            const SizedBox(height: Space.sm),
            if (sos.position case final p?)
              PillButton(
                label: l.seePosition,
                icon: Icons.location_on_outlined,
                style: PillStyle.tonal,
                onPressed: () => launchUrl(
                  Uri.parse('https://www.google.com/maps?q=${p.lat},${p.lng}'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            const SizedBox(height: Space.sm),
            PillButton(
              label: l.closeAlertSafe,
              icon: Icons.verified_user_outlined,
              style: PillStyle.danger,
              loading: _saving,
              onPressed: _saving ? null : () => _close(sos),
            ),
          ],
          if (widget.open && (g.dayId != null || phone != null)) ...[
            const SizedBox(height: Space.sm),
            Row(
              children: [
                if (g.dayId != null)
                  Expanded(
                    child: PillButton(
                      label: l.navMap,
                      icon: Icons.map_outlined,
                      style: PillStyle.tonal,
                      onPressed: () {
                        Navigator.pop(context);
                        context.go('/map?agent=${g.agentId}');
                      },
                    ),
                  ),
                if (g.dayId != null && phone != null)
                  const SizedBox(width: Space.sm),
                if (phone != null)
                  Expanded(
                    child: PillButton(
                      label: l.callWord,
                      icon: Icons.call_outlined,
                      style: PillStyle.tonal,
                      onPressed: () => launchUrl(
                        Uri(
                          scheme: 'tel',
                          path: phone.replaceAll(RegExp(r'[^0-9+]'), ''),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
