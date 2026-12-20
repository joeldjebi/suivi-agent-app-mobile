import 'package:flutter/material.dart';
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
import '../missions/submission_answers.dart';
import 'outlet_widgets.dart';

/// Visite d'un point de vente dans l'historique (mission ou visite libre).
class VisitSummary {
  VisitSummary({
    required this.id,
    required this.title,
    required this.formName,
    required this.agentId,
    required this.agent,
    required this.at,
    required this.status,
    this.missionId,
    this.rejectedReason,
    this.distance,
    this.readings = 0,
    this.photoId,
  });

  final String id;

  /// Première photo de la visite (miniature).
  final String? photoId;

  /// null : visite libre (sans mission).
  final String? missionId;
  final String title;
  final String formName;
  final String agentId;
  final String agent;
  final DateTime at;
  final String status;
  final String? rejectedReason;
  final int? distance;

  /// Produits relevés pendant la visite.
  final int readings;

  bool get rejected => status == 'rejected';

  factory VisitSummary.fromJson(Map<String, dynamic> j) => VisitSummary(
    id: j['id'] as String,
    missionId: j['missionId'] as String?,
    title: j['title'] as String? ?? '',
    formName: j['formName'] as String? ?? '',
    agentId: j['agentId'] as String,
    agent: j['agent'] as String? ?? '',
    at: DateTime.parse(j['submittedAt'] as String).toLocal(),
    status: j['status'] as String? ?? 'accepted',
    rejectedReason: j['rejectedReason'] as String?,
    distance: (j['distance'] as num?)?.toInt(),
    // Liste : le nombre de produits relevés ; détail : les relevés eux-mêmes.
    photoId: j['photoId'] as String?,
    readings: switch (j['readings']) {
      final num n => n.toInt(),
      final List l => l.length,
      _ => 0,
    },
  );
}

/// « Visite libre · Audit » ou le titre de la mission.
String visitSummaryLabel(VisitSummary v, L l) =>
    v.missionId == null ? l.freeVisitForm(v.formName) : v.title;

/// Relevé d'un produit pendant une visite.
class VisitReading {
  VisitReading({
    required this.product,
    this.presence,
    this.stock,
    this.price,
    this.sold,
    this.losses,
  });

  final CatalogProduct product;
  final bool? presence;
  final num? stock;
  final num? price;
  final num? sold;
  final num? losses;

  factory VisitReading.fromJson(Map<String, dynamic> j) => VisitReading(
    product: CatalogProduct.fromJson({...j, 'id': j['productId']}),
    presence: j['presence'] as bool?,
    stock: j['stock'] as num?,
    price: j['price'] as num?,
    sold: j['sold'] as num?,
    losses: j['losses'] as num?,
  );
}

class VisitDetail {
  VisitDetail({
    required this.visit,
    required this.outletId,
    required this.outletName,
    required this.fields,
    required this.data,
    required this.readings,
  });

  final VisitSummary visit;
  final String outletId;
  final String outletName;
  final List<MissionField> fields;
  final Map<String, dynamic> data;
  final List<VisitReading> readings;

  factory VisitDetail.fromJson(Map<String, dynamic> j) => VisitDetail(
    visit: VisitSummary.fromJson(j),
    outletId: j['outletId'] as String,
    outletName: j['outletName'] as String? ?? '',
    fields: [
      for (final f in j['fields'] as List? ?? const [])
        MissionField.fromJson(f as Map<String, dynamic>),
    ],
    data: (j['data'] as Map?)?.cast<String, dynamic>() ?? const {},
    readings: [
      for (final r in j['readings'] as List? ?? const [])
        VisitReading.fromJson(r as Map<String, dynamic>),
    ],
  );
}

/// Visites d'un point de vente : toutes ou les miennes, les `limit` plus récentes.
final outletVisitsProvider = FutureProvider.autoDispose
    .family<
      ({List<VisitSummary> items, int total}),
      ({String outletId, bool mine, int limit})
    >((ref, key) async {
      final json = await ref
          .read(repositoryProvider)
          .outletVisits(key.outletId, mine: key.mine, limit: key.limit);
      return (
        items: [
          for (final v in json['items'] as List)
            VisitSummary.fromJson(v as Map<String, dynamic>),
        ],
        total: (json['total'] as num).toInt(),
      );
    });

final visitDetailProvider = FutureProvider.autoDispose
    .family<VisitDetail, String>(
      (ref, id) async => VisitDetail.fromJson(
        await ref.read(repositoryProvider).visitDetail(id),
      ),
    );

/// Historique des visites d'un point de vente. L'agent voit d'abord les siennes, et peut
/// afficher celles de toute l'équipe ; le chef voit celles de son équipe.
class OutletVisitsScreen extends ConsumerStatefulWidget {
  const OutletVisitsScreen({super.key, required this.outletId});

  final String outletId;

  @override
  ConsumerState<OutletVisitsScreen> createState() => _OutletVisitsScreenState();
}

