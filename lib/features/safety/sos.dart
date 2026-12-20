import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../profile/my_team.dart';

/// Alerte sécurité de l'agent : en cours, en cours d'envoi, ou en attente du réseau.
class SosState {
  const SosState({
    this.alert,
    this.sending = false,
    this.queued = false,
    this.message,
  });

  final AgentAlert? alert;
  final bool sending;

  /// Sans réseau : l'alerte partira dès son retour (nouvel essai toutes les 15 s).
  final bool queued;
  final String? message;

  bool get active => alert != null || sending || queued;
}

class SosController extends Notifier<SosState> {
  Timer? _retry;

  @override
  SosState build() {
    // Un autre compte sur le téléphone : on repart de zéro.
    ref.watch(authProvider.select((a) => a is SignedIn ? a.me.id : null));
    ref.onDispose(() => _retry?.cancel());
    // Après l'initialisation de l'état.
    Future.microtask(refresh);
    return const SosState();
  }

  /// Relit l'alerte en cours (prise en charge, clôture).
  Future<void> refresh() async {
    if (state.sending || state.queued) return;
    try {
      final alert = await ref.read(repositoryProvider).currentSos();
      state = SosState(alert: alert);
    } catch (_) {
      // Sans réseau : l'état connu reste affiché.
    }
  }

  /// Déclenche l'alerte (ou envoie la position actuelle si elle est déjà en cours).
  Future<void> raise({String? message}) async {
    final text = message ?? state.message;
    state = SosState(alert: state.alert, sending: true, message: text);
    final position = await ref.read(trackerProvider).lastKnown();
    try {
      final alert = await ref
          .read(repositoryProvider)
          .raiseSos(
            lat: position?.latitude,
            lng: position?.longitude,
            accuracy: position?.accuracy,
            message: text,
          );
      _retry?.cancel();
      _retry = null;
      state = SosState(alert: alert, message: text);
    } catch (error) {
      final e = ApiException.from(error);
      if (!e.isNetwork && e.status != null && e.status! < 500) {
        state = SosState(alert: state.alert, message: text);
        rethrow;
      }
      state = SosState(alert: state.alert, queued: true, message: text);
      _retry ??= Timer.periodic(
        const Duration(seconds: 15),
        (_) => unawaited(raise()),
      );
    }
  }

  /// Fausse alerte.
  Future<void> cancel() async {
    _retry?.cancel();
    _retry = null;
    if (state.alert != null) await ref.read(repositoryProvider).cancelSos();
    state = const SosState();
  }

  /// Déconnexion.
  void clear() {
    _retry?.cancel();
    _retry = null;
    state = const SosState();
  }
}

final sosProvider = NotifierProvider<SosController, SosState>(
  SosController.new,
);

/// Bouton d'alerte sécurité de « Ma journée » : maintenu 2 secondes pour éviter un
/// déclenchement par erreur. Alerte en cours : accès direct à son écran.
class SosButton extends ConsumerStatefulWidget {
  const SosButton({super.key, this.top = Space.lg});

  /// Espace au-dessus du bouton.
  final double top;

  @override
  ConsumerState<SosButton> createState() => _SosButtonState();
}

