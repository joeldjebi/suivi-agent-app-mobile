import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';

import '../../core/api_client.dart';
import '../../core/database.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/brand_header.dart';
import '../../widgets/common.dart';
import '../team/map_options.dart';
import '../team/team_map_screen.dart'
    show mapTileSourceProvider, mapTilesProvider;
import 'outlet_models.dart';
import 'outlet_widgets.dart';
import 'outlets_controller.dart';

enum _View { list, map }

/// Onglet « Points de vente » : ceux des zones de l'agent (ou de l'équipe du chef), les plus
/// proches d'abord, en liste ou sur la carte ; ajout sur place.
class OutletsScreen extends ConsumerStatefulWidget {
  const OutletsScreen({super.key, this.overdue = false});

  /// Ouvert depuis l'avis du matin : les points de vente en retard.
  final bool overdue;

  @override
  ConsumerState<OutletsScreen> createState() => _OutletsScreenState();
}

class _OutletsScreenState extends ConsumerState<OutletsScreen> {
  _View _view = _View.list;
  final _search = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    if (widget.overdue) {
      Future.microtask(
        () => ref.read(outletFilterProvider.notifier).overdue(true),
      );
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    ref.invalidate(herePositionProvider);
    ref.invalidate(outletsProvider);
    await ref.read(outletsProvider.future).catchError((Object _) {
      return OutletList(
        items: const [],
        total: 0,
        counts: const {},
        here: null,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final list = ref.watch(outletsProvider);
    final filter = ref.watch(outletFilterProvider);
    final pending = ref.watch(pendingOutletsProvider).value ?? const [];
    final data = list.value;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'outlet-add',
        onPressed: () => context.push('/outlets/new'),
        icon: const Icon(Icons.add_business_rounded),
        label: Text(l.addWord),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            BrandHeader(
              title: l.navOutlets,
              subtitle: data == null ? null : l.outletCountSubtitle(data.total),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.page,
                0,
                Space.page,
                Space.sm,
              ),
              child: Column(
                children: [
                  AppSegmented<_View>(
                    segments: {_View.list: l.listView, _View.map: l.mapView},
                    selected: _view,
                    onChanged: (v) => setState(() => _view = v),
                  ),
                  const SizedBox(height: Space.sm),
                  TextField(
                    controller: _search,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: l.outletSearchHint,
                      prefixIcon: const Icon(Icons.search_rounded),
                      isDense: true,
                      suffixIcon: filter.q.isEmpty
                          ? null
                          : IconButton(
                              tooltip: l.clearWord,
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () {
                                _search.clear();
                                ref
                                    .read(outletFilterProvider.notifier)
                                    .search('');
                              },
                            ),
                    ),
                    onChanged: (v) {
                      _debounce?.cancel();
                      _debounce = Timer(
                        const Duration(milliseconds: 350),
                        () => ref.read(outletFilterProvider.notifier).search(v),
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: Space.page),
                children: [
                  _StatusChip(
                    label: l.overdue,
                    icon: Icons.schedule_rounded,
                    color: OutletPin.overdueColor,
                    count: data?.overdueCount,
                    selected: filter.overdue,
                    onTap: () => ref
                        .read(outletFilterProvider.notifier)
                        .overdue(!filter.overdue),
                  ),
                  _StatusChip(
                    label: l.allWord,
                    selected: filter.status == null,
                    onTap: () =>
                        ref.read(outletFilterProvider.notifier).status(null),
                  ),
                  for (final s in OutletStatus.values)
                    _StatusChip(
                      label: outletStatusLabel(s, l),
                      color: s.color,
                      count: data?.counts[s],
                      selected: filter.status == s,
                      onTap: () => ref
                          .read(outletFilterProvider.notifier)
                          .status(filter.status == s ? null : s),
                    ),
                ],
              ),
            ),
            Expanded(
              child: _view == _View.map
                  ? _OutletsMap(list: data)
                  : RefreshIndicator(
                      onRefresh: _refresh,
                      child: ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(
                          Space.page,
                          Space.sm,
                          Space.page,
                          96,
                        ),
                        children: [
                          // Tableau de bord des relevés : l'équipe du chef, ou les
                          // relevés de l'agent (« Mes produits »).
                          // Statistiques : au moins les formulaires, toujours.
                          ...[
                            SurfaceCard(
                              padding: EdgeInsets.zero,
                              child: ListRow(
                                leading: const Icon(Icons.insights_rounded),
                                title: ref.watch(meProvider).isTeamLead
                                    ? l.teamStats
                                    : l.myStats,
                                subtitle: ref.watch(meProvider).isTeamLead
                                    ? l.teamStatsSub
                                    : l.myStatsSub,
                                onTap: () => context.push('/stats'),
                              ),
                            ),
                            const SizedBox(height: Space.md),
                          ],
                          // Agent : signaler un produit concurrent, suivre ses signalements.
                          if (!ref.watch(meProvider).isTeamLead &&
                              ref.watch(meProvider).hasProductAudits) ...[
                            SurfaceCard(
                              padding: EdgeInsets.zero,
                              child: ListRow(
                                leading: const Icon(Icons.add_box_outlined),
                                title: l.competitorProductsReported,
                                subtitle: l.competitorAbsentHint,
                                onTap: () =>
                                    context.push('/outlets/suggestions'),
                              ),
                            ),
                            const SizedBox(height: Space.md),
                          ],
                          // Agent : sa tournée parmi les points de vente en retard.
                          if (!ref.watch(meProvider).isTeamLead &&
                              (data?.overdueCount ?? 0) > 0) ...[
                            SurfaceCard(
                              padding: EdgeInsets.zero,
                              child: ListRow(
                                leading: const Icon(
                                  Icons.route_rounded,
                                  color: OutletPin.overdueColor,
                                ),
                                title: l.myRouteTitle,
                                subtitle: l.outletsOverdueSub(
                                  data!.overdueCount,
                                ),
                                onTap: () => context.push('/outlets/route'),
                              ),
                            ),
                            const SizedBox(height: Space.md),
                          ],
                          if (pending.isNotEmpty) ...[
                            _PendingCard(rows: pending),
                            const SizedBox(height: Space.md),
                          ],
                          ...switch (list) {
                            AsyncError(:final error) when data == null => [
                              InfoBanner(
                                icon: Icons.wifi_off_rounded,
                                message: ApiException.from(error).message,
                              ),
                            ],
                            _ when data == null => [
                              const Padding(
                                padding: EdgeInsets.all(Space.xxl),
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            ],
                            _ when data.items.isEmpty => [
                              _Empty(
                                filtered:
                                    filter.q.isNotEmpty ||
                                    filter.status != null,
                              ),
                            ],
                            _ => [
                              SurfaceCard(
                                padding: EdgeInsets.zero,
                                child: Column(
                                  children: [
                                    for (final (i, o)
                                        in data.items.indexed) ...[
                                      if (i > 0)
                                        const Divider(height: 1, indent: 64),
                                      _OutletRow(outlet: o),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          },
                        ],
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.color,
    this.count,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? color;
  final int? count;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 6),
    child: FilterChip(
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onTap(),
      avatar: icon != null
          ? Icon(icon, size: 16, color: color)
          : color == null
          ? null
          : Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
      label: Text(count == null || count == 0 ? label : '$label $count'),
      visualDensity: VisualDensity.compact,
    ),
  );
}

class _OutletRow extends StatelessWidget {
  const _OutletRow({required this.outlet});

  final Outlet outlet;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l = L.of(context);
    final details = [
      ?outlet.category,
      if (outlet.distance != null)
        formatDistance(outlet.distance!)
      else if (!outlet.located)
        l.toLocate,
      // À localiser : le quartier (et la ville) disent où le chercher.
      if (!outlet.located) ?outlet.place,
      ?outlet.zoneName,
      if (outlet.frequencyDays > 0) outletVisitLabel(outlet, l),
    ];
    return InkWell(
      onTap: () => context.push('/outlets/${outlet.id}'),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Space.md, vertical: 10),
        child: Row(
          children: [
            OutletAvatar(category: outlet.category, status: outlet.status),
            const SizedBox(width: Space.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    outlet.name,
                    style: text.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (details.isNotEmpty)
                    Text(
                      details.join(' · '),
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            const SizedBox(width: Space.sm),
            outlet.overdue
                ? const OverduePill(dense: true)
                : OutletStatusPill(outlet.status, dense: true),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.filtered});

  final bool filtered;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.xxl),
      child: Column(
        children: [
          Icon(
            Icons.storefront_outlined,
            size: 48,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: Space.md),
          Text(
            filtered ? l.noOutletMatch : l.noOutlet,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: Space.xs),
          Text(
            filtered ? l.changeSearchOrFilter : l.addOutletHint,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Ajouts et changements saisis sans réseau ; ceux refusés attendent une décision.
class _PendingCard extends ConsumerWidget {
  const _PendingCard({required this.rows});

  final List<PendingOutlet> rows;

  Future<void> _sendAnyway(WidgetRef ref, PendingOutlet row) async {
    final db = ref.read(databaseProvider);
    final body = jsonDecode(row.bodyJson) as Map<String, dynamic>;
    await (db.update(
      db.pendingOutlets,
    )..where((o) => o.clientId.equals(row.clientId))).write(
      PendingOutletsCompanion(
        bodyJson: Value(jsonEncode({...body, 'force': true})),
        error: const Value(null),
        errorCode: const Value(null),
      ),
    );
    await ref.read(syncProvider).flush();
    ref.invalidate(outletsProvider);
  }

  Future<void> _remove(WidgetRef ref, PendingOutlet row) async {
    final db = ref.read(databaseProvider);
    await (db.delete(
      db.pendingOutlets,
    )..where((o) => o.clientId.equals(row.clientId))).go();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final l = L.of(context);
    final waiting = rows.where((r) => r.error == null).length;
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (waiting > 0)
            Row(
              children: [
                const Icon(Icons.cloud_upload_outlined, size: 20),
                const SizedBox(width: Space.sm),
                Expanded(
                  child: Text(
                    l.pendingOutletsWaiting(waiting),
                    style: text.bodyMedium,
                  ),
                ),
              ],
            ),
          for (final row in rows.where((r) => r.error != null)) ...[
            if (waiting > 0) const SizedBox(height: Space.md),
            Text(l.outletNotSaved(row.name), style: text.titleSmall),
            Text(row.error!, style: text.bodySmall),
            Wrap(
              spacing: Space.sm,
              children: [
                if (row.errorCode == 'OUTLET_DUPLICATE')
                  TextButton(
                    onPressed: () => _sendAnyway(ref, row),
                    child: Text(l.anotherOutletSend),
                  ),
                TextButton(
                  onPressed: () => _remove(ref, row),
                  child: Text(l.deleteLabel),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Carte des points de vente avec la position de l'utilisateur.
class _OutletsMap extends ConsumerWidget {
  const _OutletsMap({required this.list});

  final OutletList? list;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final l = L.of(context);
    final style = ref
        .watch(mapPrefsProvider)
        .styleFor(Theme.of(context).brightness);
    final located = list?.items.where((o) => o.located).toList() ?? const [];
    // À localiser avec une position approximative (quartier, centre-ville) : regroupés par
    // position, ce n'est pas leur vraie place.
    final approx = <String, List<Outlet>>{};
    for (final o in list?.items ?? const <Outlet>[]) {
      if (o.located || o.approx == null) continue;
      final key =
          '${o.approx!.latitude.toStringAsFixed(5)},${o.approx!.longitude.toStringAsFixed(5)}';
      (approx[key] ??= []).add(o);
    }
    final here = list?.here;
    final points = [
      for (final o in located) o.position!,
      for (final g in approx.values) g.first.approx!,
      ?here,
    ];
    return FlutterMap(
      key: ValueKey(points.length),
      options: MapOptions(
        initialCenter: here ?? const LatLng(5.345, -4.02),
        initialZoom: 14,
        initialCameraFit: points.length > 1
            ? CameraFit.coordinates(
                coordinates: points,
                padding: const EdgeInsets.all(48),
                maxZoom: 17,
              )
            : null,
        minZoom: 4,
        maxZoom: 19,
        backgroundColor: scheme.surfaceContainerHighest,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
      ),
      children: [
        if (ref.watch(mapTilesProvider))
          TileLayer(
            urlTemplate: style.url,
            tileProvider: ref.watch(mapTileSourceProvider),
            subdomains: const ['a', 'b', 'c'],
            tileBuilder: style.tileBuilder,
            userAgentPackageName: 'ci.suiviagent.app',
          ),
        MarkerLayer(
          markers: [
            for (final g in approx.values)
              Marker(
                point: g.first.approx!,
                width: 44,
                height: 44,
                child: Semantics(
                  button: true,
                  label: g.length == 1
                      ? '${g.first.name}, ${l.toLocate}'
                      : l.approxGroup(g.length),
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => g.length == 1
                        ? context.push('/outlets/${g.first.id}')
                        : _showApproxGroup(context, g),
                    child: _ApproxBubble(count: g.length),
                  ),
                ),
              ),
            if (here != null)
              Marker(
                point: here,
                width: 20,
                height: 20,
                child: Container(
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                ),
              ),
            for (final o in located)
              Marker(
                point: o.position!,
                width: OutletPin.width,
                height: OutletPin.height,
                alignment: Alignment.topCenter,
                child: Semantics(
                  button: true,
                  label: '${o.name}, ${outletStatusLabel(o.status, l)}',
                  excludeSemantics: true,
                  child: GestureDetector(
                    onTap: () => context.push('/outlets/${o.id}'),
                    child: OutletPin(
                      category: o.category,
                      status: o.status,
                      overdue: o.overdue,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// Plusieurs points de vente à localiser à la même position approximative : leur liste.
void _showApproxGroup(BuildContext context, List<Outlet> group) {
  final l = L.of(context);
  showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    builder: (sheet) => ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.only(bottom: Space.md),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(Space.md, 0, Space.md, Space.sm),
          child: Text(
            l.approxGroup(group.length),
            style: Theme.of(sheet).textTheme.titleMedium,
          ),
        ),
        for (final o in group)
          ListTile(
            leading: OutletAvatar(category: o.category, status: o.status),
            title: Text(o.name),
            subtitle: o.place == null ? null : Text(o.place!),
            onTap: () {
              Navigator.of(sheet).pop();
              context.push('/outlets/${o.id}');
            },
          ),
      ],
    ),
  );
}

/// Pastille d'une position approximative : cercle orange translucide, nombre de points de vente.
class _ApproxBubble extends StatelessWidget {
  const _ApproxBubble({required this.count});

  final int count;

  static const _color = Color(0xFFD97706);

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: _color.withValues(alpha: 0.18),
      border: Border.all(color: _color, width: 2),
    ),
    alignment: Alignment.center,
    child: count == 1
        ? const Icon(Icons.location_searching_rounded, size: 20, color: _color)
        : Text(
            '$count',
            style: const TextStyle(
              color: _color,
              fontWeight: FontWeight.w700,
              fontSize: 14,
            ),
          ),
  );
}