class _OutletVisitsScreenState extends ConsumerState<OutletVisitsScreen> {
  static const _page = 30;
  late bool _mine = !ref.read(meProvider).isTeamLead;
  int _limit = _page;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final leader = ref.watch(meProvider).isTeamLead;
    final key = (outletId: widget.outletId, mine: _mine, limit: _limit);
    final visits = ref.watch(outletVisitsProvider(key));
    final data = visits.value;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.visitsHistory)),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(outletVisitsProvider(key).future),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            Space.sm,
            Space.page,
            Space.xxxl,
          ),
          children: [
            if (!leader) ...[
              AppSegmented<bool>(
                segments: {true: l.myVisits, false: l.wholeTeam},
                selected: _mine,
                onChanged: (v) => setState(() {
                  _mine = v;
                  _limit = _page;
                }),
              ),
              const SizedBox(height: Space.md),
            ],
            ...switch (visits) {
              AsyncError(:final error) when data == null => [
                InfoBanner(
                  icon: Icons.wifi_off_rounded,
                  message: ApiException.from(error).message,
                ),
              ],
              _ when data == null => [
                const Padding(
                  padding: EdgeInsets.all(Space.xxl),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ],
              _ when data.items.isEmpty => [
                Padding(
                  padding: const EdgeInsets.all(Space.xxl),
                  child: Text(
                    _mine ? l.youHaventVisited : l.noVisitYetShort,
                    textAlign: TextAlign.center,
                    style: text.bodyLarge,
                  ),
                ),
              ],
              _ => [
                Text(l.visitsCount(data.total), style: text.bodySmall),
                const SizedBox(height: Space.sm),
                SurfaceCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final (i, v) in data.items.indexed) ...[
                        if (i > 0) const Divider(height: 1, indent: 56),
                        VisitTile(visit: v, showAgent: !_mine),
                      ],
                    ],
                  ),
                ),
                if (data.total > data.items.length) ...[
                  const SizedBox(height: Space.md),
                  PillButton(
                    label: l.seeMore,
                    style: PillStyle.outline,
                    loading: visits.isLoading,
                    onPressed: () => setState(() => _limit += _page),
                  ),
                ],
              ],
            },
          ],
        ),
      ),
    );
  }
}

/// Ligne d'une visite : formulaire ou mission, date, agent, produits relevés ; rejetée en
/// rouge. Le toucher ouvre son détail.
class VisitTile extends StatelessWidget {
  const VisitTile({super.key, required this.visit, this.showAgent = true});

  final VisitSummary visit;
  final bool showAgent;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final danger = toneColor(context, Tone.danger);
    final l = L.of(context);
    final v = visit;
    return ListTile(
      leading: v.photoId != null && !v.rejected
          ? PhotoThumb(id: v.photoId!, label: l.visitPhoto)
          : Icon(
              v.rejected
                  ? Icons.block_rounded
                  : Icons.assignment_turned_in_outlined,
              color: v.rejected ? danger : scheme.primary,
            ),
      title: Text(
        visitSummaryLabel(v, l),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        [
          l.dateAtTime(formatShortDate(v.at), formatTime(v.at)),
          if (showAgent && v.agent.isNotEmpty) v.agent,
          if (v.readings > 0) l.readingsCount(v.readings),
          if (v.rejected) l.rejectedLower,
        ].join(' · '),
        style: v.rejected ? TextStyle(color: danger) : null,
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => context.push('/visits/${v.id}'),
    );
  }
}

/// Détail d'une visite : qui, quand, où ; réponses du formulaire, photos, et relevé de chaque
/// produit (présence, stock, prix, ventes, pertes).
class VisitDetailScreen extends ConsumerWidget {
  const VisitDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final detail = ref.watch(visitDetailProvider(id));
    final d = detail.value;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.visitWord)),
      body: switch (detail) {
        AsyncError(:final error) when d == null => Padding(
          padding: const EdgeInsets.all(Space.page),
          child: InfoBanner(
            icon: Icons.wifi_off_rounded,
            message: ApiException.from(error).message,
          ),
        ),
        _ when d == null => const Center(child: CircularProgressIndicator()),
        _ => ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            Space.sm,
            Space.page,
            Space.xxxl,
          ),
          children: [
            Text(visitSummaryLabel(d.visit, l), style: text.titleLarge),
            const SizedBox(height: 2),
            Text(
              [
                l.dateAtTime(
                  formatShortDate(d.visit.at),
                  formatTime(d.visit.at),
                ),
                d.visit.agent,
                if (d.visit.distance != null)
                  l.atDistance(formatDistance(d.visit.distance!)),
              ].join(' · '),
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: Space.sm),
            InkWell(
              onTap: () => openOutlet(context, d.outletId),
              child: Row(
                children: [
                  Icon(
                    Icons.storefront_rounded,
                    size: 18,
                    color: scheme.primary,
                  ),
                  const SizedBox(width: Space.xs),
                  Text(
                    d.outletName,
                    style: text.bodyMedium?.copyWith(color: scheme.primary),
                  ),
                ],
              ),
            ),
            if (d.visit.rejected) ...[
              const SizedBox(height: Space.md),
              InfoBanner(
                icon: Icons.block_rounded,
                tone: Tone.danger,
                message: l.visitRejected(d.visit.rejectedReason ?? ''),
              ),
            ],
            SubmissionAnswers(
              fields: d.fields,
              data: d.data,
              // Noms et unités des produits relevés, fournis avec la visite.
              products: {
                for (final f in d.fields)
                  if (f.type == FieldType.products)
                    f.key: [for (final r in d.readings) r.product],
              },
            ),
          ],
        ),
      },
    );
  }
}
