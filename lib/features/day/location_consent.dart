import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/platform.dart';
import '../../core/tracking.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';

/// Explique le partage de position avant la demande système (transparence, ARTCI),
/// puis demande l'autorisation. Renvoie vrai si le suivi peut démarrer.
Future<bool> ensureLocationConsent(
  BuildContext context,
  LocationTracker tracker, {
  required String structure,
  required bool trackDuringPause,
}) async {
  var access = await tracker.access();
  if (access == LocationAccess.granted ||
      access == LocationAccess.needsAlways) {
    return true;
  }
  if (!context.mounted) return false;
  final l = L.of(context);

  // Navigateur : pas de réglages à ouvrir depuis la page, on explique où autoriser.
  if (AppPlatform.isWeb &&
      (access == LocationAccess.serviceDisabled ||
          access == LocationAccess.deniedForever)) {
    await confirmSheet(
      context,
      title: l.locBlockedTitle,
      message: l.locBlockedWebMsg,
      confirmLabel: l.understood,
    );
    return false;
  }

  if (access == LocationAccess.serviceDisabled) {
    final open = await confirmSheet(
      context,
      title: l.locEnableTitle,
      message: l.locServiceDisabledMsg,
      confirmLabel: l.openSettings,
    );
    if (open) await Geolocator.openLocationSettings();
    return false;
  }

  if (access == LocationAccess.deniedForever) {
    final open = await confirmSheet(
      context,
      title: l.locDeniedTitle,
      message: l.locDeniedMsg,
      confirmLabel: l.openSettings,
    );
    if (open) await Geolocator.openAppSettings();
    return false;
  }

  final accepted = await showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder: (context) {
      final text = Theme.of(context).textTheme;
      final scheme = Theme.of(context).colorScheme;
      Widget point(IconData icon, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: scheme.primary, size: 22),
            const SizedBox(width: 12),
            Expanded(child: Text(label, style: text.bodyLarge)),
          ],
        ),
      );
      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: IconSquircle(
                  icon: Icons.share_location_outlined,
                  size: 40,
                ),
              ),
              const SizedBox(height: Space.lg),
              Text(l.locShareTitle, style: text.headlineSmall),
              const SizedBox(height: 16),
              point(
                Icons.schedule_rounded,
                trackDuringPause ? l.locShareWithPause(structure) : l.locShareNoPause(structure),
              ),
              point(
                Icons.stop_circle_outlined,
                l.locTrackingStops,
              ),
              if (AppPlatform.isWeb)
                point(
                  Icons.tab_rounded,
                  l.locWebNote,
                )
              else
                point(
                  Icons.notifications_active_outlined,
                  l.locNotifNote,
                ),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l.locAllowContinue),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l.later),
              ),
            ],
          ),
        ),
      );
    },
  );
  if (accepted != true) return false;
  access = await tracker.access(request: true);
  return access == LocationAccess.granted ||
      access == LocationAccess.needsAlways;
}
