import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/user_avatar.dart';

/// Mes gains : estimation de la période en cours et paies validées.
final myPayProvider = FutureProvider.autoDispose<MyPay>(
  (ref) => ref.read(repositoryProvider).myPay(),
);

/// Chef d'équipe : paie de la période écoulée encore en brouillon (ajustements possibles).
final draftRunProvider = FutureProvider.autoDispose<PayRunDetail?>((ref) async {
  final repo = ref.read(repositoryProvider);
  final draft = (await repo.payRuns()).where((r) => r.isDraft).firstOrNull;
  return draft == null ? null : repo.payRun(draft.id);
});

/// Chef d'équipe : estimation de la période en cours pour son équipe.
final teamPayProvider = FutureProvider.autoDispose<CurrentPay>(
  (ref) => ref.read(repositoryProvider).teamPay(),
);

String _capitalize(String s) =>
    s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

/// Écran à grand titre, rechargeable, avec les états de chargement et d'erreur.
class _PayScaffold<T> extends StatelessWidget {
  const _PayScaffold({
    required this.title,
    required this.value,
    required this.onRefresh,
    required this.builder,
  });

  final String title;
  final AsyncValue<T> value;
  final Future<void> Function() onRefresh;
  final List<Widget> Function(T data) builder;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: value.when(
          skipLoadingOnRefresh: true,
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
          data: (data) => ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.page,
              Space.sm,
              Space.page,
              Space.xxxl,
            ),
            children: builder(data),
          ),
        ),
      ),
    );
  }
}

/// Grand montant de la période, avec l'avancement de la période.
class _HeroAmount extends StatelessWidget {
  const _HeroAmount({
    required this.caption,
    required this.amount,
    required this.currency,
    required this.period,
    this.note,
  });

