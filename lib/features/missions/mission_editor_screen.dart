import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/form_rows.dart';
import 'missions_controller.dart';

/// Types de mission de la structure (formulaires des agents).
/// Zones que le chef peut attribuer (celles de ses groupes et les zones libres).
final editorZonesProvider = FutureProvider.autoDispose<List<Zone>>(
  (ref) => ref.read(repositoryProvider).leaderZones(),
);

final missionTypesProvider = FutureProvider.autoDispose<List<MissionType>>(
  (ref) => ref.read(repositoryProvider).missionTypes(),
);

/// Groupes dirigés par le chef ; vide si la formule n'inclut pas les groupes.
final leaderGroupsProvider = FutureProvider.autoDispose<List<TeamGroup>>(
  (ref) => ref.read(repositoryProvider).leaderGroups(),
);

/// Agents de l'équipe du chef.
final teamMembersProvider = FutureProvider.autoDispose<List<TeamMember>>(
  (ref) => ref.read(repositoryProvider).team(),
);

const _methodKeys = ['count', 'field_sum', 'manual'];

String _methodLabel(String m, L l) => switch (m) {
  'count' => l.methodCount,
  'field_sum' => l.methodFieldSum,
  'manual' => l.methodManual,
  _ => m,
};

/// Création (mission == null) ou modification d'une mission par le chef d'équipe.
/// À la création : type, assignation et méthode ; ensuite, seuls le titre, la description,
/// la cible et l'échéance changent (les formulaires déjà reçus restent valables).
class MissionEditorScreen extends ConsumerStatefulWidget {
  const MissionEditorScreen({super.key, this.missionId});

  final String? missionId;

  @override
  ConsumerState<MissionEditorScreen> createState() =>
      _MissionEditorScreenState();
}

