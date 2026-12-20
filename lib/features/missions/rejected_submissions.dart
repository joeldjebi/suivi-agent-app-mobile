import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/database.dart';
import '../../core/format.dart';
import '../../core/sync.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import 'missions_controller.dart';

/// Ce que l'agent peut faire, selon le motif du refus.
String rejectionHint(String? code, L l) => switch (code) {
  'DAY_REQUIRED' => l.rejectionDayRequired,
  'WRONG_ZONE' => l.rejectionWrongZone,
  'INVALID_FORM' => l.rejectionInvalidForm,
  'MISSION_CLOSED' => l.rejectionMissionClosed,
  'NOT_FOUND' => l.rejectionNotFound,
  'VISIT_FORM_NOT_ALLOWED' => l.rejectionVisitFormNotAllowed,
  'VISIT_TOO_FAR' || 'POSITION_REQUIRED' => l.rejectionTooFar,
  _ => l.rejectionDefault,
};

/// Bandeau des formulaires refusés (écran Journée et Missions) : rien ne doit passer inaperçu.
class RejectedSubmissionsBanner extends ConsumerWidget {
  const RejectedSubmissionsBanner({super.key, this.padding = EdgeInsets.zero});

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final rejected = ref.watch(rejectedSubmissionsProvider).value ?? const [];
    if (rejected.isEmpty) return const SizedBox.shrink();
    final n = rejected.length;
    return Padding(
      padding: padding,
      child: InfoBanner(
        icon: Icons.error_outline_rounded,
        tone: Tone.danger,
        message: l.rejectedFormsBanner(n),
        action: TextButton(
          onPressed: () => showRejectedSubmissions(context),
          child: Text(l.see),
        ),
      ),
    );
  }
}

/// Liste des formulaires refusés, avec le motif et les actions possibles.
Future<void> showRejectedSubmissions(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => const _RejectedSheet(),
    );

class _RejectedSheet extends ConsumerWidget {
  const _RejectedSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final rejected = ref.watch(rejectedSubmissionsProvider).value ?? const [];
    if (rejected.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(Space.xxl),
        child: Text(
          l.noRejectedForm,
          textAlign: TextAlign.center,
          style: text.bodyLarge,
        ),
      );
    }
    return ListView(
      shrinkWrap: true,
      padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xxl),
      children: [
        Text(l.rejectedFormsTitle, style: text.titleLarge?.bold),
        const SizedBox(height: Space.xs),
        Text(
          l.rejectedFormsIntro,
          style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: Space.lg),
        for (final s in rejected) _RejectedTile(row: s),
      ],
    );
  }
}

class _RejectedTile extends ConsumerWidget {
  const _RejectedTile({required this.row});

  final PendingSubmission row;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final retry =
        canRetrySubmission(row.errorCode) &&
        (!isFreeVisit(row) || freeVisitOf(row) != null);
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: SurfaceCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(row.missionTitle, style: text.titleSmall?.semibold),
            Text(
              l.submittedAtOn(formatShortDate(row.submittedAt.toLocal()), formatTime(row.submittedAt.toLocal())),
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: Space.sm),
            Text(
              row.error ?? l.rejectedWord,
              style: text.bodyMedium?.copyWith(color: scheme.error),
            ),
            const SizedBox(height: Space.xs),
            Text(
              rejectionHint(row.errorCode, l),
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: Space.sm),
            // Passe à la ligne sur les petits écrans plutôt que de déborder.
            Wrap(
              alignment: WrapAlignment.end,
              spacing: Space.sm,
              runSpacing: Space.xs,
              children: [
                TextButton.icon(
                  onPressed: () =>
                      unawaited(discardSubmission(ref, row.clientId)),
                  icon: const Icon(Icons.delete_outline_rounded),
                  label: Text(l.deleteLabel),
                  style: TextButton.styleFrom(foregroundColor: scheme.error),
                ),
                if (retry)
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).pop();
                      final visit = freeVisitOf(row);
                      context.push(
                        visit != null
                            ? '/outlets/${visit.outletId}/visit?form=${visit.typeId}&retry=${row.clientId}'
                            : '/missions/${row.missionId}/new?retry=${row.clientId}',
                      );
                    },
                    icon: const Icon(Icons.edit_note_rounded),
                    label: Text(l.correctLabel),
                    // Le thème donne aux boutons pleins toute la largeur : ici, sa taille naturelle.
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(0, 44),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