  final String caption;
  final int amount;
  final String currency;
  final PayPeriod period;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final now = DateTime.now();
    final progress = period.progress(now);
    final day = (progress * period.days).round().clamp(1, period.days);
    return SurfaceCard(
      padding: const EdgeInsets.all(Space.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            caption.toUpperCase(),
            style: text.labelSmall?.semibold.copyWith(
              color: scheme.onSurfaceVariant,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: Space.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              formatMoney(amount, currency),
              style: text.displaySmall?.semibold.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
                letterSpacing: -0.5,
              ),
            ),
          ),
          if (note != null) ...[
            const SizedBox(height: 2),
            Text(
              note!,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: Space.lg),
          ThinProgress(value: progress, height: 5),
          const SizedBox(height: Space.sm),
          Row(
            children: [
              Expanded(
                child: Text(
                  l.dayXofY(day, period.days),
                  style: text.bodySmall?.medium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: Space.sm),
              Flexible(
                child: Text(
                  formatRange(period.start, period.end),
                  textAlign: TextAlign.end,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Ligne d'un élément de gains : libellé, calcul (« 9 × 2 500 FCFA ») et montant.
class _ItemRow extends StatelessWidget {
  const _ItemRow(this.item, {required this.currency});

  final PayItem item;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final unit = item.unitAmount;
    return ListRow(
      title: item.label,
      subtitle: item.quantity != null && unit != null
          ? '${formatNumber(item.quantity!)} × ${formatMoney(unit.abs(), currency)}'
          : null,
      trailing: Text(
        '${item.amount > 0 ? '+' : ''}${formatMoney(item.amount, currency)}',
        style: text.bodyMedium?.medium.copyWith(
          color: item.isDeduction ? scheme.error : null,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

/// Ligne de total : libellé et montant en gras.
class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.label,
    required this.amount,
    required this.currency,
  });

  final String label;
  final int amount;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return ListRow(
      title: label,
      trailing: Text(
        formatMoney(amount, currency),
        style: text.bodyLarge?.semibold.copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

/// Détail des éléments, ou une note quand rien n'est encore acquis.
List<Widget> _itemsSection({
  required L l,
  required String header,
  required List<PayItem> items,
  required int total,
  required String currency,
  required String totalLabel,
  String? footer,
}) => [
  GroupedList(
    header: header,
    footer: footer,
    indent: Space.lg,
    children: [
      for (final item in items) _ItemRow(item, currency: currency),
      if (items.isEmpty) ListRow(title: l.noGainYet, chevron: false),
      _TotalRow(label: totalLabel, amount: total, currency: currency),
    ],
  ),
];

// ---------------------------------------------------------------------------

/// Agent ou chef : ses gains estimés en direct et ses paies validées.
class EarningsScreen extends ConsumerWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final pay = ref.watch(myPayProvider);
    final scheme = Theme.of(context).colorScheme;
    return _PayScaffold<MyPay>(
      title: l.myEarnings,
      value: pay,
      onRefresh: () => ref.refresh(myPayProvider.future),
      builder: (data) {
        final current = data.current;
        final estimate = data.estimate;
        final noGrid = estimate == null || estimate.gridName == null;
        return [
          _HeroAmount(
            caption: l.estimateCaption(current.period.label),
            amount: estimate?.gross ?? 0,
            currency: current.currency,
            period: current.period,
            note: l.calculatedLive,
          ),
          if (noGrid) ...[
            const SizedBox(height: Space.lg),
            InfoBanner(
              icon: Icons.info_outline_rounded,
              message: l.noPayGridYou,
              tone: Tone.info,
            ),
          ] else
            ..._itemsSection(
              l: l,
              header: l.periodDetail,
              items: estimate.items,
              total: estimate.gross,
              currency: current.currency,
              totalLabel: l.estimatedTotal,
              footer: l.finalAmountNote,
            ),
          GroupedList(
            header: l.validatedPays,
            footer: l.paidOutsideApp,
            children: [
              if (data.history.isEmpty)
                ListRow(
                  title: l.noValidatedPay,
                  chevron: false,
                ),
              for (final receipt in data.history)
                ListRow(
                  leading: IconSquircle(
                    icon: receipt.isPaid
                        ? Icons.check_rounded
                        : Icons.schedule_rounded,
                    color: receipt.isPaid
                        ? const Color(0xFF34A853)
                        : const Color(0xFFF59E0B),
                    size: 28,
                    solid: true,
                  ),
                  title: _capitalize(receipt.period.label),
                  subtitle: receipt.isPaid
                      ? l.paidOn(formatShortDate(receipt.paidAt!))
                      : l.validatedAwaitingPayment,
                  trailing: Text(
                    formatMoney(receipt.total, current.currency),
                    style: Theme.of(context).textTheme.bodyMedium?.medium
                        .copyWith(
                          color: scheme.onSurface,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                  ),
                  onTap: () =>
                      showReceipt(context, receipt, currency: current.currency),
                ),
            ],
          ),
        ];
      },
    );
  }
}

/// Reçu d'une paie validée : détail, ajustements, net et paiement.
Future<void> showReceipt(
  BuildContext context,
  PayReceipt receipt, {
  required String currency,
}) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  builder: (context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (context, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          Space.xxl,
        ),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.payOf(receipt.period.label),
                  style: text.headlineSmall,
                ),
              ),
              StatusPill(
                label: receipt.isPaid ? l.orderStatusPaid : l.toPayWord,
                color: toneColor(
                  context,
                  receipt.isPaid ? Tone.success : Tone.warning,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            formatRange(receipt.period.start, receipt.period.end),
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          ..._itemsSection(
            l: l,
            header: l.calculatedGains,
            items: receipt.items,
            total: receipt.gross,
            currency: currency,
            totalLabel: l.subtotal,
          ),
          if (receipt.adjustmentDetails.isNotEmpty)
            GroupedList(
              header: l.adjustments,
              indent: Space.lg,
              children: [
                for (final a in receipt.adjustmentDetails)
                  _ItemRow(a, currency: currency),
              ],
            ),
          GroupedList(
            header: l.paymentNoun,
            indent: Space.lg,
            children: [
              _TotalRow(
                label: l.netToPay,
                amount: receipt.total,
                currency: currency,
              ),
              ListRow(
                title: l.statusLabel,
                value: receipt.isPaid
                    ? l.paidOn(formatShortDate(receipt.paidAt!))
                    : l.pendingWord,
              ),
              if (receipt.paymentReference != null)
                ListRow(title: l.referenceWord, value: receipt.paymentReference),
            ],
          ),
        ],
      ),
    );
  },
);

// ---------------------------------------------------------------------------

/// Chef d'équipe : gains estimés de ses agents sur la période en cours.
class TeamEarningsScreen extends ConsumerWidget {
  const TeamEarningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final pay = ref.watch(teamPayProvider);
    final me = ref.watch(meProvider);
    return _PayScaffold<CurrentPay>(
      title: l.teamEarnings,
      value: pay,
      onRefresh: () => ref.refresh(teamPayProvider.future),
      builder: (data) {
        final agents = data.lines.where((x) => x.userId != me.id).toList()
          ..sort((a, b) => b.gross.compareTo(a.gross));
        final total = agents.fold<int>(0, (s, x) => s + x.gross);
        final withoutGrid = agents.where((x) => x.gridName == null).length;
        return [
          _HeroAmount(
            caption: l.teamCaption(data.period.label),
            amount: total,
            currency: data.currency,
            period: data.period,
            note: l.agentsLiveEstimate(agents.length),
          ),
          if (withoutGrid > 0) ...[
            const SizedBox(height: Space.lg),
            InfoBanner(
              icon: Icons.info_outline_rounded,
              message: l.agentsNoGrid(withoutGrid),
              tone: Tone.warning,
            ),
          ],
          GroupedList(
            header: l.agentsWord,
            footer: l.currentPeriodEstimate,
            children: [
              if (agents.isEmpty) ListRow(title: l.noAgentInTeamShort),
              for (final line in agents)
                ListRow(
                  leading: UserAvatar(
                    userId: line.userId,
                    version: null,
                    initials: line.initials,
                    size: 32,
                  ),
                  title: line.fullName,
                  subtitle: line.gridName ?? l.noGridWord,
                  trailing: Text(
                    formatMoney(line.gross, data.currency),
                    style: Theme.of(context).textTheme.bodyMedium?.medium
                        .copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                  ),
                  onTap: () => _showEstimate(context, line, data),
                ),
            ],
          ),
          _DraftRunSection(meId: me.id),
        ];
      },
    );
  }
}

/// Détail de l'estimation d'un agent de l'équipe.
Future<void> _showEstimate(
  BuildContext context,
  PayEstimate line,
  CurrentPay pay,
) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  builder: (context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(line.fullName, style: text.headlineSmall),
          const SizedBox(height: 2),
          Text(
            '${line.gridName ?? l.noGridWord} · ${pay.period.label}',
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          ..._itemsSection(
            l: l,
            header: l.estimatedDetail,
            items: line.items,
            total: line.gross,
            currency: pay.currency,
            totalLabel: l.estimatedTotal,
          ),
        ],
      ),
    );
  },
);

/// Paie de la période écoulée, en brouillon : le chef propose primes et retenues pour son équipe,
/// l'administrateur décide avant de valider la paie.
class _DraftRunSection extends ConsumerWidget {
  const _DraftRunSection({required this.meId});

  final String meId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final run = ref.watch(draftRunProvider).value;
    if (run == null) return const SizedBox.shrink();
    final text = Theme.of(context).textTheme;
    final lines = run.lines.where((x) => x.userId != meId).toList();
    if (lines.isEmpty) return const SizedBox.shrink();
    return GroupedList(
      header: l.payToApprove(run.label),
      footer: l.proposeBeforeValidation,
      children: [
        for (final line in lines)
          Builder(
            builder: (context) {
              final mine = run.adjustments.where(
                (a) => a.userId == line.userId,
              );
              final pending = mine.where((a) => a.status == 'proposed').length;
              return ListRow(
                leading: IconSquircle(
                  icon: Icons.tune_rounded,
                  color: pending > 0
                      ? const Color(0xFFF59E0B)
                      : const Color(0xFF6B7280),
                  size: 28,
                  solid: true,
                ),
                title: line.name,
                subtitle: [
                  formatMoney(line.total, run.currency),
                  if (pending > 0) l.proposalsPending(pending),
                  if (mine.any((a) => a.status == 'approved')) l.adjustedWord,
                ].join(' · '),
                trailing: Text(
                  l.proposeWord,
                  style: text.bodyMedium?.medium.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                onTap: () => _proposeAdjustment(
                  context,
                  ref,
                  run,
                  line.userId,
                  line.name,
                ),
              );
            },
          ),
      ],
    );
  }
}

/// Feuille de proposition : prime ou retenue, montant, motif (vu par l'agent).
Future<void> _proposeAdjustment(
  BuildContext context,
  WidgetRef ref,
  PayRunDetail run,
  String userId,
  String name,
) => showModalBottomSheet<void>(
  context: context,
  useSafeArea: true,
  isScrollControlled: true,
  showDragHandle: true,
  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
  builder: (context) => _AdjustmentSheet(run: run, userId: userId, name: name),
);

class _AdjustmentSheet extends ConsumerStatefulWidget {
  const _AdjustmentSheet({
    required this.run,
    required this.userId,
    required this.name,
  });

  final PayRunDetail run;
  final String userId;
  final String name;

  @override
  ConsumerState<_AdjustmentSheet> createState() => _AdjustmentSheetState();
}

class _AdjustmentSheetState extends ConsumerState<_AdjustmentSheet> {
  final _amount = TextEditingController();
  final _reason = TextEditingController();
  bool _bonus = true;
  bool _sending = false;

  @override
  void dispose() {
    _amount.dispose();
    _reason.dispose();
    super.dispose();
  }

  int get _value =>
      int.tryParse(_amount.text.replaceAll(RegExp(r'\D'), '')) ?? 0;

  Future<void> _send() async {
    final l = L.of(context);
    setState(() => _sending = true);
    try {
      await ref
          .read(repositoryProvider)
          .proposeAdjustment(
            widget.run.id,
            userId: widget.userId,
            amount: _bonus ? _value : -_value,
            reason: _reason.text.trim(),
          );
      ref.invalidate(draftRunProvider);
      if (!mounted) return;
      Navigator.pop(context);
      showMessage(context, l.proposalSentAdmin);
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) showMessage(context, e.message, error: true);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final history = widget.run.adjustments
        .where((a) => a.userId == widget.userId)
        .toList();
    final ready = _value > 0 && _reason.text.trim().length >= 3;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          MediaQuery.viewInsetsOf(context).bottom + Space.xxl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.name, style: text.headlineSmall),
            Text(
              l.payOf(widget.run.label),
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: Space.lg),
            AppSegmented<bool>(
              segments: {true: l.bonusWord, false: l.deductionWord},
              selected: _bonus,
              onChanged: (v) => setState(() => _bonus = v),
            ),
            const SizedBox(height: Space.md),
            SurfaceCard(
              padding: const EdgeInsets.symmetric(
                horizontal: Space.lg,
                vertical: Space.xs,
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _amount,
                    keyboardType: TextInputType.number,
                    autofocus: true,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l.amountWord,
                      suffixText: widget.run.currency == 'XOF'
                          ? 'FCFA'
                          : widget.run.currency,
                      border: InputBorder.none,
                      filled: false,
                    ),
                  ),
                  const Divider(height: 1),
                  TextField(
                    controller: _reason,
                    textCapitalization: TextCapitalization.sentences,
                    maxLength: 300,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l.reasonSeenByAgent,
                      hintText: l.adjustmentReasonHint,
                      border: InputBorder.none,
                      filled: false,
                      counterText: '',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: Space.lg),
            PillButton(
              label: _bonus ? l.proposeBonus : l.proposeDeduction,
              loading: _sending,
              onPressed: ready && !_sending ? _send : null,
            ),
            if (history.isNotEmpty) ...[
              GroupedList(
                header: l.alreadyProposed,
                indent: Space.lg,
                children: [
                  for (final a in history)
                    ListRow(
                      title: a.reason,
                      subtitle: switch (a.status) {
                        'approved' => l.approvedWord,
                        'rejected' => l.refusedWord,
                        _ => l.awaitingAdmin,
                      },
                      trailing: Text(
                        formatMoney(a.amount, widget.run.currency),
                        style: text.bodyMedium?.medium.copyWith(
                          color: a.amount < 0 ? scheme.error : null,
                        ),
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
