import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/phone_format.dart';
import '../../core/providers.dart';
import '../../core/sync.dart';
import '../../design/components.dart';
import '../../design/lucide.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../orders/order_screen.dart' show OutletOrdersSection;
import '../orders/orders.dart' show outletOrdersProvider;
import '../van_sales/outlet_credit.dart';
import 'outlet_activity.dart';
import 'outlet_models.dart';
import 'outlet_widgets.dart';
import 'outlets_controller.dart';
import 'visit_forms.dart';

/// Le point de vente dans Google Maps (application si installée, sinon le site).
Uri googleMapsPlace(LatLng p) => Uri.https('www.google.com', '/maps/search/', {
  'api': '1',
  'query': '${p.latitude},${p.longitude}',
});

/// Fiche d'un point de vente : informations, statut (avec commentaire) et historique.
class OutletScreen extends ConsumerWidget {
  const OutletScreen({super.key, required this.id, this.justAdded = false});

  final String id;

  /// Vient d'être ajouté : proposer la première visite.
  final bool justAdded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final detail = ref.watch(outletProvider(id));
    final form = ref.watch(outletFormProvider).value;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(detail.value?.outlet.name ?? l.outletWord),
        actions: [
          if (detail.value != null)
            IconButton(
              tooltip: l.editLabel,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(
                '/outlets/$id/edit',
                extra: detail.value!.outlet,
              ),
            ),
        ],
      ),
      body: switch (detail) {
        AsyncError(:final error) when detail.value == null => Padding(
          padding: const EdgeInsets.all(Space.page),
          child: InfoBanner(
            icon: Icons.wifi_off_rounded,
            message: ApiException.from(error).message,
          ),
        ),
        _ when detail.value == null => const Center(
          child: CircularProgressIndicator(),
        ),
        _ => RefreshIndicator(
          onRefresh: () {
            ref.invalidate(outletReadingsProvider(id));
            ref.invalidate(outletOrdersProvider(id));
            return ref.refresh(outletProvider(id).future);
          },
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.page,
              Space.sm,
              Space.page,
              Space.xxxl,
            ),
            children: [
              if (justAdded) AskFirstVisit(outletId: id),
              ..._content(context, ref, detail.value!, form, text, scheme),
            ],
          ),
        ),
      },
    );
  }

  List<Widget> _content(
    BuildContext context,
    WidgetRef ref,
    OutletDetail detail,
    OutletForm? form,
    TextTheme text,
    ColorScheme scheme,
  ) {
    final l = L.of(context);
    final o = detail.outlet;
    final fields = form?.fields ?? const <MissionField>[];
    final me = ref.watch(meProvider);
    final canOrder = me.hasOrders && !me.isTeamLead;
    // Vente directe depuis le camion : remplace la commande (livrée plus tard) comme action
    // principale ; la commande reste possible.
    final canSell = me.hasVanSales && !me.isTeamLead;
    return [
      if (o.photoId != null) ...[
        RemotePhoto(id: o.photoId!, label: l.storefrontOf(o.name)),
        const SizedBox(height: Space.md),
      ],
      Row(
        children: [
          OutletAvatar(category: o.category, status: o.status, size: 48),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(o.name, style: text.titleLarge),
                Text(
                  [
                    ?o.category,
                    o.zoneName == null
                        ? (o.located ? l.outOfZoneWord : l.toLocate)
                        : '${l.zoneWord} ${o.zoneName}',
                    // Importé sans coordonnées : le quartier dit où le chercher.
                    if (!o.located) ?o.place,
                  ].join(' · '),
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: Space.md),
      Row(
        children: [
          OutletStatusPill(o.status),
          const SizedBox(width: Space.sm),
          Flexible(
            child: Text(
              l.sinceDate(formatShortDate(o.statusChangedAt.toLocal())),
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
      if (o.frequencyDays > 0 || o.lastVisitAt != null) ...[
        const SizedBox(height: Space.md),
        _VisitCard(outlet: o),
      ],
      const SizedBox(height: Space.lg),
      // Ce que l'agent vient faire : visiter, commander.
      if (canSell) ...[
        PillButton(
          label: l.sellWord,
          icon: Icons.point_of_sale_rounded,
          onPressed: () => context.push('/outlets/${o.id}/sell'),
        ),
        const SizedBox(height: Space.sm),
      ],
      if (canVisitFreely(ref) || canOrder) ...[
        Row(
          children: [
            if (canVisitFreely(ref))
              Expanded(
                child: PillButton(
                  label: l.visitVerb,
                  icon: Icons.login_rounded,
                  style: canSell ? PillStyle.tonal : PillStyle.primary,
                  onPressed: () => startVisit(context, ref, o.id),
                ),
              ),
            if (canVisitFreely(ref) && canOrder)
              const SizedBox(width: Space.sm),
            if (canOrder)
              Expanded(
                child: PillButton(
                  label: l.orderWord,
                  icon: Icons.add_shopping_cart_rounded,
                  style: canVisitFreely(ref) || canSell
                      ? PillStyle.tonal
                      : PillStyle.primary,
                  onPressed: () => context.push('/outlets/${o.id}/order'),
                ),
              ),
          ],
        ),
        const SizedBox(height: Space.md),
      ],
      // Raccourcis, comme sur une fiche contact.
      SurfaceCard(
        padding: const EdgeInsets.symmetric(vertical: Space.sm),
        child: Row(
          children: [
            _QuickAction(
              icon: Icons.swap_horiz_rounded,
              label: l.statusLabel,
              onTap: () => _changeStatus(context, ref, o),
            ),
            if (o.phone != null)
              _QuickAction(
                icon: Icons.call_rounded,
                label: l.callWord,
                onTap: () => launchUrl(Uri.parse('tel:${o.phone}')),
              ),
            // Un produit concurrent absent du catalogue, vu dans ce commerce.
            if (me.hasProductAudits && !me.isTeamLead)
              _QuickAction(
                icon: Icons.add_box_outlined,
                label: l.competitorWord,
                onTap: () => context.push('/outlets/suggest?outlet=${o.id}'),
              ),
            if (o.position != null)
              _QuickAction(
                icon: Icons.directions_rounded,
                label: l.directionsWord,
                onTap: () => launchUrl(
                  googleMapsPlace(o.position!),
                  mode: LaunchMode.externalApplication,
                ),
              )
            else
              _QuickAction(
                icon: Icons.my_location_rounded,
                label: l.locateWord,
                onTap: () => _locate(context, ref, o),
              ),
          ],
        ),
      ),
      if (!o.located) ...[
        const SizedBox(height: Space.sm),
        Text(
          o.approx == null
              ? l.locateHint
              : (o.approxFromDistrict
                    ? l.approxDistrictHint
                    : l.approxCityHint),
          style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        // Position approximative (quartier ou centre-ville) : pour s'y rendre, pas pour la visite.
        if (o.approx != null) ...[
          const SizedBox(height: Space.sm),
          PillButton(
            label: o.approxFromDistrict
                ? l.directionsToDistrict
                : l.directionsToCity,
            icon: Icons.directions_rounded,
            style: PillStyle.outline,
            onPressed: () => launchUrl(
              googleMapsPlace(o.approx!),
              mode: LaunchMode.externalApplication,
            ),
          ),
        ],
      ],
      // Ce qui sert le plus sur le terrain d'abord ; chaque section : 5 lignes et « Voir tout ».
      if (ref.watch(meProvider).hasProductAudits) ...[
        const SizedBox(height: Space.lg),
        OutletProductsSection(outletId: o.id),
      ],
      if (ref.watch(meProvider).hasOrders) ...[
        const SizedBox(height: Space.lg),
        OutletOrdersSection(outletId: o.id),
      ],
      if (me.hasVanSales) ...[
        const SizedBox(height: Space.lg),
        OutletCreditSection(outletId: o.id, outletName: o.name),
      ],
      const SizedBox(height: Space.lg),
      OutletVisitsSection(outletId: o.id, visits: detail.visits),
      const SizedBox(height: Space.lg),
      // Informations de la fiche : repliées, elles ne chargent pas l'écran.
      SurfaceCard(
        padding: EdgeInsets.zero,
        child: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            tilePadding: const EdgeInsets.symmetric(horizontal: Space.md),
            childrenPadding: const EdgeInsets.fromLTRB(
              Space.md,
              0,
              Space.md,
              Space.md,
            ),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            leading: Icon(Icons.info_outline_rounded, color: scheme.primary),
            title: Text(l.informationWord),
            subtitle: Text(
              [
                if (o.managerName != null) o.managerName!,
                if (o.phone != null) displayPhone(o.phone!),
                if (o.landmark != null) o.landmark!,
              ].join(' · ').ifEmpty(l.managerPhoneLandmark),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            children: [
              _Info(l.managerWord, o.managerName),
              _Info(
                l.phoneWord,
                o.phone == null ? null : displayPhone(o.phone!),
              ),
              _Info(l.landmarkWord, o.landmark),
              _Info(l.placeWord, o.place),
              for (final f in fields.where((f) => f.type != FieldType.photo))
                _Info(f.label, _value(f, o.data[f.key], l)),
              _Info(l.followedBy, o.agentName ?? l.noManagerZone),
              _Info(l.addedBy, o.createdBy),
              for (final f in fields.where(
                (f) => f.type == FieldType.photo && o.data[f.key] is String,
              )) ...[
                const SizedBox(height: Space.md),
                Text(f.label, style: text.titleSmall),
                const SizedBox(height: Space.xs),
                RemotePhoto(id: o.data[f.key] as String, label: f.label),
              ],
            ],
          ),
        ),
      ),
      const SizedBox(height: Space.lg),
      FicheSection(
        title: l.statusHistory,
        summary:
            '${outletStatusLabel(o.status, l)} ${l.sinceDate(formatShortDate(o.statusChangedAt.toLocal()))}',
        rows: [
          for (final h in detail.history.take(FicheSection.shown))
            StatusChangeRow(change: h),
        ],
        seeAllLabel: l.seeAllHistory(detail.history.length),
        onSeeAll: detail.history.length > FicheSection.shown
            ? () => context.push('/outlets/${o.id}/history')
            : null,
      ),
    ];
  }

  static String? _value(MissionField f, Object? v, L l) {
    if (v == null || v == '') return null;
    if (f.type == FieldType.boolean) return v == true ? l.fieldYes : l.fieldNo;
    if (f.type == FieldType.date && v is String) {
      return formatShortDate(DateTime.parse(v));
    }
    if (v is num) return formatNumber(v);
    return '$v';
  }

  Future<void> _changeStatus(
    BuildContext context,
    WidgetRef ref,
    Outlet o,
  ) async {
    final result = await showModalBottomSheet<(OutletStatus, String)>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _StatusSheet(current: o.status),
    );
    if (result == null || !context.mounted) return;
    final l = L.of(context);
    final (status, comment) = result;
    await _run(
      context,
      () => sendOutletAction(
        ref,
        kind: 'status',
        outletId: o.id,
        name: o.name,
        body: {
          'status': status.code,
          if (comment.isNotEmpty) 'comment': comment,
        },
      ),
      done: status == o.status
          ? l.commentAdded
          : l.statusSet(outletStatusLabel(status, l)),
    );
  }

  Future<void> _locate(BuildContext context, WidgetRef ref, Outlet o) async {
    final p = await ref.read(trackerProvider).freshPosition();
    if (!context.mounted) return;
    final l = L.of(context);
    if (p == null) {
      return showMessage(context, l.locateFailed, error: true);
    }
    await _run(
      context,
      () => sendOutletAction(
        ref,
        kind: 'update',
        outletId: o.id,
        name: o.name,
        body: {'lat': p.latitude, 'lng': p.longitude, 'accuracy': p.accuracy},
      ),
      done: l.positionSaved,
    );
  }

  Future<void> _run(
    BuildContext context,
    Future<OutletSaved> Function() action, {
    required String done,
  }) async {
    tapFeedback();
    try {
      final saved = await action();
      if (!context.mounted) return;
      showMessage(
        context,
        saved.outcome == SubmitOutcome.queued
            ? L.of(context).savedOnPhoneQueued
            : done,
      );
    } catch (error) {
      final e = ApiException.from(error);
      HapticFeedback.heavyImpact();
      if (context.mounted) showMessage(context, e.message, error: true);
    }
  }
}

class _Info extends StatelessWidget {
  const _Info(this.label, this.value);

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          Expanded(
            child: Text(
              value ?? '—',
              style: text.bodyMedium?.copyWith(
                color: value == null ? scheme.onSurfaceVariant : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Choix du nouveau statut et commentaire facultatif.
class _StatusSheet extends StatefulWidget {
  const _StatusSheet({required this.current});

  final OutletStatus current;

  @override
  State<_StatusSheet> createState() => _StatusSheetState();
}

class _StatusSheetState extends State<_StatusSheet> {
  late OutletStatus _status = widget.current;
  final _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l = L.of(context);
    final changed =
        _status != widget.current || _comment.text.trim().isNotEmpty;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          Space.xxl + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.changeStatusTitle, style: text.titleLarge),
            const SizedBox(height: Space.md),
            for (final s in OutletStatus.values)
              ListTile(
                selected: _status == s,
                onTap: () => setState(() => _status = s),
                contentPadding: EdgeInsets.zero,
                trailing: _status == s
                    ? Icon(Icons.check_circle_rounded, color: s.color)
                    : const Icon(Icons.circle_outlined),
                title: Row(
                  children: [
                    LucideIcon(s.icon, color: s.color, size: 20),
                    const SizedBox(width: Space.sm),
                    Flexible(
                      child: Text.rich(
                        TextSpan(
                          text: outletStatusLabel(s, l),
                          children: [
                            if (s == widget.current)
                              TextSpan(
                                text: '  ${l.currentTag}',
                                style: text.bodySmall,
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: Space.sm),
            TextField(
              controller: _comment,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l.commentOptional,
                hintText: l.commentHintStatus,
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: Space.lg),
            PillButton(
              label: l.saveWord,
              icon: Icons.check_rounded,
              onPressed: changed
                  ? () =>
                        Navigator.pop(context, (_status, _comment.text.trim()))
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

/// Suivi des visites : dernière visite, prochaine visite due ou retard. Le chef règle la
/// fréquence propre au point de vente.
class _VisitCard extends ConsumerWidget {
  const _VisitCard({required this.outlet});

  final Outlet outlet;

  Future<void> _frequency(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final picked = await pickOption<int>(
      context,
      title: l.visitThisOutlet,
      selected: outlet.visitFrequencyDays ?? 0,
      options: {
        0: l.defaultFrequency,
        for (final d in [7, 14, 30, 60, 90]) d: l.everyNDays(d),
      },
    );
    if (picked == null || !context.mounted) return;
    try {
      await sendOutletAction(
        ref,
        kind: 'update',
        outletId: outlet.id,
        name: outlet.name,
        body: {'visitFrequencyDays': picked.value == 0 ? null : picked.value},
      );
      if (context.mounted) {
        showMessage(context, l.visitFrequencySaved);
      }
    } catch (error) {
      final e = ApiException.from(error);
      if (context.mounted) showMessage(context, e.message, error: true);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l = L.of(context);
    final o = outlet;
    final late = o.overdue && o.dueAt != null
        ? DateTime.now().difference(o.dueAt!).inDays.clamp(1, 9999)
        : 0;
    final leader = ref.watch(meProvider).isTeamLead;
    return SurfaceCard(
      child: Row(
        children: [
          Icon(
            o.overdue ? Icons.schedule_rounded : Icons.event_available_rounded,
            color: o.overdue ? OutletPin.overdueColor : scheme.onSurfaceVariant,
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(outletVisitLabel(o, l), style: text.bodyLarge),
                if (o.frequencyDays > 0)
                  Text(
                    o.overdue
                        ? l.overdueBy(late, o.frequencyDays)
                        : l.nextVisitBefore(
                            formatShortDate(o.dueAt!),
                            o.frequencyDays,
                          ),
                    style: text.bodySmall?.copyWith(
                      color: o.overdue
                          ? OutletPin.overdueColor
                          : scheme.onSurfaceVariant,
                      fontWeight: o.overdue ? FontWeight.w600 : null,
                    ),
                  ),
              ],
            ),
          ),
          if (leader)
            IconButton(
              tooltip: l.visitFrequency,
              icon: const Icon(Icons.tune_rounded),
              onPressed: () => _frequency(context, ref),
            ),
        ],
      ),
    );
  }
}

/// Raccourci de la fiche : icône dans un rond, libellé dessous.
class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Expanded(
      child: Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.card),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: Space.sm),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: scheme.primary.withValues(alpha: 0.1),
                  child: Icon(icon, color: scheme.primary),
                ),
                const SizedBox(height: 6),
                Text(label, style: Theme.of(context).textTheme.labelMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension on String {
  String ifEmpty(String fallback) => isEmpty ? fallback : this;
}

/// Un changement de statut : de quoi à quoi, le commentaire, quand et par qui.
class StatusChangeRow extends StatelessWidget {
  const StatusChangeRow({super.key, required this.change});

  final OutletChange change;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final l = L.of(context);
    final h = change;
    return ListTile(
      leading: LucideIcon(h.to.icon, size: 20, color: h.to.color),
      title: Text(
        h.from == null
            ? '${l.addedWord} · ${outletStatusLabel(h.to, l)}'
            : h.from == h.to
            ? l.noteWord
            : '${outletStatusLabel(h.from!, l)} → ${outletStatusLabel(h.to, l)}',
        style: text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (h.comment != null) Text('« ${h.comment} »'),
          Text(
            [
              l.dateAtTime(formatShortDate(h.at), formatTime(h.at)),
              ?h.user,
            ].join(' · '),
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Tout l'historique du statut d'un point de vente.
class OutletHistoryScreen extends ConsumerWidget {
  const OutletHistoryScreen({super.key, required this.outletId});

  final String outletId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(outletProvider(outletId)).value;
    return Scaffold(
      appBar: AppBar(title: Text(L.of(context).statusHistory)),
      body: detail == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(
                Space.page,
                Space.sm,
                Space.page,
                Space.xxxl,
              ),
              children: [
                SurfaceCard(
                  padding: EdgeInsets.zero,
                  child: Column(
                    children: [
                      for (final (i, h) in detail.history.indexed) ...[
                        if (i > 0) const Divider(height: 1, indent: 52),
                        StatusChangeRow(change: h),
                      ],
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