class _MissionEditorScreenState extends ConsumerState<MissionEditorScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  final _target = TextEditingController();
  bool _saving = false;
  bool _loaded = false;

  MissionType? _type;

  /// Pour qui : un groupe, un agent, ou ouverte à tous les agents de ses zones.
  String _assign = 'group';
  Set<String> _zoneIds = {};
  TeamGroup? _group;
  TeamMember? _agent;
  String _method = 'count';
  MissionField? _sumField;
  DateTime? _due;
  DateTime? _initialDue;

  bool get _editing => widget.missionId != null;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _target.dispose();
    super.dispose();
  }

  /// Valeurs de la mission modifiée, une seule fois.
  void _fill(Mission m) {
    if (_loaded) return;
    _loaded = true;
    _initialDue = m.dueDate?.toLocal();
    _title.text = m.title;
    _description.text = m.description ?? '';
    if (m.targetValue != null) _target.text = formatNumber(m.targetValue!);
    _due = m.dueDate?.toLocal();
    _method = m.progressMethod;
    _zoneIds = {for (final z in m.zones) z.id};
  }

  /// Zones proposées : pour un groupe, les siennes et les zones libres ; pour un agent, celles
  /// de son groupe et les zones libres ; ouverte (ou modification) : toutes celles du chef.
  List<Zone> _eligible(List<Zone> zones) {
    if (_editing || _assign == 'open') return zones;
    final groupId = _assign == 'group' ? _group?.id : _agent?.groupId;
    return zones
        .where((z) => z.groupIds.isEmpty || z.groupIds.contains(groupId))
        .toList();
  }

  Future<void> _pickDue() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Pas d'échéance dans le passé ; une échéance dépassée s'ouvre sur aujourd'hui.
    final current = _due ?? now.add(const Duration(days: 7));
    final picked = await showDatePicker(
      context: context,
      initialDate: current.isBefore(today) ? today : current,
      firstDate: today,
      lastDate: now.add(const Duration(days: 365 * 2)),
      helpText: L.of(context).dueHelp,
    );
    if (picked != null) {
      setState(
        () => _due = DateTime(picked.year, picked.month, picked.day, 23, 59),
      );
    }
  }

  double? get _targetValue => double.tryParse(
    _target.text.replaceAll(RegExp(r'\s'), '').replaceAll(',', '.'),
  );

  Future<void> _save() async {
    final l = L.of(context);
    FocusScope.of(context).unfocus();
    if (!_form.currentState!.validate()) return;
    final zones = ref.read(editorZonesProvider).value ?? const <Zone>[];
    final zoneIds = _eligible(
      zones,
    ).map((z) => z.id).where(_zoneIds.contains).toList();
    if (zoneIds.isEmpty) {
      return showMessage(
        context,
        l.chooseAtLeastOneZone,
        error: true,
      );
    }
    if (!_editing) {
      if (_type == null) {
        return showMessage(
          context,
          l.chooseFormType,
          error: true,
        );
      }
      if (_assign != 'open' &&
          (_assign == 'group' ? _group == null : _agent == null)) {
        return showMessage(
          context,
          _assign == 'group' ? l.chooseGroup : l.chooseAgent,
          error: true,
        );
      }
      if (_method == 'field_sum' && _sumField == null) {
        return showMessage(
          context,
          l.chooseSumField,
          error: true,
        );
      }
    }
    setState(() => _saving = true);
    final repo = ref.read(repositoryProvider);
    try {
      final common = {
        'title': _title.text.trim(),
        'description': _description.text.trim(),
        if (_method != 'manual') 'targetValue': _targetValue,
        // Échéance inchangée (même dépassée) : non renvoyée.
        if (_due != null && _due != _initialDue)
          'dueDate': _due!.toUtc().toIso8601String(),
        'zoneIds': zoneIds,
      };
      if (_editing) {
        await repo.updateMission(widget.missionId!, common);
        ref.invalidate(missionProvider(widget.missionId!));
      } else {
        final created = await repo.createMission({
          ...common,
          'typeId': _type!.id,
          if (_assign == 'group') 'assigneeGroupId': _group!.id,
          if (_assign == 'agent') 'assigneeAgentId': _agent!.id,
          'progressMethod': _method,
          if (_method == 'field_sum') 'sumFieldKey': _sumField!.key,
        });
        if (!mounted) return;
        ref.invalidate(missionsProvider);
        showMessage(context, l.missionCreated);
        context.pushReplacement('/missions/${created['id']}');
        return;
      }
      ref.invalidate(missionsProvider);
      if (!mounted) return;
      showMessage(context, l.missionUpdated);
      Navigator.pop(context);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) showMessage(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final mission = _editing
        ? ref.watch(missionProvider(widget.missionId!))
        : null;
    if (mission != null) {
      if (mission.hasValue) _fill(mission.value!);
      if (!mission.hasValue) {
        return Scaffold(
          appBar: AppBar(title: Text(L.of(context).editMission)),
          body: mission.hasError
              ? Padding(
                  padding: const EdgeInsets.all(Space.page),
                  child: InfoBanner(
                    icon: Icons.wifi_off_rounded,
                    message: ApiException.from(mission.error!).message,
                  ),
                )
              : const Center(child: CircularProgressIndicator()),
        );
      }
    }
    final types = _editing ? null : ref.watch(missionTypesProvider);
    final groups = _editing ? null : ref.watch(leaderGroupsProvider);
    final agents = _editing ? null : ref.watch(teamMembersProvider);
    // Sans groupe (formule sans groupes, ou aucun groupe) : mission pour un agent.
    final hasGroups = (groups?.value ?? const []).isNotEmpty;
    // Sans groupe disponible : un agent, ou ouverte.
    final assign = !hasGroups && _assign == 'group' ? 'agent' : _assign;
    final toGroup = assign == 'group';
    final zones = ref.watch(editorZonesProvider);
    final manual = _method == 'manual';
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l = L.of(context);

    Widget pickRow(
      String label,
      String? value,
      VoidCallback? onTap, {
      bool loading = false,
    }) => ListRow(
      title: label,
      value: value ?? (loading ? l.loadingShort : l.choose),
      onTap: onTap,
      titleColor: null,
    );

    return FormScaffold(
      title: _editing ? l.editMission : l.newMission,
      formKey: _form,
      saving: _saving,
      onSave: _save,
      saveLabel: _editing ? l.saveLabel : l.createLabel,
      children: [
        GroupedList(
          header: l.missionWord,
          indent: Space.lg,
          children: [
            FieldRow(
              label: l.titleLabel,
              controller: _title,
              autofocus: !_editing,
              textCapitalization: TextCapitalization.sentences,
              validator: (v) =>
                  v == null || v.trim().isEmpty ? l.giveTitle : null,
            ),
            FieldRow(
              label: l.instructions,
              controller: _description,
              textCapitalization: TextCapitalization.sentences,
              multiline: true,
            ),
          ],
        ),
        if (!_editing) ...[
          GroupedList(
            header: l.formWord,
            footer: l.formFooter,
            indent: Space.lg,
            children: [
              pickRow(
                l.typeLabel,
                _type?.name,
                types?.value == null
                    ? null
                    : () async {
                        final picked = await pickOption<MissionType?>(
                          context,
                          title: l.formTypeTitle,
                          selected: _type,
                          options: {for (final t in types!.value!) t: t.name},
                        );
                        if (picked != null) {
                          setState(() {
                            _type = picked.value;
                            _sumField = null;
                            if (_method == 'field_sum' &&
                                (_type?.numberFields.isEmpty ?? true)) {
                              _method = 'count';
                            }
                          });
                        }
                      },
                loading: types?.isLoading ?? false,
              ),
            ],
          ),
          GroupedList(
            header: l.forWhom,
            footer: switch (assign) {
              'group' => l.footerGroup,
              'open' => l.footerOpen,
              _ => l.footerAgent,
            },
            indent: Space.lg,
            children: [
              Padding(
                padding: const EdgeInsets.all(Space.sm),
                child: AppSegmented<String>(
                  segments: {
                    if (hasGroups) 'group': l.assignGroup,
                    'agent': l.assignAgent,
                    'open': l.assignOpen,
                  },
                  selected: assign,
                  onChanged: (v) => setState(() => _assign = v),
                ),
              ),
              if (assign == 'open')
                const SizedBox.shrink()
              else if (toGroup)
                pickRow(l.groupLabel, _group?.name, () async {
                  final picked = await pickOption<TeamGroup?>(
                    context,
                    title: l.groupLabel,
                    selected: _group,
                    options: {for (final g in groups!.value!) g: g.name},
                  );
                  if (picked != null) setState(() => _group = picked.value);
                })
              else
                pickRow(
                  l.agentLabel,
                  _agent?.fullName,
                  agents?.value == null
                      ? null
                      : () async {
                          final picked = await pickOption<TeamMember?>(
                            context,
                            title: l.agentLabel,
                            selected: _agent,
                            options: {
                              for (final a in agents!.value!) a: a.fullName,
                            },
                          );
                          if (picked != null) {
                            setState(() => _agent = picked.value);
                          }
                        },
                  loading: agents?.isLoading ?? false,
                ),
            ],
          ),
        ],
        GroupedList(
          header: l.whereLabel,
          footer: l.whereFooter,
          indent: Space.lg,
          children: [
            Padding(
              padding: const EdgeInsets.all(Space.md),
              child: zones.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => Text(l.zonesOffline),
                data: (all) {
                  final eligible = _eligible(all);
                  if (eligible.isEmpty) {
                    return Text(l.noZoneForChoice);
                  }
                  return Wrap(
                    spacing: Space.sm,
                    runSpacing: Space.sm,
                    children: [
                      for (final z in eligible)
                        FilterChip(
                          label: Text(z.name),
                          selected: _zoneIds.contains(z.id),
                          onSelected: (on) => setState(
                            () =>
                                on ? _zoneIds.add(z.id) : _zoneIds.remove(z.id),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
        GroupedList(
          header: l.objective,
          footer: _editing
              ? l.methodFixedFooter
              : manual
              ? l.manualFooter
              : l.autoFooter,
          indent: Space.lg,
          children: [
            ListRow(
              title: l.measure,
              value: _methodLabel(_method, l),
              onTap: _editing
                  ? null
                  : () async {
                      final canSum = _type?.numberFields.isNotEmpty ?? false;
                      final picked = await pickOption<String>(
                        context,
                        title: l.measureTitle,
                        selected: _method,
                        options: {
                          for (final key in _methodKeys)
                            if (key != 'field_sum' || canSum)
                              key: _methodLabel(key, l),
                        },
                      );
                      if (picked != null) {
                        setState(() => _method = picked.value);
                      }
                    },
            ),
            if (!_editing && _method == 'field_sum')
              pickRow(l.sumField, _sumField?.label, () async {
                final picked = await pickOption<MissionField?>(
                  context,
                  title: l.sumFieldTitle,
                  selected: _sumField,
                  options: {for (final f in _type!.numberFields) f: f.label},
                );
                if (picked != null) setState(() => _sumField = picked.value);
              }),
            if (!manual)
              FieldRow(
                label: _method == 'field_sum' ? l.totalTarget : l.formsLabel,
                controller: _target,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.done,
                validator: (v) {
                  final value = double.tryParse(
                    (v ?? '')
                        .replaceAll(RegExp(r'\s'), '')
                        .replaceAll(',', '.'),
                  );
                  return value == null || value <= 0
                      ? l.positiveTarget
                      : null;
                },
              ),
            ListRow(
              title: l.dueDate,
              value: _due == null ? l.noneFem : formatDay(_due!),
              onTap: _pickDue,
              trailing: _due == null
                  ? null
                  : IconButton(
                      tooltip: l.removeDueDate,
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        Icons.close_rounded,
                        size: 18,
                        color: scheme.onSurfaceVariant,
                      ),
                      onPressed: () {
                        HapticFeedback.selectionClick();
                        setState(() => _due = null);
                      },
                    ),
            ),
          ],
        ),
        if (!_editing && types?.value?.isEmpty == true)
          Padding(
            padding: const EdgeInsets.only(top: Space.lg),
            child: Text(
              l.noFormType,
              style: text.bodySmall?.copyWith(color: scheme.error),
            ),
          ),
      ],
    );
  }
}
