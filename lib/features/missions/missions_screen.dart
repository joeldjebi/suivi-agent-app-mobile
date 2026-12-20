import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../widgets/brand_header.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../profile/my_team.dart';
import 'missions_controller.dart';
import '../day/day_controller.dart';
import 'rejected_submissions.dart';

class MissionsScreen extends ConsumerStatefulWidget {
  const MissionsScreen({super.key});

  @override
  ConsumerState<MissionsScreen> createState() => _MissionsScreenState();
}

/// Filtre de l'agent : toutes, assignées à lui, à son groupe, ou celles où il a envoyé
/// des formulaires.
enum _Scope { all, mine, group, contributed }

bool _inScope(Mission m, _Scope scope) => switch (scope) {
  _Scope.all => true,
  _Scope.mine => !m.forGroup,
  _Scope.group => m.forGroup,
  _Scope.contributed => (m.myForms ?? 0) > 0,
};

class _MissionsScreenState extends ConsumerState<MissionsScreen> {
  bool _done = false;
  _Scope _scope = _Scope.all;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final missions = ref.watch(missionsProvider);
    final leader = ref.watch(meProvider).isTeamLead;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      floatingActionButton: leader
          ? FloatingActionButton.extended(
              onPressed: () => context.push('/missions/create'),
              icon: const Icon(Icons.add_rounded),
              label: Text(l.newMission),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(missionsProvider.future),
        child: missions.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => ListView(
            padding: const EdgeInsets.all(Space.page),
            children: [
              InfoBanner(
                icon: Icons.wifi_off_rounded,
                message: ApiException.from(e).message,
              ),
            ],
          ),
          data: (all) {
            // Agent : filtre par affectation (le chef voit toutes les missions de ses équipes).
            final list = leader
                ? all
                : all.where((m) => _inScope(m, _scope)).toList();
            final groupName = leader
                ? null
                : ref.watch(myTeamProvider).value?.groupName;
            // Agent : zone de sa journée (ou celle déjà obtenue pour aujourd'hui).
            final dayState = leader ? null : ref.watch(dayProvider).value;
            final dayZone = dayState == null
                ? null
                : dayState.isWorking
                ? dayState.day!.zoneId
                : dayState.approved?.zoneId;
            final open = list
                .where(
                  (m) =>
                      m.isActive &&
                      m.isOpen &&
                      m.status != MissionStatus.achieved,
                )
                .toList();
            final done = list.where((m) => !open.contains(m)).toList();
            final shown = _done ? done : open;
            return ListView(
              // Place pour le bouton « Nouvelle mission » du chef.
              padding: EdgeInsets.only(bottom: leader ? 96 : Space.xxl),
              children: [
                BrandHeader(
                  title: l.navMissions,
                  subtitle: l.missionsInProgress(open.length),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.page,
                    Space.sm,
                    Space.page,
                    0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppSegmented<bool>(
                        segments: {
                          false: l.segmentOpen(open.length),
                          true: l.segmentDone(done.length),
                        },
                        selected: _done,
                        onChanged: (v) => setState(() => _done = v),
                      ),
                      if (!leader) ...[
                        const RejectedSubmissionsBanner(
                          padding: EdgeInsets.only(top: Space.md),
                        ),
                        const SizedBox(height: Space.md),
                        _ScopeChips(
                          all: all,
                          selected: _scope,
                          onChanged: (s) => setState(() => _scope = s),
                        ),
                      ],
                      const SizedBox(height: Space.lg),
                      if (shown.isEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: Space.xxxl),
                          child: Text(
                            _scope != _Scope.all
                                ? l.noMissionInFilter
                                : _done
                                ? l.noMissionDone
                                : l.noMissionOpen,
                            textAlign: TextAlign.center,
                            style: text.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        )
                      else
                        ..._sections(
                          shown,
                          dayZone: _done ? null : dayZone,
                          groupName: groupName,
                          l: l,
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

(String, IconData, Tone) missionStatus(MissionStatus s, L l) => switch (s) {
  MissionStatus.todo => (
    l.statusTodo,
    Icons.radio_button_unchecked_rounded,
    Tone.neutral,
  ),
  MissionStatus.inProgress => (
    l.statusInProgress,
    Icons.trending_up_rounded,
    Tone.info,
  ),
  MissionStatus.achieved => (
    l.statusAchieved,
    Icons.check_circle_outline_rounded,
    Tone.success,
  ),
  MissionStatus.failed => (l.statusFailed, Icons.cancel_outlined, Tone.danger),
};

/// Ligne de mission : petit anneau de progression, titre, avancement, pourcentage.
/// Agent avec une zone pour aujourd'hui : les missions de cette zone d'abord, puis les
/// autres avec l'endroit où les faire. Sinon, une seule liste.
List<Widget> _sections(
  List<Mission> missions, {
  required String? dayZone,
  required String? groupName,
  required L l,
}) {
  if (dayZone == null) {
    return [
      GroupedList(
        indent: 62,
        children: [
          for (final m in missions)
            MissionCard(mission: m, groupName: groupName),
        ],
      ),
    ];
  }
  bool here(Mission m) => m.zones.any((z) => z.id == dayZone);
  final mine = missions.where(here).toList();
  final others = missions.where((m) => !here(m)).toList();
  final zoneName = missions
      .expand((m) => m.zones)
      .where((z) => z.id == dayZone)
      .firstOrNull
      ?.name;
  return [
    GroupedList(
      header: zoneName == null ? l.inMyZone : l.toDoIn(zoneName),
      indent: 62,
      children: [
        for (final m in mine) MissionCard(mission: m, groupName: groupName),
        if (mine.isEmpty)
          ListRow(title: l.noMissionInZoneToday),
      ],
    ),
    if (others.isNotEmpty)
      GroupedList(
        header: l.otherZones,
        indent: 62,
        children: [
          for (final m in others)
            MissionCard(
              mission: m,
              groupName: groupName,
              where: l.toDoInLow(m.zones.map((z) => z.name).join(', ')),
            ),
        ],
      ),
  ];
}

class MissionCard extends StatelessWidget {
  const MissionCard({
    super.key,
    required this.mission,
    this.groupName,
    this.where,
  });

  /// Agent, mission d'une autre zone : où la faire.
  final String? where;

  final Mission mission;

  /// Agent : nom de son groupe, pour les missions collectives.
  final String? groupName;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final (label, _, tone) = missionStatus(mission.status, l);
    final p = mission.progress;
    final color = toneColor(context, tone == Tone.neutral ? Tone.info : tone);
    // Agent (la liste porte ses formulaires envoyés) : affectation et participation.
    final agentView = mission.myForms != null;
    final forms = mission.myForms ?? 0;
    final details = [
      if (!mission.isActive) l.deactivated,
      if (agentView)
        mission.forGroup ? (groupName ?? l.myGroup) : l.personal
      else if (mission.forGroup)
        l.navTeam,
      if (forms > 0) l.formsSentPlural(forms),
      ?where,
      mission.progressMethod == 'manual'
          ? l.managerApproval
          : l.xOfY(formatNumber(p.current), formatNumber(p.target)),
      if (mission.dueDate != null && mission.isOpen)
        l.beforeDate(formatShortDate(mission.dueDate!)),
    ].join(' · ');

    return Semantics(
      label: l.missionSemantics(mission.title, label, '${p.percent}'),
      child: ListRow(
        onTap: () => context.push('/missions/${mission.id}'),
        leading: ProgressRing(
          value: p.percent / 100,
          size: 34,
          stroke: 4.5,
          color: color,
          child: mission.status == MissionStatus.achieved
              ? Icon(Icons.check_rounded, size: 18, color: color)
              : null,
        ),
        title: mission.title,
        subtitle: details,
        trailing: Text(
          '${p.percent} %',
          style: text.titleSmall?.copyWith(
            color: p.percent > 0 ? color : scheme.onSurfaceVariant,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}

/// Filtres de l'agent, avec le nombre de missions de chacun.
class _ScopeChips extends StatelessWidget {
  const _ScopeChips({
    required this.all,
    required this.selected,
    required this.onChanged,
  });

  final List<Mission> all;
  final _Scope selected;
  final ValueChanged<_Scope> onChanged;

  static String _label(_Scope s, L l) => switch (s) {
    _Scope.all => l.scopeAll,
    _Scope.mine => l.scopeMine,
    _Scope.group => l.myGroup,
    _Scope.contributed => l.scopeContributed,
  };

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final scope in _Scope.values) ...[
            ChoiceChip(
              label: Text(
                '${_label(scope, l)} (${all.where((m) => _inScope(m, scope)).length})',
              ),
              selected: selected == scope,
              showCheckmark: false,
              onSelected: (_) => onChanged(scope),
            ),
            const SizedBox(width: Space.sm),
          ],
        ],
      ),
    );
  }
}
