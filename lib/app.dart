import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'core/providers.dart';
import 'core/theme.dart';
import 'l10n/app_localizations.dart';
import 'core/app_version.dart';
import 'features/shell/offline_banner.dart';
import 'features/shell/update_screen.dart';
import 'features/safety/sos.dart';
import 'features/safety/lock_screen.dart';
import 'core/app_lock.dart';
import 'features/day/week_screen.dart';
import 'features/auth/login_screen.dart';
import 'features/day/day_screen.dart';
import 'features/day/zone_map.dart';
import 'features/team/alerts_screen.dart';
import 'features/team/report_screen.dart';
import 'features/missions/mission_editor_screen.dart';
import 'features/onboarding/onboarding_data.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/shell/live_updates.dart';
import 'features/missions/mission_form_screen.dart';
import 'features/orders/order_editor_screen.dart';
import 'features/orders/order_screen.dart';
import 'features/outlets/outlet_activity.dart' show OutletReadingsScreen;
import 'features/outlets/outlet_visits.dart';
import 'features/outlets/suggestions.dart';
import 'features/missions/mission_outlets_screen.dart';
import 'features/outlets/outlet_editor_screen.dart';
import 'features/outlets/outlet_screen.dart';
import 'features/outlets/outlets_screen.dart';
import 'features/outlets/product_insights_screen.dart';
import 'features/outlets/route_screen.dart';
import 'features/missions/mission_screen.dart';
import 'features/missions/missions_screen.dart';
import 'features/pay/pay_screens.dart';
import 'features/profile/account_screens.dart';
import 'features/profile/notifications_screen.dart';
import 'features/profile/profile_screen.dart';
import 'features/shell/app_shell.dart';
import 'features/shell/pending_screen.dart';
import 'features/shell/suspended_screen.dart';
import 'features/team/requests_screen.dart';
import 'features/team/team_map_screen.dart';
import 'features/team/team_screen.dart';
import 'features/van_sales/van_history.dart' show VanHistoryTab;
import 'features/van_sales/van_history_screen.dart';
import 'features/van_sales/van_sell_screen.dart';
import 'features/van_sales/sale_editor_screen.dart';
import 'features/van_sales/van_screen.dart';
import 'features/van_sales/transfer_screens.dart';
import 'features/van_sales/transfers.dart';
import 'widgets/tablet_frame.dart';

/// Rafraîchit le routeur quand la session change.
class _AuthListenable extends ChangeNotifier {
  void notify() => notifyListeners();
}

final _missionRoutes = GoRoute(
  path: '/missions',
  builder: (_, _) => const MissionsScreen(),
  routes: [
    // Chef d'équipe : nouvelle mission (avant « :id » pour ne pas être prise pour un identifiant).
    GoRoute(path: 'create', builder: (_, _) => const MissionEditorScreen()),
    GoRoute(
      path: ':id',
      builder: (_, s) => MissionScreen(id: s.pathParameters['id']!),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (_, s) =>
              MissionEditorScreen(missionId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: 'new',
          builder: (_, s) => MissionFormScreen(
            id: s.pathParameters['id']!,
            retry: s.uri.queryParameters['retry'],
            outlet: s.uri.queryParameters['outlet'],
          ),
        ),
        // Mission de visites : la tournée parmi ce qui reste à visiter.
        GoRoute(
          path: 'route',
          builder: (_, s) => RouteScreen(missionId: s.pathParameters['id']),
        ),
        // Mission de visites : ses points de vente.
        GoRoute(
          path: 'outlets',
          builder: (_, s) =>
              MissionOutletsScreen(missionId: s.pathParameters['id']!),
        ),
      ],
    ),
  ],
);

