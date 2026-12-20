import '../safety/sos.dart';
import 'week_screen.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/platform.dart';
import '../../core/api_client.dart';
import '../../core/branding.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/providers.dart';
import '../../core/tracking.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../widgets/brand_header.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import 'day_controller.dart';
import 'location_consent.dart';
import 'zone_map.dart';
import 'zone_picker.dart';
import '../profile/my_team.dart';
import '../missions/rejected_submissions.dart';
import '../van_sales/transfer_screens.dart' show DayTransfersCard;

/// Durée de référence d'une journée, pour la barre de progression.

/// Écran principal de l'agent : sa journée, une action à la fois.
class DayScreen extends ConsumerStatefulWidget {
  const DayScreen({super.key});

  @override
  ConsumerState<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends ConsumerState<DayScreen>
    with WidgetsBindingObserver {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Version web : page quittée pendant la journée (le navigateur coupe alors le GPS).
  DateTime? _hiddenAt;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (AppPlatform.isWeb &&
        (state == AppLifecycleState.hidden ||
            state == AppLifecycleState.paused) &&
        ref.read(trackerProvider).isTracking) {
      _hiddenAt ??= DateTime.now();
    }
    if (state == AppLifecycleState.resumed) {
      unawaited(ref.read(dayProvider.notifier).refresh());
      unawaited(ref.read(syncProvider).flush());
      final hiddenAt = _hiddenAt;
      _hiddenAt = null;
      if (hiddenAt != null && mounted) {
        final gap = DateTime.now().difference(hiddenAt);
        if (gap >= const Duration(minutes: 2)) {
          final l = L.of(context);
          showMessage(
            context,
            l.trackingInterrupted(formatDuration(gap)),
          );
        }
      }
    }
  }

