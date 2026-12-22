import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suivi_agent/core/api_client.dart';
import 'package:suivi_agent/core/providers.dart';
import 'package:suivi_agent/design/components.dart';
import 'package:suivi_agent/features/outlets/outlet_widgets.dart';
import 'package:suivi_agent/features/outlets/outlets_screen.dart';
import 'package:suivi_agent/features/outlets/outlet_models.dart';
import 'package:suivi_agent/features/outlets/route_screen.dart';
import 'package:suivi_agent/features/team/requests_screen.dart';
import 'package:suivi_agent/features/outlets/suggestions.dart'
    show KnownProduct, matchingProducts, plainText;
import 'package:suivi_agent/core/models.dart';
import 'package:suivi_agent/features/missions/product_readings_input.dart'
    show formatBreakdown, formatQuantity;
import 'package:suivi_agent/features/outlets/product_insights_screen.dart'
    show rankSales;
import 'package:suivi_agent/core/push.dart';
import 'package:latlong2/latlong.dart';

import 'fakes.dart';
import 'outlet_fakes.dart';

Finder _tab(String label) =>
    find.descendant(of: find.byType(AppNavBar), matching: find.text(label));

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  // Listes paresseuses : on fait défiler jusqu'à l'élément s'il n'est pas encore construit.
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
  }
  await Scrollable.ensureVisible(tester.element(finder), alignment: 0.5);
  await tester.pump();
  await tester.tap(finder);
  await _settle(tester);
}

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
}