/// Points de vente : liste et carte, ajout sur place, fiche, modification.
final _outletRoutes = GoRoute(
  path: '/outlets',
  builder: (_, s) =>
      OutletsScreen(overdue: s.uri.queryParameters['overdue'] == '1'),
  routes: [
    // Avant « :id » pour ne pas être pris pour un identifiant.
    GoRoute(path: 'new', builder: (_, _) => const OutletEditorScreen()),
    GoRoute(path: 'insights', builder: (_, _) => const ProductInsightsScreen()),
    GoRoute(path: 'route', builder: (_, _) => const RouteScreen()),
    // Produits concurrents signalés depuis le terrain.
    GoRoute(path: 'suggestions', builder: (_, _) => const SuggestionsScreen()),
    GoRoute(
      path: 'suggest',
      builder: (_, s) =>
          SuggestionEditorScreen(outletId: s.uri.queryParameters['outlet']),
    ),
    GoRoute(
      path: ':id',
      builder: (_, s) => OutletScreen(
        id: s.pathParameters['id']!,
        justAdded: s.uri.queryParameters['added'] == '1',
      ),
      routes: [
        GoRoute(
          path: 'edit',
          builder: (_, s) => OutletEditLoader(id: s.pathParameters['id']!),
        ),
        // Pages « Voir tout » de la fiche.
        GoRoute(
          path: 'products',
          builder: (_, s) =>
              OutletReadingsScreen(outletId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: 'orders',
          builder: (_, s) =>
              OutletOrdersScreen(outletId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: 'history',
          builder: (_, s) =>
              OutletHistoryScreen(outletId: s.pathParameters['id']!),
        ),
        // Historique des visites du point de vente.
        GoRoute(
          path: 'visits',
          builder: (_, s) =>
              OutletVisitsScreen(outletId: s.pathParameters['id']!),
        ),
        // Prise de commande chez le point de vente.
        GoRoute(
          path: 'order',
          builder: (_, s) =>
              OrderEditorScreen(outletId: s.pathParameters['id']!),
        ),
        // Vente directe depuis le camion.
        GoRoute(
          path: 'sell',
          builder: (_, s) =>
              SaleEditorScreen(outletId: s.pathParameters['id']!),
        ),
        // Visite libre (sans mission) avec un formulaire de visite.
        GoRoute(
          path: 'visit',
          builder: (_, s) => MissionFormScreen.visit(
            outlet: s.pathParameters['id']!,
            form: s.uri.queryParameters['form'] ?? '',
            retry: s.uri.queryParameters['retry'],
          ),
        ),
      ],
    ),
  ],
);

/// Camion de l'agent : stock, chargements à confirmer, casse, retour au dépôt.
final _vanRoute = GoRoute(
  path: '/van',
  builder: (_, _) => const VanScreen(),
  routes: [
    GoRoute(
      path: 'load/:id',
      builder: (_, s) => LoadConfirmScreen(movementId: s.pathParameters['id']!),
    ),
    GoRoute(
      path: 'loss',
      builder: (_, _) => const VanDeclarationScreen(kind: VanDeclaration.loss),
    ),
    GoRoute(
      path: 'unload',
      builder: (_, _) =>
          const VanDeclarationScreen(kind: VanDeclaration.unload),
    ),
    // Vendre à un client : choix du client (les plus proches), puis la vente.
    GoRoute(path: 'sell', builder: (_, _) => const VanSellScreen()),
    // Historique : ventes, approvisionnements, dépannages, casse, retours (?tab=…).
    GoRoute(
      path: 'history',
      builder: (_, s) => VanHistoryScreen(
        initialTab: VanHistoryTab.from(s.uri.queryParameters['tab']),
      ),
    ),
    GoRoute(
      path: 'sell/:id',
      builder: (_, s) => SaleEditorScreen(outletId: s.pathParameters['id']!),
    ),
    // Dépannage entre camions.
    GoRoute(
      path: 'transfer/new',
      builder: (_, _) => const TransferRequestScreen(),
    ),
    GoRoute(
      path: 'transfer/:id/take',
      builder: (_, s) => TransferTakeScreen(transfer: s.extra! as Transfer),
    ),
    GoRoute(
      path: 'transfer/:id/handover',
      builder: (_, s) {
        final x = s.extra! as ({Transfer transfer, TransferLeg leg});
        return TransferHandoverScreen(transfer: x.transfer, leg: x.leg);
      },
    ),
    // Vente d'urgence hors zone.
    GoRoute(
      path: 'out-of-zone',
      builder: (_, _) => const OutOfZoneSearchScreen(),
    ),
    GoRoute(
      path: 'out-of-zone/:id',
      builder: (_, s) =>
          SaleEditorScreen(outletId: s.pathParameters['id']!, outOfZone: true),
    ),
  ],
);

/// Profil et ses écrans de modification (agents et chefs d'équipe).
final _profileRoute = GoRoute(
  path: '/profile',
  builder: (_, _) => const ProfileScreen(),
  routes: [
    GoRoute(path: 'edit', builder: (_, _) => const EditProfileScreen()),
    GoRoute(path: 'password', builder: (_, _) => const ChangePasswordScreen()),
    GoRoute(path: 'earnings', builder: (_, _) => const EarningsScreen()),
    GoRoute(path: 'account', builder: (_, _) => const AccountScreen()),
    GoRoute(path: 'help', builder: (_, _) => const HelpScreen()),
    GoRoute(path: 'team', builder: (_, _) => const MyTeamScreen()),
    GoRoute(
      path: 'team-earnings',
      builder: (_, _) => const TeamEarningsScreen(),
    ),
  ],
);

/// Écrans de l'agent : sa journée, ses missions et ses points de vente (si la formule les
/// inclut), son profil.
StatefulShellRoute _agentShell({
  required bool missions,
  required bool outlets,
  required bool van,
}) => StatefulShellRoute.indexedStack(
  builder: (_, _, shell) => AppShell(
    shell: shell,
    tabs: [
      for (final tab in agentTabs)
        if ((missions || tab.label != 'Missions') &&
            (outlets || tab.label != outletsTab.label) &&
            (van || tab.label != vanTab.label))
          tab,
    ],
  ),
  branches: [
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/day',
          builder: (_, _) => const DayScreen(),
          routes: [
            GoRoute(path: 'zone', builder: (_, _) => const MyZoneScreen()),
            GoRoute(path: 'week', builder: (_, _) => const WeekScreen()),
          ],
        ),
      ],
    ),
    if (missions) StatefulShellBranch(routes: [_missionRoutes]),
    if (outlets) StatefulShellBranch(routes: [_outletRoutes]),
    if (van) StatefulShellBranch(routes: [_vanRoute]),
    StatefulShellBranch(routes: [_profileRoute]),
  ],
);

