import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import 'team_controller.dart';

/// Chef d'équipe : demandes de zone à valider (RG-07, RG-19).
class RequestsScreen extends ConsumerWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final requests = ref.watch(requestsProvider);
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final count = requests.value?.length ?? 0;
    // Ouvert par-dessus un écran (chef avec les points de vente : plus d'onglet Demandes) :
    // barre de titre et retour ; sinon, grand titre d'onglet.
    final pushed = context.canPop();

    return Scaffold(
      appBar: pushed ? AppBar(title: Text(l.zoneRequests)) : null,
      body: RefreshIndicator(
        onRefresh: () => ref.read(requestsProvider.notifier).refresh(),
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            Space.page,
            pushed ? Space.sm : MediaQuery.paddingOf(context).top + Space.lg,
            Space.page,
            Space.xxl,
          ),
          children: [
            if (!pushed) ...[
              Text(l.requestsTitle, style: text.headlineMedium),
              const SizedBox(height: 2),
            ],
            Text(
              count == 0 ? l.noRequestWaiting : l.zoneChoicesToApprove(count),
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: Space.lg),
            ...requests.when(
              loading: () => [
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(Space.xxxl),
                    child: CircularProgressIndicator(),
                  ),
                ),
              ],
              error: (e, _) => [
                InfoBanner(
                  icon: Icons.wifi_off_rounded,
                  message: ApiException.from(e).message,
                ),
              ],
              data: (list) => list.isEmpty
                  ? [
                      Padding(
                        padding: const EdgeInsets.only(top: Space.xxxl),
                        child: Text(
                          l.allUpToDate,
                          textAlign: TextAlign.center,
                          style: text.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ]
                  : [
                      for (final r in list)
                        Padding(
                          padding: const EdgeInsets.only(bottom: Space.sm),
                          child: _RequestCard(request: r),
                        ),
                    ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RequestCard extends ConsumerStatefulWidget {
  const _RequestCard({required this.request});

  final PendingRequest request;

  @override
  ConsumerState<_RequestCard> createState() => _RequestCardState();
}

class _RequestCardState extends ConsumerState<_RequestCard> {
  bool _busy = false;
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(
      const Duration(seconds: 30),
      (_) => mounted ? setState(() {}) : null,
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _decide(bool approve) async {
    final l = L.of(context);
    String? reason;
    if (!approve) {
      reason = await _askReason(context, widget.request.agentName);
      if (reason == null) return;
    }
    setState(() => _busy = true);
    try {
      await ref
          .read(requestsProvider.notifier)
          .decide(widget.request.id, approve: approve, reason: reason);
      if (mounted) {
        showMessage(
          context,
          approve
              ? l.zoneApprovedFor(
                  widget.request.zoneName,
                  widget.request.agentName,
                )
              : l.requestRefused,
        );
      }
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) showMessage(context, e.message, error: true);
      unawaited(ref.read(requestsProvider.notifier).refresh());
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final r = widget.request;
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final remaining = r.expiresAt?.difference(DateTime.now());
    final urgent = remaining != null && remaining.inMinutes < 5;
    final initials = r.agentName
        .split(' ')
        .map((p) => p.isEmpty ? '' : p[0])
        .take(2)
        .join()
        .toUpperCase();

    // Grande police : l'échéance passe sous le nom au lieu de l'écraser à droite.
    final stacked = largeText(context);
    final expiry = remaining == null
        ? null
        : Text(
            remaining.isNegative
                ? l.expiredWord
                : l.expiresInMin(remaining.inMinutes + 1),
            style: text.labelMedium?.copyWith(
              color: urgent ? scheme.error : toneColor(context, Tone.warning),
            ),
          );
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusAvatar(
                initials: initials,
                ringColor: toneColor(context, Tone.warning),
              ),
              const SizedBox(width: Space.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.agentName,
                      style: text.titleSmall?.copyWith(fontSize: 15),
                    ),
                    Text(
                      '${r.isChange ? l.changeToward : l.zoneWord} ${r.zoneName} · ${formatAgo(r.createdAt)}',
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    if (stacked && expiry != null) expiry,
                  ],
                ),
              ),
              if (!stacked && expiry != null) RightText(child: expiry),
            ],
          ),
          const SizedBox(height: Space.md),
          Row(
            children: [
              Expanded(
                child: PillButton(
                  label: l.refuseWord,
                  style: PillStyle.outline,
                  height: 42,
                  onPressed: _busy ? null : () => _decide(false),
                ),
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: PillButton(
                  label: l.validateWord,
                  height: 42,
                  loading: _busy,
                  onPressed: () => _decide(true),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Motif du refus (facultatif) : l'agent le voit dans sa notification.
Future<String?> _askReason(BuildContext context, String agentName) =>
    showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (_) => _ReasonSheet(agentName: agentName),
    );

/// Le champ appartient à la feuille : il vit jusqu'à la fin de l'animation de fermeture.
class _ReasonSheet extends StatefulWidget {
  const _ReasonSheet({required this.agentName});

  final String agentName;

  @override
  State<_ReasonSheet> createState() => _ReasonSheetState();
}

class _ReasonSheetState extends State<_ReasonSheet> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        Space.xxl,
        0,
        Space.xxl,
        Space.xxl + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.refuseRequest,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: Space.xs),
          Text(
            l.agentWillChooseOther(widget.agentName),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: Space.lg),
          TextField(
            controller: _reason,
            maxLength: 500,
            maxLines: 3,
            minLines: 1,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(hintText: l.reasonOptional),
          ),
          const SizedBox(height: Space.sm),
          PillButton(
            label: l.refuseWord,
            style: PillStyle.danger,
            onPressed: () => Navigator.pop(context, _reason.text.trim()),
          ),
          const SizedBox(height: Space.sm),
          PillButton(
            label: l.cancel,
            style: PillStyle.outline,
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