Future<void> _close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('fr_FR');
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('onglet selon la formule ; le chef garde ses demandes', (
    tester,
  ) async {
    _phone(tester);
    await tester.pumpWidget(testApp(auth: () => SignedInAuth(fakeMe())));
    await _settle(tester);
    expect(_tab('Points de vente'), findsNothing);
    await _close(tester);

    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: OutletsRepo(),
      ),
    );
    await _settle(tester);
    expect(_tab('Points de vente'), findsOneWidget);
    expect(_tab('Missions'), findsOneWidget);
    await _close(tester);

    // Chef : 5 onglets au plus, « Points de vente » prend la place de « Demandes ».
    await tester.pumpWidget(
      testApp(
        auth: () =>
            SignedInAuth(fakeMe(role: 'team_lead', features: outletFeatures)),
        repo: OutletsRepo(),
      ),
    );
    await _settle(tester);
    expect(_tab('Points de vente'), findsOneWidget);
    expect(_tab('Demandes'), findsNothing);
    // Les demandes de zone restent à portée : un bloc toujours visible sur « Mon équipe ».
    expect(find.text('Demandes de zone'), findsOneWidget);
    await _tap(tester, find.text('Demandes de zone'));
    expect(find.byType(RequestsScreen), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await _settle(tester);
    expect(
      find.descendant(of: find.byType(AppNavBar), matching: find.byType(Icon)),
      findsNWidgets(5),
    );
    await _close(tester);
  });

  testWidgets('les plus proches d’abord, fiche et changement de statut', (
    tester,
  ) async {
    _phone(tester);
    final repo = OutletsRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));

    expect(find.text('Boutique Awa'), findsOneWidget);
    expect(find.textContaining('12 m'), findsOneWidget);
    expect(find.textContaining('340 m'), findsOneWidget);
    // Importé sans position : à la fin, « À localiser ».
    expect(find.textContaining('À localiser'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Boutique Awa')).dy,
      lessThan(tester.getTopLeft(find.text('Cave Koffi')).dy),
    );
    expect(find.byType(OutletAvatar), findsNWidgets(3));

    await _tap(tester, find.text('Boutique Awa'));
    expect(find.text('Statut'), findsOneWidget);
    expect(find.text('Itinéraire'), findsOneWidget);
    // Les informations de la fiche sont repliées : un toucher les ouvre.
    expect(find.text('Possède un frigo'), findsNothing);
    await _tap(tester, find.text('Informations'));
    expect(find.text('Possède un frigo'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Ajouté · Prospect'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Ajouté · Prospect'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Statut'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );

    await _tap(tester, find.text('Statut'));
    await _tap(tester, find.text('Client actif'));
    await tester.enterText(
      find.widgetWithText(TextField, 'Commentaire (facultatif)'),
      'Première commande',
    );
    await tester.pump();
    await _tap(tester, find.text('Enregistrer'));
    expect(repo.statusChanges, [('o1', 'active', 'Première commande')]);
    expect(find.text('Statut : Client actif.'), findsOneWidget);
    await _close(tester);
  });

  testWidgets(
    'importé sans coordonnées : quartier, position approximative, itinéraire',
    (tester) async {
      _phone(tester);
      final repo = OutletsRepo();
      repo.unlocatedList[0]
        ..['zone'] = null
        ..['city'] = 'DALOA'
        ..['district'] = 'LOBIA'
        ..['approx'] = {'lat': 6.885, 'lng': -6.44, 'source': 'district'};
      await tester.pumpWidget(
        testApp(
          auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
          repo: repo,
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Points de vente'));
      // Liste : « À localiser » suivi du quartier où le chercher.
      expect(find.textContaining('À localiser · LOBIA, DALOA'), findsOneWidget);
      await _tap(tester, find.text('Cave Koffi'));

      // En-tête : où le chercher ; la position du quartier n'est qu'une aide pour s'y rendre.
      expect(
        find.text('Maquis / Bar · À localiser · LOBIA, DALOA'),
        findsOneWidget,
      );
      expect(find.textContaining('le centre du quartier'), findsOneWidget);
      expect(find.text('Itinéraire vers le quartier'), findsOneWidget);
      expect(find.text('Localiser'), findsOneWidget);
      expect(find.text('Itinéraire'), findsNothing);
      await _tap(tester, find.text('Informations'));
      expect(find.text('Quartier, ville'), findsOneWidget);
      expect(find.text('LOBIA, DALOA'), findsOneWidget);
      await _close(tester);
    },
  );

  testWidgets(
    'carte : les points à localiser regroupés à leur position approximative',
    (tester) async {
      _phone(tester);
      final repo = OutletsRepo();
      const approx = {'lat': 6.885, 'lng': -6.44, 'source': 'district'};
      repo.unlocatedList[0]
        ..['zone'] = null
        ..['district'] = 'LOBIA'
        ..['approx'] = approx;
      repo.unlocatedList.add(
        outletJson('o4', 'Boutique Boh', lat: null, lng: null)
          ..['zone'] = null
          ..['district'] = 'LOBIA'
          ..['approx'] = approx,
      );
      await tester.pumpWidget(
        testApp(
          auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
          repo: repo,
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Points de vente'));
      await _tap(tester, find.text('Carte'));
      // Une seule pastille pour les deux, avec leur nombre.
      expect(
        find.bySemanticsLabel('2 points de vente à localiser'),
        findsOneWidget,
      );
      await _tap(tester, find.text('2'));
      expect(find.text('2 points de vente à localiser'), findsOneWidget);
      expect(find.text('Boutique Boh'), findsOneWidget);
      await _tap(tester, find.text('Boutique Boh'));
      expect(find.text('Itinéraire vers le quartier'), findsOneWidget);
      await _close(tester);
    },
  );

  testWidgets('ajout sur place : photo, doublon signalé puis confirmé', (
    tester,
  ) async {
    _phone(tester);
    final repo = OutletsRepo()
      ..createErrors.add(
        ApiException(
          '« Boutique Awa » existe déjà à 10 m',
          code: 'OUTLET_DUPLICATE',
          status: 409,
          details: {
            'candidates': [
              {
                'id': 'o1',
                'name': 'Boutique Awa',
                'status': 'prospect',
                'distance': 10,
              },
            ],
          },
        ),
      );
    final photos = FakePhotoCapture();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: repo,
        photos: photos,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Ajouter'));

    expect(
      find.textContaining('Position enregistrée (à 8 m près)'),
      findsOneWidget,
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nom du point de vente *'),
      'Boutique Awa Bis',
    );
    await _tap(tester, find.bySemanticsLabel('Kiosque'));
    await _tap(
      tester,
      find.bySemanticsLabel('Prendre la photo de la devanture'),
    );
    expect(photos.taken, 1);
    await _tap(tester, find.text('Enregistrer'));

    // Commerce semblable tout près : l'agent confirme que c'est un autre.
    expect(find.text('Est-ce l’un de ceux-ci ?'), findsOneWidget);
    expect(find.textContaining('à 10 m'), findsOneWidget);
    await _tap(tester, find.text('Non, c’est un autre commerce'));

    expect(repo.created, hasLength(1));
    final body = repo.created.single;
    expect(body, containsPair('name', 'Boutique Awa Bis'));
    expect(body, containsPair('category', 'Kiosque'));
    expect(body, containsPair('force', true));
    // Photo renvoyée avec le même identifiant : le serveur ne la duplique pas.
    expect(repo.uploadedPhotos.map((p) => p.clientId).toSet(), {'c1'});
    expect(body, containsPair('photoId', 'photo-1'));
    expect(body['lat'], 5.32);
    expect(body['clientId'], isA<String>());
    // Fiche ouverte après l'ajout.
    expect(find.text('Statut'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('sans réseau : ajout gardé sur le téléphone puis envoyé', (
    tester,
  ) async {
    _phone(tester);
    final repo = OutletsRepo()
      ..createErrors.add(ApiException('Vous êtes hors ligne.'));
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Ajouter'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nom du point de vente *'),
      'Kiosque Moov',
    );
    await _tap(tester, find.text('Enregistrer'));
    expect(find.textContaining('envoyé au retour du réseau'), findsOneWidget);
    expect(find.textContaining('1 enregistrement en attente'), findsOneWidget);
    expect(repo.created, isEmpty);

    // Retour du réseau : l'envoi part, la file se vide.
    final container = ProviderScope.containerOf(
      tester.element(find.byType(OutletsScreen)),
    );
    await tester.runAsync(() => container.read(syncProvider).flush());
    await _settle(tester);
    expect(repo.created.single['name'], 'Kiosque Moov');
    expect(find.textContaining('en attente'), findsNothing);
    await _close(tester);
  });

  testWidgets(
    'mission de visites : choisir le point de vente, distance et statut',
    (tester) async {
      _phone(tester);
      final repo = VisitsRepo();
      await tester.pumpWidget(
        testApp(
          auth: () => SignedInAuth(
            fakeMe(features: outletFeatures, submissionRequiresDay: false),
          ),
          repo: repo,
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Missions'));
      await _tap(tester, find.text('Tournée du Plateau'));
      expect(find.text('Points de vente à visiter'), findsOneWidget);
      await _tap(tester, find.text('Visiter un point de vente'));

      expect(find.text('À visiter (2)'), findsOneWidget);
      expect(find.text('Visités (1)'), findsOneWidget);
      // Le plus proche d'abord.
      expect(
        tester.getTopLeft(find.text('Boutique Awa')).dy,
        lessThan(tester.getTopLeft(find.text('Kiosque du Lycée')).dy),
      );

      // Trop loin : l'agent est prévenu avant d'enregistrer.
      await _tap(tester, find.text('Kiosque du Lycée'));
      expect(
        find.textContaining('rapprochez-vous (50 m au plus)'),
        findsOneWidget,
      );
      await _tap(tester, find.byType(BackButton));

      await _tap(tester, find.text('Boutique Awa'));
      expect(find.text('Visite'), findsOneWidget);
      expect(find.textContaining('Vous êtes sur place'), findsOneWidget);
      await _tap(tester, find.widgetWithText(ChoiceChip, 'Client actif'));
      await tester.enterText(
        find.widgetWithText(
          TextField,
          'Commentaire sur le point de vente (facultatif)',
        ),
        'Commande passée',
      );
      await tester.pump();
      await _tap(tester, find.text('Enregistrer'));

      final sent = repo.submittedForms.single;
      expect(sent, containsPair('missionId', 'v1'));
      expect(sent, containsPair('outletId', 'o1'));
      expect(sent, containsPair('outletStatus', 'active'));
      expect(sent, containsPair('outletComment', 'Commande passée'));
      expect(sent, containsPair('accuracy', 8.0));
      expect(sent['lat'], 5.32);
      await _close(tester);
    },
  );

  testWidgets('relevé par produit : présence, casiers + bouteilles, prix', (
    tester,
  ) async {
    _phone(tester);
    final repo = ReadingsRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(
          fakeMe(features: outletFeatures, submissionRequiresDay: false),
        ),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Missions'));
    await _tap(tester, find.text('Relevé des boissons'));
    await _tap(tester, find.text('Nouveau formulaire'));

    expect(find.text('Coca-Cola 33 cl'), findsOneWidget);
    expect(find.text('Concurrent'), findsOneWidget);
    expect(find.text('0/2 relevé'), findsOneWidget);

    // Rien de relevé : refusé.
    await _tap(tester, find.text('Enregistrer'));
    expect(find.text('Relevez au moins un produit'), findsOneWidget);

    await _tap(tester, find.bySemanticsLabel('Présent').first);
    // Plusieurs conditionnements : on compte en casiers.
    await _tap(tester, find.text('En casiers').first);
    await tester.enterText(
      find.widgetWithText(TextField, 'casiers').first,
      '3',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'bouteilles').first,
      '5',
    );
    await tester.pump();
    expect(find.text('= 41 bouteilles (3 casiers + 5)'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextField, 'Prix de vente').first,
      '300',
    );
    // Pepsi en rupture : stock et prix disparaissent.
    await _tap(tester, find.bySemanticsLabel('Rupture').last);
    expect(find.widgetWithText(TextField, 'Prix de vente'), findsOneWidget);
    expect(find.text('2/2 relevés'), findsOneWidget);

    await _tap(tester, find.text('Enregistrer'));
    expect(repo.submittedForms.single['data'], {
      'releve': {
        'p-coca': {'presence': true, 'stock': 41, 'price': 300},
        'p-pepsi': {'presence': false},
      },
    });
    await _close(tester);
  });

  testWidgets('chef : tableau de bord produits de son équipe', (tester) async {
    _phone(tester);
    final repo = InsightsRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(
          fakeMe(
            role: 'team_lead',
            features: {...outletFeatures, 'product_audits'},
          ),
        ),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Statistiques de l’équipe'));
    // Les relevés sont dans l'onglet « Produits ».
    await _tap(tester, find.text('Produits'));

    await tester.scrollUntilVisible(
      find.text('21 %'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('21 %'), findsOneWidget);
    expect(find.text('4 sur 19 relevés'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('190 bouteilles (15 casiers + 10)'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Fanta 33 cl'), findsWidgets);
    expect(find.text('190 bouteilles (15 casiers + 10)'), findsOneWidget);
    // 30 jours par défaut.
    final (from, to) = repo.periods.single;
    expect(DateTime.parse(to).difference(DateTime.parse(from)).inDays, 29);

    // 7 derniers jours : relu pour la nouvelle période.
    await tester.scrollUntilVisible(
      find.text('7 derniers jours'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    await _tap(tester, find.text('7 derniers jours'));
    expect(repo.periods, hasLength(2));
    await tester.scrollUntilVisible(
      find.text('Nous sommes 17 % plus chers'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Nous sommes 17 % plus chers'), findsOneWidget);

    // Une rupture ouvre la fiche du point de vente.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await _settle(tester);
    await _tap(tester, find.text('Boutique Awa · Plateau · 10 oct.'));
    expect(find.text('Statut'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('retards de visite et ma tournée', (tester) async {
    _phone(tester);
    final repo = RouteRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    expect(find.text('En retard 2'), findsOneWidget);
    expect(find.textContaining('Visité il y a 42 j'), findsOneWidget);
    expect(find.byType(OverduePill), findsNWidgets(2));
    expect(find.text('2 points de vente en retard de visite'), findsOneWidget);

    await _tap(tester, find.text('En retard 2'));
    expect(find.text('Boutique Awa'), findsNothing);
    expect(find.text('Kiosque Orange'), findsOneWidget);

    await _tap(tester, find.text('Ma tournée'));
    expect(repo.routes.single, (5.32, -4.02, null));
    expect(find.text('2 étapes · 1,2 km'), findsOneWidget);
    expect(
      find.text('Environ 21 min de trajet à pied et 20 min de visites'),
      findsOneWidget,
    );
    expect(find.text('Ouvrir l’itinéraire dans Google Maps'), findsOneWidget);
    // Étapes numérotées dans l'ordre.
    expect(
      tester.getTopLeft(find.text('Pharmacie du Port')).dy,
      lessThan(tester.getTopLeft(find.text('Kiosque Orange')).dy),
    );
    await _close(tester);
  });

  testWidgets('points de vente seuls : visite libre depuis la fiche', (
    tester,
  ) async {
    _phone(tester);
    final repo = FreeVisitRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(
          fakeMe(features: outletOnlyFeatures, submissionRequiresDay: false),
        ),
        repo: repo,
      ),
    );
    await _settle(tester);
    expect(_tab('Missions'), findsNothing);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));

    // Deux formulaires proposés : l'agent choisit.
    await _tap(tester, find.text('Visiter'));
    expect(find.text('Quel formulaire remplir ?'), findsOneWidget);
    await _tap(tester, find.text('Audit point de vente'));
    expect(find.text('Visite'), findsOneWidget);
    expect(find.textContaining('Vous êtes sur place'), findsOneWidget);

    // Champ obligatoire vide : rien ne part.
    await _tap(tester, find.text('Enregistrer'));
    expect(repo.freeVisits, isEmpty);
    // Le message d'erreur s'efface avant le second envoi.
    await tester.pump(const Duration(seconds: 6));
    await _settle(tester);
    await tester.enterText(
      find.byType(TextFormField).first,
      'Rayon boissons bien rempli',
    );
    await _tap(tester, find.widgetWithText(ChoiceChip, 'Client actif'));
    await _tap(tester, find.text('Enregistrer'));

    final sent = repo.freeVisits.single;
    expect(sent['path'], 'o1');
    expect(sent, containsPair('typeId', 'f1'));
    expect(sent.containsKey('outletId'), isFalse);
    expect(sent['data'], {'remarque': 'Rayon boissons bien rempli'});
    expect(sent, containsPair('outletStatus', 'active'));
    expect(sent, containsPair('accuracy', 8.0));
    expect(repo.submittedForms, isEmpty);
    expect(find.text('Formulaire envoyé.'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('visite libre : un seul formulaire, ouvert directement', (
    tester,
  ) async {
    _phone(tester);
    final repo = FreeVisitRepo(forms: 1);
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(
          fakeMe(features: outletFeatures, submissionRequiresDay: false),
        ),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.text('Visiter'));
    expect(find.text('Quel formulaire remplir ?'), findsNothing);
    expect(find.text('Audit point de vente'), findsOneWidget);
    await _close(tester);
  });

  testWidgets(
    'sans formulaire de visite : explication ; chef : pas de « Visiter »',
    (tester) async {
      _phone(tester);
      await tester.pumpWidget(
        testApp(
          auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
          repo: OutletsRepo(),
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Points de vente'));
      await _tap(tester, find.text('Boutique Awa'));
      // Aucun formulaire choisi : le bouton explique quoi demander.
      await _tap(tester, find.text('Visiter'));
      expect(
        find.textContaining('Aucun formulaire de visite n’est encore proposé'),
        findsOneWidget,
      );
      expect(find.text('Quel formulaire remplir ?'), findsNothing);
      await _close(tester);

      await tester.pumpWidget(
        testApp(
          auth: () =>
              SignedInAuth(fakeMe(role: 'team_lead', features: outletFeatures)),
          repo: FreeVisitRepo(),
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Points de vente'));
      await _tap(tester, find.text('Boutique Awa'));
      expect(find.text('Visiter'), findsNothing);
      await _close(tester);
    },
  );

  testWidgets('fiche : derniers relevés produits et dernières visites', (
    tester,
  ) async {
    _phone(tester);
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: auditFeatures)),
        repo: ActivityRepo(),
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    final list = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('PRODUITS RELEVÉS'),
      200,
      scrollable: list,
    );
    await tester.scrollUntilVisible(
      find.text('Pepsi 33 cl'),
      200,
      scrollable: list,
    );
    expect(
      find.textContaining('Stock 44 bouteilles (3 casiers + 8)'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.trending_up_rounded), findsOneWidget);
    expect(find.text('concurrent'), findsOneWidget);
    expect(find.textContaining('Rupture'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Tournée du Plateau'),
      200,
      scrollable: list,
    );
    expect(find.text('Audit point de vente'), findsWidgets);
    expect(find.textContaining('rejetée'), findsOneWidget);
    await _close(tester);

    // Sans les relevés produits dans la formule : pas de section produits.
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: ActivityRepo(),
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await tester.scrollUntilVisible(
      find.text('DERNIÈRES VISITES'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('PRODUITS RELEVÉS'), findsNothing);
    await _close(tester);
  });

  testWidgets('après l’ajout : la première visite est proposée', (
    tester,
  ) async {
    _phone(tester);
    final repo = FreeVisitRepo(forms: 1);
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(
          fakeMe(features: outletFeatures, submissionRequiresDay: false),
        ),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Ajouter'));
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nom du point de vente *'),
      'Kiosque Moov',
    );
    await _tap(tester, find.text('Enregistrer'));
    expect(repo.created.single['name'], 'Kiosque Moov');
    expect(find.text('Faire la première visite maintenant ?'), findsOneWidget);
    await _tap(tester, find.text('Visiter').last);
    expect(find.text('Visite'), findsOneWidget);
    expect(find.text('Audit point de vente'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('prise de commande : quantités en casiers, total, suivi', (
    tester,
  ) async {
    _phone(tester);
    final repo = OrdersRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: orderFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.text('Commander'));

    expect(find.textContaining('Tarif Détaillant'), findsOneWidget);
    expect(find.textContaining('3 600 FCFA / casier'), findsOneWidget);
    // Rien de saisi : refusé.
    await _tap(tester, find.text('Valider la commande'));
    expect(find.textContaining('au moins un produit'), findsOneWidget);

    // Coca : l'agent ajoute 2 casiers d'un toucher, puis 6 bouteilles ; la décomposition
    // se calcule d'elle-même.
    await _tap(tester, find.text('Casier (12)').first);
    await _tap(tester, find.text('Casier (12)').first);
    expect(find.text('= 2 casiers'), findsOneWidget);
    for (var i = 0; i < 6; i++) {
      await tester.tap(find.byTooltip('Une bouteille de plus').first);
      await tester.pump();
    }
    expect(find.text('= 2 casiers + 6'), findsOneWidget);
    // Ou directement le nombre de bouteilles.
    await tester.enterText(
      find.widgetWithText(TextField, 'bouteilles').first,
      '30',
    );
    await tester.pump();
    expect(find.text('= 2 casiers + 6'), findsOneWidget);
    expect(find.text('Valider · 9 000 FCFA'), findsOneWidget);
    await _tap(tester, find.text('Valider · 9 000 FCFA'));
    expect(find.text('Valider la commande ?'), findsOneWidget);
    await _tap(tester, find.text('Valider').last);

    final body = repo.orderBodies.single;
    expect(body['outletId'], 'o1');
    expect(body['lines'], [
      {'productId': 'p-coca', 'quantity': 30},
    ]);
    expect(body['clientId'], isA<String>());
    // Le serveur fixe les prix : le téléphone ne les envoie pas.
    expect((body['lines'] as List).single.containsKey('unitPrice'), isFalse);

    // Détail de la commande, puis livrée.
    expect(find.text('CMD-000001'), findsOneWidget);
    expect(
      find.text('30 bouteilles (2 casiers + 6) × 300 FCFA'),
      findsOneWidget,
    );
    await _tap(tester, find.text('Marquer livrée'));
    expect(repo.orderStatusChanges.single, ('ord-1', 'delivered', null));
    expect(find.text('Marquer payée'), findsOneWidget);
    expect(find.text('Annuler la commande'), findsNothing);
    await _close(tester);
  });

  testWidgets('le chef fait avancer la commande d’un agent de son équipe', (
    tester,
  ) async {
    _phone(tester);
    final repo = OrdersRepo();
    await repo.createOrder({
      'outletId': 'o1',
      'lines': [
        {'productId': 'p-coca', 'quantity': 12},
      ],
    });
    repo.ordersJson.first
      ..['agentId'] = 'u7'
      ..['agentName'] = 'Awa Koné'
      ..['status'] = 'delivered';
    await tester.pumpWidget(
      testApp(
        auth: () =>
            SignedInAuth(fakeMe(role: 'team_lead', features: orderFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.textContaining('CMD-000001').first);
    // Livrée : le chef peut encore l'annuler, contrairement à l'agent.
    expect(find.text('Annuler la commande'), findsOneWidget);
    await _tap(tester, find.text('Marquer payée'));
    expect(repo.orderStatusChanges.single, ('ord-1', 'paid', null));
    expect(find.text('Marquer payée'), findsNothing);
    await _close(tester);
  });

  testWidgets('commander à nouveau : mêmes produits, prix du jour', (
    tester,
  ) async {
    _phone(tester);
    final repo = OrdersRepo();
    await repo.createOrder({
      'outletId': 'o1',
      'lines': [
        {'productId': 'p-coca', 'quantity': 12},
        {'productId': 'p-retire', 'quantity': 6},
      ],
    });
    final old = repo.ordersJson.first;
    old['status'] = 'cancelled';
    ((old['lines'] as List)[1] as Map)['name'] = 'Sprite 50 cl';
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: orderFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.textContaining('CMD-000001').first);
    // Même annulée, elle se reprend.
    await _tap(tester, find.text('Commander à nouveau'));
    expect(find.textContaining('Reprise de CMD-000001'), findsOneWidget);
    expect(find.textContaining('retiré : Sprite 50 cl'), findsOneWidget);
    expect(find.text('= 1 casier'), findsOneWidget);
    // Prix du jour : 12 bouteilles à 300.
    await _tap(tester, find.textContaining(RegExp(r'Valider · 3.600')));
    await _tap(tester, find.text('Valider').last);
    expect(repo.orderBodies.last['lines'], [
      {'productId': 'p-coca', 'quantity': 12},
    ]);
    expect(find.text('CMD-000002'), findsOneWidget);
    await _close(tester);
  });

  testWidgets('prise de commande sans réseau : gardée puis envoyée', (
    tester,
  ) async {
    _phone(tester);
    final repo = OrdersRepo()
      ..orderError = ApiException('Vous êtes hors ligne.');
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: orderFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.text('Commander'));
    await _tap(tester, find.text('Casier (12)').first);
    await _tap(tester, find.textContaining('Valider ·'));
    await _tap(tester, find.text('Valider').last);
    expect(find.textContaining('envoyée au retour du réseau'), findsOneWidget);
    expect(repo.orderBodies, isEmpty);

    repo.orderError = null;
    final container = ProviderScope.containerOf(
      tester.element(find.byType(Scaffold).first),
    );
    await tester.runAsync(() => container.read(syncProvider).flush());
    await _settle(tester);
    expect(repo.orderBodies.single['lines'], [
      {'productId': 'p-coca', 'quantity': 12},
    ]);
    await _close(tester);
  });

  testWidgets('sans la prise de commande : pas de section Commandes', (
    tester,
  ) async {
    _phone(tester);
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: OrdersRepo(),
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    expect(find.text('Commander'), findsNothing);
    await _close(tester);
  });

  testWidgets('historique des visites : les miennes, l’équipe, le détail', (
    tester,
  ) async {
    _phone(tester);
    final repo = HistoryRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: auditFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.text('Voir toutes les visites'));

    // Mes visites d'abord.
    expect(find.text('Historique des visites'), findsOneWidget);
    expect(repo.visitQueries.last, ('o1', true, 30));
    expect(find.text('1 visite'), findsOneWidget);
    expect(find.textContaining('2 produits relevés'), findsOneWidget);
    await _tap(tester, find.text('Toute l’équipe'));
    expect(repo.visitQueries.last, ('o1', false, 30));
    expect(find.text('2 visites'), findsOneWidget);
    expect(find.textContaining('Awa Koné'), findsOneWidget);

    // Détail : relevé produit par produit, puis les réponses.
    await _tap(tester, find.textContaining('Koffi Brou'));
    expect(find.text('Visite'), findsOneWidget);
    expect(
      find.textContaining('Stock 44 bouteilles (3 casiers + 8)'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Vendu 24 bouteilles (2 casiers)'),
      findsOneWidget,
    );
    expect(find.text('Rupture'), findsOneWidget);
    expect(find.text('concurrent'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Rayon bien rempli'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Rayon bien rempli'), findsOneWidget);
    // La photo s'affiche en image, pas seulement « Photo jointe »…
    await tester.scrollUntilVisible(
      find.text('PHOTO DU RAYON'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.byType(RemotePhoto), findsOneWidget);
    expect(find.text('Photo jointe'), findsNothing);
    // … et s'ouvre en plein écran, avec le zoom.
    await _tap(
      tester,
      find.bySemanticsLabel('Photo du rayon, ouvrir en grand'),
    );
    expect(find.text('Écartez deux doigts pour zoomer'), findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.tap(find.byTooltip('Fermer'));
    await _settle(tester);
    expect(find.byType(InteractiveViewer), findsNothing);
    await _close(tester);
  });

  testWidgets('agent : « Mes produits », plus et moins vendus', (tester) async {
    _phone(tester);
    final repo = InsightsRepo();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(
          fakeMe(features: {...outletFeatures, 'product_audits'}),
        ),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Mes statistiques'));
    expect(find.text('Mes statistiques'), findsOneWidget);
    await _tap(tester, find.text('Produits'));
    await tester.scrollUntilVisible(
      find.text('Les plus vendus'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('190 bouteilles (15 casiers + 10)'), findsOneWidget);
    // La concurrence : ses ventes à elle.
    await _tap(tester, find.text('Concurrents'));
    expect(find.text('Pepsi 33 cl'), findsOneWidget);
    expect(find.text('190 bouteilles (15 casiers + 10)'), findsNothing);
    await _close(tester);
  });

  testWidgets('« Mes produits » : les ventes viennent des commandes livrées', (
    tester,
  ) async {
    _phone(tester);
    final repo = OrdersRepo();
    await repo.createOrder({
      'outletId': 'o1',
      'lines': [
        {'productId': 'p-coca', 'quantity': 30},
      ],
    });
    await repo.createOrder({
      'outletId': 'o1',
      'lines': [
        {'productId': 'p-coca', 'quantity': 12},
      ],
    });
    await repo.changeOrderStatus('ord-1', 'paid');
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: orderFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    // Sans les relevés produits, la page existe grâce aux commandes.
    await _tap(tester, find.text('Mes statistiques'));
    expect(find.text('Vendu'), findsOneWidget);
    // « En bref » : l'essentiel en une phrase, avant les chiffres détaillés.
    expect(find.text('En bref, sur 30 jours'), findsOneWidget);
    expect(
      find.text(
        '9\u202f000\u00a0FCFA vendus, dont 9\u202f000\u00a0FCFA encaissés',
      ),
      findsOneWidget,
    );
    // Onglets selon la formule : ventes et visites, pas de relevés produits.
    expect(find.text('Ventes'), findsOneWidget);
    expect(find.text('Visites'), findsOneWidget);
    expect(find.text('Produits'), findsNothing);
    // Payée : 30 × 300 ; la commande seulement prise est « à livrer ».
    expect(find.text('9\u202f000\u00a0FCFA'), findsNWidgets(2));
    expect(find.text('À livrer'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Les plus commandés'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('30 bouteilles (2 casiers + 6)'), findsOneWidget);
    expect(find.text('RELEVÉS EN VISITE'), findsNothing);
    await _close(tester);
  });

  testWidgets('statistiques : chaque champ du formulaire selon son type', (
    tester,
  ) async {
    _phone(tester);
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: outletFeatures)),
        repo: FormStatsRepo(),
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Mes statistiques'));

    // Le formulaire le plus utilisé d'abord.
    expect(find.text('Prospection (3)'), findsOneWidget);
    expect(find.text('3 formulaires · 2 points de vente'), findsOneWidget);
    expect(find.text('40\u202f000'), findsOneWidget);
    expect(
      find.text(
        'moyenne 20\u202f000 · de 10\u202f000 à 30\u202f000 · 2 réponses sur 3',
      ),
      findsOneWidget,
    );
    final list = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('67 % de Oui'),
      200,
      scrollable: list,
    );
    expect(find.text('Oui 2 · Non 1'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('2 · 67 %'),
      200,
      scrollable: list,
    );
    expect(find.text('À relancer'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('2 photos'),
      200,
      scrollable: list,
    );

    // Un autre formulaire.
    await tester.scrollUntilVisible(
      find.text('Audit (1)'),
      -200,
      scrollable: list,
    );
    await _tap(tester, find.text('Audit (1)'));
    expect(find.text('Rayon rangé'), findsOneWidget);
    expect(find.text('0 % de Oui'), findsOneWidget);
    await _close(tester);
  });

  testWidgets(
    'statistiques sans relevé produit : l’explication, pas des cases vides',
    (tester) async {
      _phone(tester);
      await tester.pumpWidget(
        testApp(
          auth: () => SignedInAuth(
            fakeMe(features: {...outletFeatures, 'product_audits'}),
          ),
          repo: NoReadingsRepo(),
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Points de vente'));
      await _tap(tester, find.text('Mes statistiques'));
      // « En bref » le dit tout de suite ; l'onglet Produits explique quoi faire.
      expect(find.text('Aucune rupture repérée'), findsOneWidget);
      await _tap(tester, find.text('Produits'));
      expect(
        find.textContaining('Aucun relevé produit sur la période'),
        findsOneWidget,
      );
      expect(find.text('RUPTURES EN COURS'), findsNothing);
      expect(find.text('REVENDU PAR LES COMMERCES'), findsNothing);
      await _close(tester);
    },
  );

  testWidgets('signaler un produit concurrent depuis la fiche', (tester) async {
    _phone(tester);
    final repo = ActivityRepo()
      ..suggestionsJson = [
        {
          'id': 'old',
          'name': 'Bonbon Choco',
          'format': null,
          'status': 'rejected',
          'createdAt': '2026-10-10T10:00:00.000Z',
          'outletName': null,
          'productName': null,
          'rejectReason': 'Déjà au catalogue',
        },
      ];
    final photos = FakePhotoCapture();
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: auditFeatures)),
        repo: repo,
        photos: photos,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.text('Concurrent'));
    expect(find.textContaining('Vu chez Boutique Awa'), findsOneWidget);

    // Le nom est obligatoire.
    await _tap(tester, find.text('Envoyer le signalement'));
    expect(find.text('Nom obligatoire'), findsOneWidget);
    expect(repo.suggestionBodies, isEmpty);

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Nom du produit *'),
      'Youzou Cola',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Format'),
      '33 cl',
    );
    await _tap(tester, find.text('Prendre la photo'));
    expect(photos.taken, 1);
    // Avant d'envoyer, l'agent vérifie sa photo en grand.
    await _tap(tester, find.bySemanticsLabel('Photo prise, ouvrir en grand'));
    expect(
      find.textContaining('Écartez deux doigts pour zoomer'),
      findsOneWidget,
    );
    await tester.tap(find.byTooltip('Fermer'));
    await _settle(tester);
    await _tap(tester, find.text('Envoyer le signalement'));

    final body = repo.suggestionBodies.single;
    expect(body, containsPair('name', 'Youzou Cola'));
    expect(body, containsPair('format', '33 cl'));
    expect(body, containsPair('outletId', 'o1'));
    expect(body['clientId'], isA<String>());
    // La photo part d'abord ; le signalement n'en garde que l'identifiant.
    expect(body['photoId'], isA<String>());
    expect(body.containsKey('photo'), isFalse);
    expect(
      find.textContaining('L’administrateur va l’examiner'),
      findsOneWidget,
    );

    // Mes signalements : en attente, et celui qui n'a pas été retenu, avec le motif.
    await tester.tap(find.byType(BackButton));
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Produits concurrents signalés'));
    expect(find.text('Youzou Cola 33 cl'), findsOneWidget);
    expect(find.text('En attente'), findsOneWidget);
    expect(
      find.textContaining('Non retenu : Déjà au catalogue'),
      findsOneWidget,
    );
    await _close(tester);
  });

  testWidgets(
    'fiche chargée : 5 produits, ruptures d’abord, puis « Voir tout »',
    (tester) async {
      _phone(tester);
      await tester.pumpWidget(
        testApp(
          auth: () => SignedInAuth(fakeMe(features: auditFeatures)),
          repo: BusyOutletRepo(),
        ),
      );
      await _settle(tester);
      await _tap(tester, _tab('Points de vente'));
      await _tap(tester, find.text('Boutique Awa'));
      final list = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(
        find.text('Voir les 8 produits'),
        200,
        scrollable: list,
      );
      expect(find.textContaining('8 produits · 3 en rupture'), findsOneWidget);
      // Les ruptures d'abord, 5 lignes au plus.
      for (final name in ['Charlie', 'Echo', 'Xray', 'Alpha', 'Bravo']) {
        expect(find.text('$name 33 cl'), findsOneWidget);
      }
      expect(find.text('Delta 33 cl'), findsNothing);

      await _tap(tester, find.text('Voir les 8 produits'));
      expect(find.text('Delta 33 cl'), findsOneWidget);
      await _tap(tester, find.text('En rupture (3)'));
      expect(find.text('Alpha 33 cl'), findsNothing);
      expect(find.text('Charlie 33 cl'), findsOneWidget);
      await _tap(tester, find.text('Concurrents (2)'));
      expect(find.text('Yankee 33 cl'), findsOneWidget);
      expect(find.text('Charlie 33 cl'), findsNothing);
      await _close(tester);
    },
  );

  testWidgets('signalement : chercher d’abord dans le catalogue', (
    tester,
  ) async {
    _phone(tester);
    final repo = ActivityRepo()
      ..productsJson = [
        {
          'id': 'p-pepsi',
          'name': 'Pepsi',
          'format': '33 cl',
          'brand': 'PepsiCo',
          'category': 'Boissons',
          'own': false,
        },
        {
          'id': 'p-ivoire',
          'name': 'Ivoire',
          'format': '65 cl',
          'brand': 'Brasivoire',
          'category': 'Bières',
          'own': false,
        },
      ];
    await tester.pumpWidget(
      testApp(
        auth: () => SignedInAuth(fakeMe(features: auditFeatures)),
        repo: repo,
      ),
    );
    await _settle(tester);
    await _tap(tester, _tab('Points de vente'));
    await _tap(tester, find.text('Boutique Awa'));
    await _tap(tester, find.text('Concurrent'));
    final name = find.widgetWithText(TextFormField, 'Nom du produit *');

    // 1. Déjà au catalogue : rien à signaler.
    await tester.enterText(name, 'pép');
    await tester.pump();
    expect(
      find.text('Déjà au catalogue : est-ce l’un d’eux ?'),
      findsOneWidget,
    );
    expect(find.text('Pepsi 33 cl'), findsOneWidget);
    expect(find.text('Ivoire 65 cl'), findsNothing);
    await _tap(tester, find.text('C’est lui'));
    expect(
      find.textContaining('Pepsi 33 cl est déjà au catalogue'),
      findsOneWidget,
    );

    // 2. Nouveau format d'un produit connu : nom, marque et catégorie repris.
    await tester.enterText(name, 'Pep');
    await tester.pump();
    await _tap(tester, find.text('Autre format'));
    expect(find.text('Nouveau format de Pepsi'), findsOneWidget);
    expect(find.text('PepsiCo'), findsOneWidget);
    // 3. Même nom et même format qu'au catalogue : refusé avant l'envoi.
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Format'),
      '33 CL',
    );
    await _tap(tester, find.text('Envoyer le signalement'));
    expect(repo.suggestionBodies, isEmpty);
    expect(
      find.textContaining('Pepsi 33 cl est déjà au catalogue'),
      findsOneWidget,
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Format'),
      '50 cl',
    );
    await _tap(tester, find.text('Envoyer le signalement'));
    expect(repo.suggestionBodies.single, containsPair('name', 'Pepsi'));
    expect(repo.suggestionBodies.single, containsPair('format', '50 cl'));
    expect(repo.suggestionBodies.single, containsPair('brand', 'PepsiCo'));
    expect(repo.suggestionBodies.single, containsPair('category', 'Boissons'));
    await _close(tester);
  });

  test('comparaison sans accents ni majuscules', () {
    expect(plainText('  Héineken   33 CL '), 'heineken 33 cl');
    final all = [
      KnownProduct(
        id: 'a',
        name: 'Heineken',
        format: '65 cl',
        brand: 'Brasivoire',
      ),
      KnownProduct(
        id: 'b',
        name: 'Ivoire',
        format: '33 cl',
        brand: 'Brasivoire',
      ),
    ];
    expect(matchingProducts(all, 'h').map((p) => p.id), isEmpty);
    expect(matchingProducts(all, 'héin').map((p) => p.id), ['a']);
    expect(matchingProducts(all, 'brasi').map((p) => p.id), ['a', 'b']);
  });

  test('décision sur un produit signalé : la liste des signalements', () {
    for (final type in [
      'product.suggestion_accepted',
      'product.suggestion_rejected',
    ]) {
      expect(
        pushRouteFor({'type': type}, leader: false),
        '/outlets/suggestions',
      );
    }
  });

  test('ventes : les plus vendus, puis les moins vendus sans doublon', () {
    Map<String, dynamic> p(String name, num sold, {bool own = true}) => {
      'name': name,
      'sold': sold,
      'own': own,
    };
    final products = [
      p('A', 50),
      p('B', 10),
      p('C', 0),
      p('X', 99, own: false),
    ];
    final own = rankSales(products, own: true, size: 2);
    expect(own.best.map((e) => e['name']), ['A', 'B']);
    expect(own.worst.map((e) => e['name']), ['C']);
    final competitor = rankSales(products, own: false);
    expect(competitor.best.map((e) => e['name']), ['X']);
    expect(competitor.worst, isEmpty);
  });

  test('quantités : décomposition dans les conditionnements', () {
    const coca = CatalogProduct(
      id: 'p',
      name: 'Coca-Cola',
      own: true,
      unit: 'Bouteille',
      packagings: [(name: 'Pack', units: 6), (name: 'Casier', units: 12)],
    );
    expect(formatQuantity(31, coca), '31 bouteilles (2 casiers + 1 pack + 1)');
    expect(formatQuantity(30, coca), '30 bouteilles (2 casiers + 1 pack)');
    expect(formatQuantity(41, coca), '41 bouteilles (3 casiers + 5)');
    expect(formatQuantity(4, coca), '4 bouteilles');
    expect(formatQuantity(2.5, coca), '2,5 bouteilles');
    expect(formatBreakdown(12, coca), '1 casier');
  });

  test('itinéraire Google Maps : départ, étapes, arrivée', () {
    final stops = [
      for (final (i, lat) in [5.33, 5.34, 5.35].indexed)
        RouteStop(
          Outlet.fromJson(outletJson('o$i', 'P$i', lat: lat)),
          i + 1,
          100,
        ),
    ];
    final uri = googleMapsRoute(const LatLng(5.32, -4.02), stops);
    expect(uri.host, 'www.google.com');
    expect(uri.queryParameters['origin'], '5.32,-4.02');
    expect(uri.queryParameters['destination'], '5.35,-4.02');
    expect(uri.queryParameters['waypoints'], '5.33,-4.02|5.34,-4.02');
    expect(uri.queryParameters['travelmode'], 'walking');
  });

  test('avis du matin : ouvre les points de vente en retard', () {
    expect(
      pushRouteFor({'type': 'outlets.overdue'}, leader: true),
      '/outlets?overdue=1',
    );
    expect(
      pushRouteFor({'type': 'visit.rejected', 'outletId': 'o1'}, leader: false),
      '/outlets/o1',
    );
  });
}