/// Écrans du chef d'équipe : son équipe en direct, la carte, les demandes à valider,
/// les missions du groupe (si la formule les inclut). Avec les points de vente, leur onglet
/// remplace « Demandes » (5 onglets au plus) : les demandes s'ouvrent depuis « Équipe ».
StatefulShellRoute _leaderShell({
  required bool missions,
  required bool outlets,
}) => StatefulShellRoute.indexedStack(
  builder: (_, _, shell) => AppShell(
    shell: shell,
    tabs: [
      for (final tab in leaderTabs)
        if ((missions || tab.label != 'Missions') &&
            (outlets ? tab.label != 'Demandes' : tab.label != outletsTab.label))
          tab,
    ],
    leader: true,
  ),
  branches: [
    StatefulShellBranch(
      routes: [GoRoute(path: '/team', builder: (_, _) => const TeamScreen())],
    ),
    StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/map',
          builder: (_, s) =>
              TeamMapScreen(agentId: s.uri.queryParameters['agent']),
        ),
      ],
    ),
    if (!outlets)
      StatefulShellBranch(
        routes: [
          GoRoute(path: '/requests', builder: (_, _) => const RequestsScreen()),
        ],
      ),
    if (outlets) StatefulShellBranch(routes: [_outletRoutes]),
    if (missions) StatefulShellBranch(routes: [_missionRoutes]),
    StatefulShellBranch(routes: [_profileRoute]),
  ],
);