  Future<void> _run(Future<void> Function() action, {String? success}) async {
    setState(() => _busy = true);
    try {
      await action();
      if (mounted && success != null) showMessage(context, success);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) showMessage(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _start() async {
    final l = L.of(context);
    final me = ref.read(meProvider);
    final ok = await ensureLocationConsent(
      context,
      ref.read(trackerProvider),
      structure: ref.read(brandingProvider).displayName,
      trackDuringPause: me.trackDuringPause,
    );
    if (!ok) {
      if (mounted) {
        showMessage(
          context,
          l.startNeedLocation,
          error: true,
        );
      }
      return;
    }
    final resuming = ref.read(dayProvider).value?.resumable != null;
    await _run(
      () => ref.read(dayProvider.notifier).act('start'),
      success: resuming ? l.dayResumed : l.dayStarted,
    );
  }

  Future<void> _end() async {
    final l = L.of(context);
    final confirmed = await confirmSheet(
      context,
      title: l.endDayTitle,
      message: l.endDayMessage,
      confirmLabel: l.endDayConfirm,
      destructive: true,
    );
    if (confirmed) {
      await _run(
        () => ref.read(dayProvider.notifier).act('end'),
        success: l.dayEnded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final branding = ref.watch(brandingProvider);
    final me = ref.watch(meProvider);
    final day = ref.watch(dayProvider);

    return Scaffold(
      body: HeroScaffoldBody(
        header: BrandHeader(title: l.myDay),
        onRefresh: () async {
          await ref.read(dayProvider.notifier).refresh();
          await ref.read(syncProvider).flush();
        },
        children: [
          day.when(
            loading: () => const SurfaceCard(
              child: SizedBox(
                height: 300,
                child: Center(child: CircularProgressIndicator()),
              ),
            ),
            error: (e, _) => InfoBanner(
              icon: Icons.wifi_off_rounded,
              message: ApiException.from(e).message,
              action: TextButton(
                onPressed: () => ref.invalidate(dayProvider),
                child: Text(l.retry),
              ),
            ),
            data: (s) => _DayContent(state: s, branding: branding, me: me),
          ),
        ],
      ),
      bottomNavigationBar: day.hasValue
          ? _ActionBar(
              state: day.requireValue,
              busy: _busy,
              zoneRequired: me.zoneRequired,
              // Version web : la structure demande l'app mobile pour la journée suivie.
              mobileOnly: AppPlatform.isWeb && me.requireMobileTracking,
              onChooseZone: () => showZonePicker(
                context,
                currentZoneId: day.requireValue.approved?.zoneId,
              ),
              onStart: _start,
              onPause: () => _run(
                () => ref.read(dayProvider.notifier).act('pause'),
                success: l.pauseStarted,
              ),
              onResume: () => _run(
                () => ref.read(dayProvider.notifier).act('resume'),
                success: l.goodResume,
              ),
              onEnd: _end,
            )
          : null,
    );
  }
}

class _DayContent extends ConsumerWidget {
  const _DayContent({
    required this.state,
    required this.branding,
    required this.me,
  });

  final DayState state;
  final Branding branding;
  final Me me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final zones = ref.watch(availableZonesProvider).value;
    String? zoneName(String? id) => id == null
        ? null
        : zones?.zones.where((z) => z.id == id).firstOrNull?.name;
    final zone = zoneName(state.day?.zoneId ?? state.approved?.zoneId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.isWorking) const OutsideZoneBanner(),
        if (me.isAgent)
          const RejectedSubmissionsBanner(
            padding: EdgeInsets.only(bottom: Space.lg),
          ),
        _StatusCard(
          state: state,
          zoneName: zone,
          target: Duration(minutes: me.workdayMinutes),
        ),
        // Vente en camionnette : un collègue proche en rupture, ma demande, ma part à remettre.
        if (me.isAgent && me.hasVanSales) const DayTransfersCard(),
        if (state.isWorking) const ZoneCard(),
        if (state.isWorking) const _LiveRows(),
        if (state.pending != null ||
            (!state.isWorking && state.approved != null))
          _ZoneGroup(state: state, zoneName: zoneName, me: me),
        if (me.isAgent) const WeekShortcut(),
        // Le bouton d'alerte est dans le profil ; une alerte en cours reste visible ici.
        if (me.isAgent && ref.watch(sosProvider).active) const SosButton(),
        if (!state.isWorking && me.isAgent) const MyTeamCard(),
        if (!state.isWorking && branding.welcomeMessage != null) ...[
          const SizedBox(height: Space.xl),
          _MessageCard(message: branding.welcomeMessage!, branding: branding),
        ],
      ],
    );
  }
}

/// Carte principale : statut, anneau du temps travaillé, repères de la journée.
class _StatusCard extends StatefulWidget {
  const _StatusCard({
    required this.state,
    required this.zoneName,
    required this.target,
  });

  /// Durée de travail attendue de l'agent (objectif du jour).
  final Duration target;

  final DayState state;
  final String? zoneName;

