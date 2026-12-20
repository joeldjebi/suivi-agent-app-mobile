import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';

/// Inscription de la structure pas encore validée (ou refusée) par l'éditeur :
/// l'app est bloquée tant que l'éditeur n'a pas validé le compte.
class PendingScreen extends ConsumerWidget {
  const PendingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final branding = ref.watch(brandingProvider);
    final auth = ref.watch(authProvider);
    final me = auth is SignedIn ? auth.me : null;
    final rejected = me?.rejected ?? false;
    final reason = me?.rejectionReason;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(Space.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: IconSquircle(
                  icon: rejected
                      ? Icons.cancel_rounded
                      : Icons.hourglass_top_rounded,
                  color: rejected ? scheme.error : scheme.primary,
                  size: 56,
                ),
              ),
              const SizedBox(height: Space.xl),
              Text(
                rejected ? l.pendingTitleRejected : l.pendingTitle,
                textAlign: TextAlign.center,
                style: text.headlineSmall,
              ),
              const SizedBox(height: Space.sm),
              Text(
                rejected
                    ? l.pendingBodyRejected(branding.displayName)
                    : l.pendingBody(branding.displayName),
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              if (rejected && reason != null && reason.isNotEmpty) ...[
                const SizedBox(height: Space.lg),
                Container(
                  padding: const EdgeInsets.all(Space.lg),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(Radii.card),
                  ),
                  child: Text(
                    reason,
                    textAlign: TextAlign.center,
                    style: text.bodyMedium,
                  ),
                ),
              ],
              const SizedBox(height: Space.xxl),
              PillButton(
                label: l.retry,
                icon: Icons.refresh_rounded,
                onPressed: () => ref.read(authProvider.notifier).restore(),
              ),
              const SizedBox(height: Space.sm),
              PillButton(
                label: l.logout,
                style: PillStyle.outline,
                onPressed: () => ref.read(authProvider.notifier).logout(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