/// Le routeur est reconstruit quand le rôle change (connexion, déconnexion).
final routerProvider = Provider<GoRouter>((ref) {
  final listenable = _AuthListenable();
  // Seuls la connexion et la déconnexion déplacent l'utilisateur : une mise à jour du
  // profil ou de l'apparence ne doit pas recalculer la navigation en cours.
  ref.listen(
    authProvider.select((a) => a.runtimeType),
    (_, _) => listenable.notify(),
  );
  // Mise à jour obligatoire : l'app est bloquée sur son écran.
  ref.listen(
    updateProvider.select((u) => u?.required ?? false),
    (_, _) => listenable.notify(),
  );
  // Onboarding : vérifié au démarrage, puis terminé par l'utilisateur.
  ref.listen(
    onboardingProvider.select((o) => o.runtimeType),
    (_, _) => listenable.notify(),
  );
  final role = ref.watch(
    authProvider.select((a) => a is SignedIn ? a.me.role : null),
  );
  // La formule de la structure décide des onglets ; un abonnement suspendu bloque l'app.
  final missions = ref.watch(
    authProvider.select((a) => a is SignedIn && a.me.hasMissions),
  );
  final outlets = ref.watch(
    authProvider.select((a) => a is SignedIn && a.me.hasOutlets),
  );
  final van = ref.watch(
    authProvider.select((a) => a is SignedIn && a.me.hasVanSales),
  );
  final pendingApproval = ref.watch(
    authProvider.select((a) => a is SignedIn && a.me.pendingApproval),
  );
  final suspended = ref.watch(
    authProvider.select((a) => a is SignedIn && a.me.suspended),
  );
  final leader = role == 'team_lead';
  final home = leader ? '/team' : '/day';
  final router = GoRouter(
    initialLocation: home,
    refreshListenable: listenable,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final onboarding = ref.read(onboardingProvider);
      final atLogin = state.matchedLocation == '/login';
      final at = state.matchedLocation;
      if (ref.read(updateProvider)?.required ?? false) {
        return at == '/update' ? null : '/update';
      }
      // Démarrage : session et onboarding vérifiés derrière l'écran de démarrage.
      if (auth is AuthLoading || onboarding is OnboardingChecking) {
        return at == '/splash' ? null : '/splash';
      }
      if (onboarding is OnboardingPending) {
        return at == '/onboarding' ? null : '/onboarding';
      }
      return switch (auth) {
        AuthLoading() => state.matchedLocation == '/splash' ? null : '/splash',
        SignedOut() => atLogin || at == '/welcome' ? null : '/login',
        SignedIn() when pendingApproval =>
          state.matchedLocation == '/pending' ? null : '/pending',
        SignedIn() when suspended =>
          state.matchedLocation == '/suspended' ? null : '/suspended',
        SignedIn() =>
          atLogin ||
                  at == '/splash' ||
                  at == '/onboarding' ||
                  at == '/pending' ||
                  at == '/suspended' ||
                  at == '/update'
              ? home
              : null,
      };
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/update', builder: (_, _) => const UpdateScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (_, _) => Consumer(
          builder: (_, ref, _) {
            final state = ref.watch(onboardingProvider);
            return OnboardingScreen(
              content: state is OnboardingPending
                  ? state.content
                  : OnboardingContent.defaults,
              onDone: () => ref.read(onboardingProvider.notifier).complete(),
            );
          },
        ),
      ),
      // Revoir la présentation depuis le profil (ou l'écran de connexion).
      GoRoute(
        path: '/welcome',
        builder: (_, _) => const OnboardingReplayScreen(),
      ),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(path: '/pending', builder: (_, _) => const PendingScreen()),
      GoRoute(path: '/suspended', builder: (_, _) => const SuspendedScreen()),
      if (role != null)
        leader
            ? _leaderShell(missions: missions, outlets: outlets)
            : _agentShell(missions: missions, outlets: outlets, van: van),
      // Chef avec les points de vente : les demandes s'ouvrent hors des onglets.
      if (leader && outlets)
        GoRoute(path: '/requests', builder: (_, _) => const RequestsScreen()),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(path: '/alerts', builder: (_, _) => const AlertsScreen()),
      GoRoute(path: '/report', builder: (_, _) => const DailyReportScreen()),
      GoRoute(path: '/sos', builder: (_, _) => const SosScreen()),
      // Statistiques : formulaires, ventes, produits (agent : les siennes ; chef : son équipe).
      GoRoute(path: '/stats', builder: (_, _) => const ProductInsightsScreen()),
      GoRoute(
        path: '/visits/:id',
        builder: (_, s) => VisitDetailScreen(id: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/orders/:id',
        builder: (_, s) => OrderScreen(id: s.pathParameters['id']!),
      ),
      // Nouvelle commande reprise d'une précédente.
      GoRoute(
        path: '/orders/:id/again',
        builder: (_, s) => ReorderScreen(id: s.pathParameters['id']!),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

class SuiviAgentApp extends ConsumerStatefulWidget {
  const SuiviAgentApp({super.key});

  @override
  ConsumerState<SuiviAgentApp> createState() => _SuiviAgentAppState();
}

class _SuiviAgentAppState extends ConsumerState<SuiviAgentApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Retour dans l'app : formule et apparence relues (changées entre-temps par la structure
  /// ou l'éditeur).
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final lock = ref.read(appLockProvider.notifier);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      lock.onBackground();
    }
    if (state == AppLifecycleState.resumed) {
      lock.onResume();
      ref.read(authProvider.notifier).refresh();
      // Écrans relus au retour : les annonces ont pu être manquées en arrière-plan.
      if (ref.exists(liveUpdatesProvider)) {
        ref.read(liveUpdatesProvider).resume();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Apparence de la structure une fois l'agent connecté, apparence neutre sinon.
    final branding = ref.watch(brandingProvider);
    return MaterialApp.router(
      title: 'PerformX',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(branding, Brightness.light),
      darkTheme: buildTheme(branding, Brightness.dark),
      themeMode: ref.watch(themeModeProvider),
      locale: ref.watch(localeProvider),
      supportedLocales: L.supportedLocales,
      localizationsDelegates: const [
        L.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: ref.watch(routerProvider),
      // Barre d'état lisible sur les écrans sans barre d'app (connexion, onboarding) ;
      // les écrans colorés (démarrage, cartes) posent la leur.
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        value: Theme.of(context).brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        // Face ID / empreinte : l'app reste masquée tant qu'elle est verrouillée.
        // Tablette : colonne centrée plutôt qu'un écran de téléphone étiré.
        child: TabletFrame(
          child: LockGate(child: OfflineFrame(child: child!)),
        ),
      ),
    );
  }
}