  @override
  State<_StatusCard> createState() => _StatusCardState();
}

class _StatusCardState extends State<_StatusCard> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (widget.state.day?.status == DayStatus.active && mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final day = widget.state.day;
    final resumable = day == null ? widget.state.resumable : null;
    final now = DateTime.now();
    final worked =
        day?.worked(now) ?? Duration(seconds: resumable?.workedSeconds ?? 0);

    final (String label, Color color) = switch (day?.status) {
      DayStatus.active => (l.dayActive, toneColor(context, Tone.success)),
      DayStatus.paused => (l.dayPaused, toneColor(context, Tone.warning)),
      _ when resumable != null => (l.dayInterrupted, scheme.onSurfaceVariant),
      _ => (
        widget.state.approved == null ? l.dayNotStarted : l.dayReadyToStart,
        scheme.onSurfaceVariant,
      ),
    };
    final ringColor = day?.status == DayStatus.paused
        ? toneColor(context, Tone.warning)
        : scheme.primary;
    final paused = day == null
        ? Duration.zero
        : Duration(seconds: day.pausedSeconds) +
              (day.currentPauseStartedAt == null
                  ? Duration.zero
                  : now.difference(day.currentPauseStartedAt!));
    final tabular = const [FontFeature.tabularFigures()];
    // Police agrandie (au-delà de ×1,3) : l'anneau grandit avec le texte qu'il contient et
    // passe au-dessus des informations.
    final scale = MediaQuery.textScalerOf(context).scale(10) / 10;
    final stacked = scale > 1.3;
    final ringSize = 118 * scale.clamp(1.0, 1.7);

    return SurfaceCard(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Statut à gauche, zone à droite ; la zone passe dessous si la place manque.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Space.md,
            runSpacing: Space.sm,
            children: [
              StatusPill(label: label, color: color),
              if (widget.zoneName != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.place_rounded,
                      size: 16,
                      color: scheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        widget.zoneName!,
                        style: text.labelLarge?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: Space.xl),
          // Grande police : l'anneau passe au-dessus des informations au lieu d'être à côté.
          Flex(
            direction: stacked ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: stacked
                ? CrossAxisAlignment.stretch
                : CrossAxisAlignment.center,
            children: [
              Semantics(
                label: l.workedSemantics(
                  formatShortDuration(worked),
                  formatWorkday(widget.target.inMinutes),
                ),
                excludeSemantics: true,
                child: Center(
                  widthFactor: 1,
                  child: ProgressRing(
                    value: worked.inSeconds / widget.target.inSeconds,
                    size: ringSize,
                    stroke: 12,
                    color: ringColor,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          day == null && resumable == null
                              ? '0 h 00'
                              : formatShortDuration(worked),
                          style: text.headlineSmall?.copyWith(
                            fontSize: 20,
                            fontFeatures: tabular,
                          ),
                        ),
                        Text(
                          l.ofTarget(formatWorkday(widget.target.inMinutes)),
                          style: text.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              stacked
                  ? const SizedBox(height: Space.lg)
                  : const SizedBox(width: Space.xl),
              _flexibleUnless(
                stacked,
                resumable != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.alreadyWorkedToday,
                            style: text.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            formatShortDuration(worked),
                            style: text.titleLarge,
                          ),
                          const SizedBox(height: Space.sm),
                          Text(
                            widget.state.approved == null
                                ? l.endedAtResumeZone(formatTime(resumable.endedAt))
                                : l.endedAtNoCount(formatTime(resumable.endedAt)),
                            style: text.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      )
                    : day == null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.dayObjective,
                            style: text.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          Text(
                            l.fieldTime(formatWorkday(widget.target.inMinutes)),
                            style: text.titleLarge,
                          ),
                          const SizedBox(height: Space.sm),
                          Text(
                            widget.state.approved == null
                                ? l.chooseZoneToStart
                                : l.startWhenInZone,
                            style: text.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Metric(
                            label: l.metricStart,
                            value: formatTime(day.startedAt),
                          ),
                          const SizedBox(height: Space.md),
                          _Metric(
                            label: l.metricPauses,
                            value: formatShortDuration(paused),
                          ),
                          const SizedBox(height: Space.md),
                          _Metric(
                            label: l.metricRemaining,
                            value: formatShortDuration(widget.target - worked),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: text.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: text.titleLarge?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

/// Partage de position et envoi des données.
class _LiveRows extends ConsumerWidget {
  const _LiveRows();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final tracker = ref.watch(trackerProvider);
    final sync = ref.watch(syncProvider);
    final pending = ref.watch(pendingCountProvider).value ?? 0;

    final (
      String gpsTitle,
      String gpsSub,
      Tone gpsTone,
      IconData gpsIcon,
    ) = !tracker.isTracking
        ? (
            l.gpsOffTitle,
            l.dayPaused,
            Tone.neutral,
            Icons.location_disabled_rounded,
          )
        : tracker.error != null
        ? (l.gpsUnavailable, l.toCheck, Tone.danger, Icons.gps_off_rounded)
        : tracker.mode == PowerMode.saver
        ? (
            l.batterySaver,
            l.trackingLight(((tracker.battery ?? 0) * 100).round()),
            Tone.warning,
            Icons.battery_saver_rounded,
          )
        : (
            l.positionShared,
            tracker.lastFixAt == null
                ? l.searching
                : formatAgo(tracker.lastFixAt!),
            Tone.success,
            Icons.near_me_rounded,
          );
    final (
      String syncTitle,
      String syncSub,
      Tone syncTone,
      IconData syncIcon,
    ) = !sync.online
        ? (
            l.offline,
            pending > 0 ? l.pendingWaiting(pending) : l.dataKept,
            Tone.warning,
            Icons.cloud_off_rounded,
          )
        : pending > 0
        ? (
            l.sending,
            l.pendingWaiting(pending),
            Tone.info,
            Icons.cloud_upload_rounded,
          )
        : (
            l.dataSent,
            sync.lastSyncAt == null ? l.upToDate : formatAgo(sync.lastSyncAt!),
            Tone.success,
            Icons.cloud_done_rounded,
          );

    return GroupedList(
      header: l.trackingHeader,
      // Navigateur : pas de suivi écran éteint.
      footer: AppPlatform.isWeb && tracker.isTracking
          ? l.webTrackingFooter
          : null,
      children: [
        ListRow(
          leading: IconSquircle(
            icon: gpsIcon,
            color: toneColor(context, gpsTone),
            size: 28,
            solid: true,
          ),
          title: gpsTitle,
          value: gpsSub,
        ),
        ListRow(
          leading: IconSquircle(
            icon: syncIcon,
            color: toneColor(context, syncTone),
            size: 28,
            solid: true,
          ),
          title: syncTitle,
          value: syncSub,
        ),
      ],
    );
  }
}

class _ZoneGroup extends ConsumerWidget {
  const _ZoneGroup({
    required this.state,
    required this.zoneName,
    required this.me,
  });

  final DayState state;
  final String? Function(String?) zoneName;
  final Me me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final scheme = Theme.of(context).colorScheme;
    final pending = state.pending;
    final approved = state.approved;
    final canChange =
        !state.isWorking &&
        approved != null &&
        me.allowZoneChangeBeforeStart &&
        pending == null;

    return GroupedList(
      header: l.zoneOfDay,
      footer: pending == null
          ? null
          : pending.isChange && approved != null
          ? l.keepZonePending(zoneName(approved.zoneId) ?? l.yourZone)
          : l.managerNotifiedDecision,
      children: [
        ListRow(
          leading: IconSquircle(
            icon: pending != null
                ? Icons.hourglass_top_rounded
                : Icons.place_rounded,
            color: pending != null ? toneColor(context, Tone.warning) : null,
            size: 28,
            solid: true,
          ),
          title: pending != null
              ? (zoneName(pending.zoneId) ?? l.zoneRequested)
              : (zoneName(approved?.zoneId) ?? l.zoneWord),
          subtitle: pending != null ? l.awaitingApproval : null,
          value: canChange ? l.change : null,
          onTap: canChange
              ? () => showZonePicker(context, currentZoneId: approved.zoneId)
              : null,
        ),
        if (pending != null)
          ListRow(
            title: l.cancelRequest,
            titleColor: scheme.primary,
            centered: true,
            onTap: () async {
              try {
                await ref.read(dayProvider.notifier).cancelPending(pending.id);
              } catch (error) {
                final e = ApiException.from(error);
                if (context.mounted) {
                  showMessage(context, e.message, error: true);
                }
              }
            },
          ),
      ],
    );
  }
}

/// Message de la structure fermé par l'agent (il revient s'il change).
final dismissedMessageProvider =
    AsyncNotifierProvider<DismissedMessage, String?>(DismissedMessage.new);

class DismissedMessage extends AsyncNotifier<String?> {
  static const _key = 'dismissed_welcome_message';

  @override
  Future<String?> build() async =>
      (await SharedPreferences.getInstance()).getString(_key);

  Future<void> dismiss(String message) async {
    state = AsyncData(message);
    await (await SharedPreferences.getInstance()).setString(_key, message);
  }
}

/// Message de la structure, présenté comme une notification ; l'agent peut le fermer.
class _MessageCard extends ConsumerWidget {
  const _MessageCard({required this.message, required this.branding});

  final String message;
  final Branding branding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final dismissed = ref.watch(dismissedMessageProvider);
    // Attendre la lecture : un message fermé ne doit pas réapparaître un instant.
    if (!dismissed.hasValue || dismissed.value == message) {
      return const SizedBox.shrink();
    }
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              BrandLogo(branding: branding, size: 22),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  branding.displayName,
                  style: text.labelMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                l.messageLabel,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              SizedBox.square(
                dimension: 32,
                child: IconButton(
                  tooltip: l.closeMessage,
                  padding: EdgeInsets.zero,
                  iconSize: 18,
                  icon: Icon(
                    Icons.close_rounded,
                    color: scheme.onSurfaceVariant,
                  ),
                  onPressed: () => ref
                      .read(dismissedMessageProvider.notifier)
                      .dismiss(message),
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(message, style: text.bodyLarge),
        ],
      ),
    );
  }
}

/// Barre d'action : la prochaine étape de la journée.
class _ActionBar extends StatelessWidget {
  const _ActionBar({
    required this.state,
    required this.busy,
    required this.zoneRequired,
    this.mobileOnly = false,
    required this.onChooseZone,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onEnd,
  });

  final DayState state;
  final bool busy;
  final bool zoneRequired;
  final bool mobileOnly;
  final VoidCallback onChooseZone;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final day = state.day;

    final Widget actions;
    if (day != null && day.status == DayStatus.active) {
      actions = Row(
        children: [
          Expanded(
            child: PillButton(
              label: l.pause,
              icon: Icons.pause_rounded,
              style: PillStyle.outline,
              onPressed: busy ? null : onPause,
            ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: PillButton(
              label: l.endLabel,
              icon: Icons.stop_rounded,
              loading: busy,
              onPressed: onEnd,
            ),
          ),
        ],
      );
    } else if (day != null && day.status == DayStatus.paused) {
      actions = Row(
        children: [
          Expanded(
            child: PillButton(
              label: l.resumeLabel,
              icon: Icons.play_arrow_rounded,
              loading: busy,
              onPressed: onResume,
            ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: PillButton(
              label: l.endLabel,
              style: PillStyle.outline,
              onPressed: busy ? null : onEnd,
            ),
          ),
        ],
      );
    } else if (state.pending != null && state.approved == null) {
      actions = PillButton(
        label: l.approvalPending,
        icon: Icons.hourglass_top_rounded,
        onPressed: null,
      );
    } else if (state.approved == null && zoneRequired) {
      actions = PillButton(
        label: l.chooseMyZone,
        icon: Icons.place_rounded,
        loading: busy,
        onPressed: onChooseZone,
      );
    } else if (mobileOnly) {
      actions = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.mobileOnlyNote,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.sm),
          PillButton(
            label: l.startOnMobile,
            icon: Icons.smartphone_rounded,
            onPressed: null,
          ),
        ],
      );
    } else {
      actions = PillButton(
        label: state.resumable != null ? l.resumeMyDay : l.startMyDay,
        icon: Icons.play_arrow_rounded,
        loading: busy,
        onPressed: onStart,
      );
    }

    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            Space.sm,
            Space.page,
            Space.md,
          ),
          child: actions,
        ),
      ),
    );
  }
}

/// Côte à côte : le bloc prend la place restante ; empilé (grande police) : sa taille.
Widget _flexibleUnless(bool stacked, Widget child) =>
    stacked ? child : Expanded(child: child);