class _SosButtonState extends ConsumerState<SosButton>
    with SingleTickerProviderStateMixin {
  late final _hold = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..addStatusListener(_onHold);

  @override
  void dispose() {
    _hold.dispose();
    super.dispose();
  }

  void _onHold(AnimationStatus status) {
    if (status != AnimationStatus.completed) return;
    HapticFeedback.heavyImpact();
    _hold.reset();
    unawaited(_trigger());
  }

  Future<void> _trigger() async {
    unawaited(context.push('/sos'));
    try {
      await ref.read(sosProvider.notifier).raise();
    } catch (error) {
      final e = ApiException.from(error);
      if (mounted) showMessage(context, e.message, error: true);
    }
  }

  /// Lecteur d'écran : confirmation à la place du maintien.
  Future<void> _confirm() async {
    final l = L.of(context);
    final ok = await confirmSheet(
      context,
      title: l.triggerSafetyAlertQ,
      message: l.chiefNotifiedImmediately,
      confirmLabel: l.alertVerb,
      destructive: true,
    );
    if (ok) await _trigger();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final sos = ref.watch(sosProvider);
    final danger = toneColor(context, Tone.danger);
    final text = Theme.of(context).textTheme;

    if (sos.active) {
      return Padding(
        padding: EdgeInsets.only(top: widget.top),
        child: SurfaceCard(
          color: danger,
          onTap: () => context.push('/sos'),
          semanticLabel: l.safetyAlertInProgressOpen,
          child: Row(
            children: [
              const Icon(Icons.sos_rounded, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  sos.queued ? l.alertWaitingNetwork : l.safetyAlertInProgress,
                  style: text.titleSmall?.copyWith(color: Colors.white),
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.white),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.only(top: widget.top),
      child: Semantics(
        button: true,
        label: l.securityAlert,
        hint: l.notifiesChiefOrg,
        onTap: _confirm,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) {
            HapticFeedback.selectionClick();
            _hold.forward();
          },
          onTapUp: (_) => _hold.reverse(),
          onTapCancel: () => _hold.reverse(),
          child: AnimatedBuilder(
            animation: _hold,
            builder: (context, _) => Container(
              padding: const EdgeInsets.all(Space.lg),
              decoration: BoxDecoration(
                color: Color.lerp(
                  danger.withValues(alpha: 0.08),
                  danger.withValues(alpha: 0.22),
                  _hold.value,
                ),
                borderRadius: BorderRadius.circular(Radii.card),
                border: Border.all(color: danger.withValues(alpha: 0.35)),
              ),
              child: Row(
                children: [
                  SizedBox.square(
                    dimension: 44,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircularProgressIndicator(
                          value: _hold.value,
                          strokeWidth: 3,
                          color: danger,
                          backgroundColor: danger.withValues(alpha: 0.15),
                        ),
                        Icon(Icons.sos_rounded, color: danger, size: 22),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.securityAlert,
                          style: text.titleSmall?.copyWith(color: danger),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _hold.value > 0 ? l.holdMore : l.inDangerHold,
                          style: text.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Écran de l'alerte en cours : qui est prévenu, qui s'en occupe, appels directs,
/// position à jour, annulation d'une fausse alerte.
class SosScreen extends ConsumerWidget {
  const SosScreen({super.key});

  Future<void> _call(String phone) => launchUrl(
    Uri(scheme: 'tel', path: phone.replaceAll(RegExp(r'[^0-9+]'), '')),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final sos = ref.watch(sosProvider);
    final alert = sos.alert;
    final danger = toneColor(context, Tone.danger);
    final text = Theme.of(context).textTheme;
    final leads = ref.watch(myTeamProvider).value?.leads ?? const [];
    final lead = leads.where((x) => x.phone != null).firstOrNull;
    final support = ref.watch(brandingProvider).supportPhone;

    final title = sos.sending && alert == null
        ? l.sendingAlert
        : sos.queued
        ? l.noNetwork
        : alert != null
        ? l.alertSent
        : l.noAlertInProgress;
    final subtitle = sos.queued
        ? l.alertWillSendOnNetwork
        : alert != null
        ? l.chiefNotified
        : sos.sending
        ? l.positionAttached
        : l.alertClosedOrCancelled;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: danger,
        foregroundColor: Colors.white,
        title: Text(l.securityAlert),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(sosProvider.notifier).refresh(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.page,
            Space.xl,
            Space.page,
            Space.xxxl,
          ),
          children: [
            Center(
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: danger.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: sos.sending && alert == null
                    ? Padding(
                        padding: const EdgeInsets.all(28),
                        child: CircularProgressIndicator(color: danger),
                      )
                    : Icon(
                        sos.queued
                            ? Icons.wifi_off_rounded
                            : alert != null
                            ? Icons.sos_rounded
                            : Icons.verified_user_outlined,
                        size: 48,
                        color: alert != null || sos.queued
                            ? danger
                            : toneColor(context, Tone.success),
                      ),
              ),
            ),
            const SizedBox(height: Space.lg),
            Text(title, textAlign: TextAlign.center, style: text.headlineSmall),
            const SizedBox(height: Space.xs),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: text.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            if (alert?.acknowledgedBy case final by?) ...[
              const SizedBox(height: Space.lg),
              InfoBanner(
                icon: Icons.pan_tool_alt_outlined,
                tone: Tone.success,
                message:
                    l.handlingByName(by) +
                    (alert!.note == null ? '' : l.noteQuoteSuffix(alert.note!)),
              ),
            ],
            if (alert != null) ...[
              const SizedBox(height: Space.lg),
              GroupedList(
                children: [
                  ListRow(
                    leading: Icon(Icons.schedule_rounded, color: danger),
                    title: l.sentAt(formatTime(alert.startedAt)),
                  ),
                  ListRow(
                    leading: Icon(
                      alert.position != null
                          ? Icons.location_on_rounded
                          : Icons.location_off_outlined,
                      color: danger,
                    ),
                    title: alert.position != null
                        ? l.positionSent
                        : l.positionUnavailableCap,
                    subtitle: alert.data['accuracy'] is num
                        ? l.accuracyMeters((alert.data['accuracy'] as num).round())
                        : null,
                  ),
                ],
              ),
            ],
            const SizedBox(height: Space.xl),
            if (lead != null) ...[
              PillButton(
                label: l.callLeadName(lead.firstName),
                icon: Icons.call_rounded,
                style: PillStyle.danger,
                onPressed: () => _call(lead.phone!),
              ),
              const SizedBox(height: Space.sm),
            ],
            if (support != null) ...[
              PillButton(
                label: l.callOrg,
                icon: Icons.support_agent_rounded,
                style: PillStyle.tonal,
                onPressed: () => _call(support),
              ),
              const SizedBox(height: Space.sm),
            ],
            if (alert != null || sos.queued) ...[
              PillButton(
                label: l.sendMyPosition,
                icon: Icons.my_location_rounded,
                style: PillStyle.outline,
                loading: sos.sending,
                onPressed: sos.sending
                    ? null
                    : () async {
                        try {
                          await ref.read(sosProvider.notifier).raise();
                          if (context.mounted) {
                            showMessage(context, l.positionSentMsg);
                          }
                        } catch (error) {
                          final e = ApiException.from(error);
                          if (context.mounted) {
                            showMessage(context, e.message, error: true);
                          }
                        }
                      },
              ),
              const SizedBox(height: Space.xl),
              TextButton(
                onPressed: () async {
                  final ok = await confirmSheet(
                    context,
                    title: l.cancelAlertQ,
                    message: l.falseAlarmInfo,
                    confirmLabel: l.cancelAlert,
                    destructive: true,
                  );
                  if (!ok) return;
                  try {
                    await ref.read(sosProvider.notifier).cancel();
                    if (context.mounted) {
                      showMessage(context, l.alertCancelled);
                      context.pop();
                    }
                  } catch (error) {
                    final e = ApiException.from(error);
                    if (context.mounted) {
                      showMessage(context, e.message, error: true);
                    }
                  }
                },
                child: Text(l.falseAlarmCancel),
              ),
            ] else if (!sos.sending)
              PillButton(
                label: l.backWord,
                style: PillStyle.tonal,
                onPressed: () => context.pop(),
              ),
          ],
        ),
      ),
    );
  }
}
