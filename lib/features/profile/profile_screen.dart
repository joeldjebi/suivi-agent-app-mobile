import '../safety/lock_screen.dart';
import '../shell/update_screen.dart';
import '../../l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/models.dart';
import '../../core/phone_format.dart';
import '../../core/providers.dart';
import '../../design/components.dart';
import '../../design/tokens.dart';
import '../../widgets/common.dart';
import '../safety/sos.dart';
import '../../widgets/user_avatar.dart';
import '../pay/pay_screens.dart';
import 'my_team.dart';
import '../../widgets/install_app.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final pending = ref.read(pendingCountProvider).value ?? 0;
    final confirmed = await confirmSheet(
      context,
      title: l.logoutConfirmTitle,
      message: pending > 0 ? l.logoutPendingWarning(pending) : l.logoutNormal,
      confirmLabel: l.logout,
      destructive: pending > 0,
    );
    if (confirmed) await ref.read(authProvider.notifier).logout();
  }

  /// Photo de profil : appareil photo, galerie ou suppression.
  Future<void> _editPhoto(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final me = ref.read(meProvider);
    final choice = await pickOption<String>(
      context,
      title: l.photoTitle,
      selected: '',
      options: {
        'camera': l.photoTake,
        'gallery': l.photoGallery,
        if (me.avatarVersion != null) 'remove': l.photoRemove,
      },
    );
    if (choice == null || !context.mounted) return;
    final auth = ref.read(authProvider.notifier);
    try {
      if (choice.value == 'remove') {
        await auth.removeAvatar();
        if (context.mounted) showMessage(context, l.photoRemoved);
        return;
      }
      // Image réduite sur le téléphone : envoi rapide, même en 3G.
      final picked = await ImagePicker().pickImage(
        source: choice.value == 'camera'
            ? ImageSource.camera
            : ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
        preferredCameraDevice: CameraDevice.front,
      );
      if (picked == null) return;
      await auth.setAvatar(await picked.readAsBytes());
      if (context.mounted) showMessage(context, l.photoUpdated);
    } on PlatformException {
      if (context.mounted) {
        showMessage(
          context,
          l.photoDenied,
          error: true,
        );
      }
    } catch (error) {
      final e = ApiException.from(error);
      if (context.mounted) showMessage(context, e.message, error: true);
    }
  }

  Future<void> _editTheme(BuildContext context, WidgetRef ref) async {
    final picked = await pickOption<ThemeMode>(
      context,
      title: L.of(context).appearance,
      selected: ref.read(themeModeProvider),
      options: {for (final m in ThemeMode.values) m: _themeLabel(L.of(context), m)},
    );
    if (picked != null) {
      await ref.read(themeModeProvider.notifier).set(picked.value);
    }
  }

  Future<void> _editLanguage(BuildContext context, WidgetRef ref) async {
    final l = L.of(context);
    final picked = await pickOption<String>(
      context,
      title: l.language,
      selected: ref.read(localeProvider).languageCode,
      options: {'fr': l.languageFrench, 'en': l.languageEnglish},
    );
    if (picked != null) {
      await ref.read(localeProvider.notifier).set(picked.value);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider);
    final branding = ref.watch(brandingProvider);
    final l = L.of(context);
    final theme = ref.watch(themeModeProvider);
    final locale = ref.watch(localeProvider);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    Widget icon(IconData icon, Color color) =>
        IconSquircle(icon: icon, color: color, size: 28, solid: true);

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          Space.page,
          MediaQuery.paddingOf(context).top + Space.xxl,
          Space.page,
          Space.xxxl,
        ),
        children: [
          const UpdateAvailableBanner(),
          // Version web : installation sur l'écran d'accueil.
          const InstallAppCard(),
          // Fiche d'identité, centrée ; toucher la photo pour la changer.
          Center(
            child: Semantics(
              button: true,
              label: l.changePhoto,
              child: GestureDetector(
                onTap: () => _editPhoto(context, ref),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    UserAvatar(
                      userId: me.id,
                      version: me.avatarVersion,
                      initials: me.initials,
                      size: 84,
                    ),
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(color: scheme.surface, width: 3),
                        ),
                        child: Icon(
                          Icons.photo_camera_rounded,
                          size: 14,
                          color: scheme.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: Space.md),
          Text(
            me.fullName,
            textAlign: TextAlign.center,
            style: text.headlineSmall,
          ),
          const SizedBox(height: 2),
          Text(
            me.isTeamLead ? l.roleTeamLead : l.roleAgent,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          // L'essentiel seulement : le détail est dans des sous-écrans (Mon compte, Aide).
          if (me.isAgent || me.hasPayroll)
            GroupedList(
              header: l.myActivity,
              children: [
                if (me.isAgent)
                  ListRow(
                    leading: icon(
                      Icons.bar_chart_rounded,
                      const Color(0xFF8B5CF6),
                    ),
                    title: l.myWeek,
                    subtitle: l.myWeekSub,
                    onTap: () => context.push('/day/week'),
                  ),
                if (me.isAgent && (me.hasMissions || me.hasOutlets))
                  ListRow(
                    leading: icon(
                      Icons.insights_rounded,
                      const Color(0xFF0EA5E9),
                    ),
                    title: l.myStats,
                    subtitle: l.myStatsSub,
                    onTap: () => context.push('/stats'),
                  ),
                if (me.isAgent) const _MyTeamRow(),
                if (me.hasPayroll)
                  ListRow(
                    leading: icon(
                      Icons.account_balance_wallet_rounded,
                      const Color(0xFF34A853),
                    ),
                    title: l.myEarnings,
                    value: switch (ref.watch(myPayProvider).value) {
                      final MyPay pay => formatMoney(
                        pay.estimate?.gross ?? 0,
                        pay.current.currency,
                      ),
                      null => null,
                    },
                    onTap: () => context.push('/profile/earnings'),
                  ),
                if (me.hasPayroll && me.isTeamLead)
                  ListRow(
                    leading: icon(
                      Icons.groups_rounded,
                      const Color(0xFF3B82F6),
                    ),
                    title: l.teamEarnings,
                    onTap: () => context.push('/profile/team-earnings'),
                  ),
              ],
            ),
          if (me.isAgent) ...[
            SectionHeader(l.security),
            const SosButton(top: 0),
          ],
          GroupedList(
            header: l.settingsHeader,
            children: [
              ListRow(
                leading: icon(Icons.person_rounded, const Color(0xFF3B82F6)),
                title: l.myAccount,
                subtitle: l.myAccountSub,
                onTap: () => context.push('/profile/account'),
              ),
              ListRow(
                leading: icon(
                  Icons.notifications_rounded,
                  const Color(0xFFE5484D),
                ),
                title: l.notifications,
                onTap: () => context.push('/notifications'),
              ),
              ListRow(
                leading: icon(Icons.dark_mode_rounded, const Color(0xFF6366F1)),
                title: L.of(context).appearance,
                value: _themeLabel(l, theme),
                onTap: () => _editTheme(context, ref),
              ),
              ListRow(
                leading: icon(Icons.translate_rounded, const Color(0xFF14B8A6)),
                title: L.of(context).language,
                value: locale.languageCode == 'en'
                    ? L.of(context).languageEnglish
                    : L.of(context).languageFrench,
                onTap: () => _editLanguage(context, ref),
              ),
              ListRow(
                leading: icon(
                  Icons.help_outline_rounded,
                  const Color(0xFF0EA5E9),
                ),
                title: l.help,
                subtitle: l.helpSub(branding.displayName),
                onTap: () => context.push('/profile/help'),
              ),
            ],
          ),
          const SizedBox(height: Space.xxl),
          GroupedList(
            children: [
              ListRow(
                title: l.logout,
                titleColor: scheme.error,
                centered: true,
                onTap: () => _logout(context, ref),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _themeLabel(L l, ThemeMode mode) => switch (mode) {
  ThemeMode.system => l.themeAuto,
  ThemeMode.light => l.themeLight,
  ThemeMode.dark => l.themeDark,
};

Widget _icon(IconData icon, Color color) =>
    IconSquircle(icon: icon, color: color, size: 28, solid: true);

/// Mon équipe sur une ligne (chef et zone) ; le détail s'ouvre à part.
class _MyTeamRow extends ConsumerWidget {
  const _MyTeamRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final team = ref.watch(myTeamProvider).value;
    final summary = team == null
        ? null
        : [
            team.leads.isEmpty
                ? l.teamNoLead
                : l.teamLead(team.leads.first.fullName),
            if (team.zones.isNotEmpty) team.zones.map((z) => z.name).join(', '),
          ].join(' · ');
    return ListRow(
      leading: _icon(Icons.groups_rounded, const Color(0xFF14B8A6)),
      title: l.myTeam,
      subtitle: summary,
      onTap: () => context.push('/profile/team'),
    );
  }
}

/// Mon équipe : groupe, chef (appel, message) et zones.
class MyTeamScreen extends StatelessWidget {
  const MyTeamScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(L.of(context).myTeam)),
    body: ListView(
      padding: const EdgeInsets.fromLTRB(Space.page, 0, Space.page, Space.xxxl),
      children: const [MyTeamSection()],
    ),
  );
}

/// Mon compte : identité, connexion et verrouillage de l'app.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final me = ref.watch(meProvider);
    final branding = ref.watch(brandingProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.myAccount)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          Space.xxxl,
        ),
        children: [
          GroupedList(
            header: l.myInfo,
            footer: l.phoneFooter,
            children: [
              ListRow(
                leading: _icon(Icons.person_rounded, const Color(0xFF3B82F6)),
                title: l.personalInfo,
                subtitle: me.email,
                onTap: () => context.push('/profile/edit'),
              ),
              ListRow(
                leading: _icon(Icons.phone_rounded, const Color(0xFF34A853)),
                title: l.phoneLabel,
                value: me.phone == null ? null : displayPhone(me.phone!),
              ),
              ListRow(
                leading: _icon(Icons.key_rounded, const Color(0xFF6B7280)),
                title: l.passwordLabel,
                onTap: () => context.push('/profile/password'),
              ),
            ],
          ),
          const BiometricSection(),
          if (me.isAgent)
            GroupedList(
              header: l.privacy,
              footer: l.privacyFooter(branding.displayName, me.trackDuringPause ? l.pauseIncluded : l.pauseExcluded),
              children: [
                ListRow(
                  leading: _icon(
                    Icons.location_on_rounded,
                    const Color(0xFF3B82F6),
                  ),
                  title: l.locationSharing,
                  value: l.onDuty,
                ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Aide : découvrir l'app et contacter la structure.
class HelpScreen extends ConsumerWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final branding = ref.watch(brandingProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.help)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          Space.page,
          0,
          Space.page,
          Space.xxxl,
        ),
        children: [
          GroupedList(
            children: [
              ListRow(
                leading: _icon(
                  Icons.auto_awesome_rounded,
                  const Color(0xFF0EA5E9),
                ),
                title: l.discoverApp,
                subtitle: l.discoverAppSub,
                onTap: () => context.push('/welcome'),
              ),
            ],
          ),
          GroupedList(
            header: l.myOrg,
            children: [
              ListRow(
                leading: BrandLogo(branding: branding, size: 28),
                title: branding.displayName,
              ),
              if (branding.supportPhone != null)
                ListRow(
                  leading: _icon(Icons.call_rounded, const Color(0xFF34A853)),
                  title: l.callOrg,
                  value: branding.supportPhone,
                  onTap: () => launchUrl(
                    Uri(
                      scheme: 'tel',
                      path: branding.supportPhone!.replaceAll(
                        RegExp(r'[^0-9+]'),
                        '',
                      ),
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
