// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class LFr extends L {
  LFr([String locale = 'fr']) : super(locale);

  @override
  String get language => 'Langue';

  @override
  String get languageSubtitle => 'Français ou anglais';

  @override
  String get languageFrench => 'Français';

  @override
  String get languageEnglish => 'English';

  @override
  String get appearance => 'Apparence';

  @override
  String get navDay => 'Journée';

  @override
  String get navMissions => 'Missions';

  @override
  String get navOutlets => 'Points de vente';

  @override
  String get navVan => 'Camion';

  @override
  String get navProfile => 'Profil';

  @override
  String get navTeam => 'Équipe';

  @override
  String get navMap => 'Carte';

  @override
  String get navRequests => 'Demandes';

  @override
  String get retry => 'Réessayer';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get offlineSaved =>
      'Hors ligne · Données enregistrées sur le téléphone';

  @override
  String offlineSince(String when) {
    return 'Hors ligne · Données de votre dernière connexion ($when)';
  }

  @override
  String whenYesterday(String time) {
    return 'hier à $time';
  }

  @override
  String whenDate(String date, String time) {
    return 'le $date à $time';
  }

  @override
  String get suspendedTitle => 'Accès suspendu';

  @override
  String suspendedBody(String org) {
    return 'L’abonnement de $org est suspendu. Votre position n’est plus partagée. Contactez votre responsable.';
  }

  @override
  String get pendingTitle => 'Compte en attente';

  @override
  String get pendingTitleRejected => 'Inscription non retenue';

  @override
  String pendingBody(String org) {
    return 'L’inscription de $org est en cours de validation par l’éditeur. Vous pourrez accéder à l’application dès qu’elle sera validée.';
  }

  @override
  String pendingBodyRejected(String org) {
    return 'L’inscription de $org n’a pas été retenue par l’éditeur.';
  }

  @override
  String get logoutConfirmTitle => 'Se déconnecter ?';

  @override
  String logoutPendingWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Attention : $count données n’ont pas encore été envoyées et seront perdues. Reconnectez-vous au réseau avant de vous déconnecter.',
      one:
          'Attention : une donnée n’a pas encore été envoyée et sera perdue. Reconnectez-vous au réseau avant de vous déconnecter.',
    );
    return '$_temp0';
  }

  @override
  String get logoutNormal =>
      'Vous devrez saisir à nouveau votre numéro et votre mot de passe.';

  @override
  String get photoTitle => 'Photo de profil';

  @override
  String get photoTake => 'Prendre une photo';

  @override
  String get photoGallery => 'Choisir dans la galerie';

  @override
  String get photoRemove => 'Supprimer la photo';

  @override
  String get photoRemoved => 'Photo supprimée';

  @override
  String get photoUpdated => 'Photo mise à jour';

  @override
  String get photoDenied =>
      'Accès à l’appareil photo ou aux photos refusé. Autorisez-le dans les réglages du téléphone.';

  @override
  String get changePhoto => 'Changer la photo de profil';

  @override
  String get roleTeamLead => 'Chef d’équipe';

  @override
  String get roleAgent => 'Agent de terrain';

  @override
  String get myActivity => 'Mon activité';

  @override
  String get myWeek => 'Ma semaine';

  @override
  String get myWeekSub => 'Heures, objectif et formulaires';

  @override
  String get myStats => 'Mes statistiques';

  @override
  String get myStatsSub => 'Mes formulaires, ventes, ruptures et prix';

  @override
  String get myEarnings => 'Mes gains';

  @override
  String get teamEarnings => 'Gains de l’équipe';

  @override
  String get security => 'Sécurité';

  @override
  String get settingsHeader => 'Réglages';

  @override
  String get myAccount => 'Mon compte';

  @override
  String get myAccountSub => 'Informations, mot de passe, verrouillage';

  @override
  String get notifications => 'Notifications';

  @override
  String get help => 'Aide';

  @override
  String helpSub(String org) {
    return 'Découvrir l’app, contacter $org';
  }

  @override
  String get themeAuto => 'Automatique';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get myTeam => 'Mon équipe';

  @override
  String get teamNoLead => 'Chef non désigné';

  @override
  String teamLead(String name) {
    return 'Chef : $name';
  }

  @override
  String get myInfo => 'Mes informations';

  @override
  String get phoneFooter =>
      'Votre numéro sert à vous connecter : seule votre structure peut le modifier.';

  @override
  String get personalInfo => 'Informations personnelles';

  @override
  String get phoneLabel => 'Téléphone';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get privacy => 'Confidentialité';

  @override
  String get pauseIncluded => ', pauses comprises';

  @override
  String get pauseExcluded => ', sans les pauses';

  @override
  String privacyFooter(String org, String pause) {
    return 'Votre position est partagée avec $org uniquement pendant votre journée de travail$pause. Le suivi s’arrête dès que vous terminez la journée.';
  }

  @override
  String get locationSharing => 'Partage de position';

  @override
  String get onDuty => 'En journée';

  @override
  String get discoverApp => 'Découvrir l’app';

  @override
  String get discoverAppSub => 'Les écrans principaux en quelques pages';

  @override
  String get myOrg => 'Ma structure';

  @override
  String get callOrg => 'Appeler la structure';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get noNotifications => 'Aucune notification';

  @override
  String get fieldRequired => 'Champ obligatoire';

  @override
  String get accountInfoTitle => 'Informations';

  @override
  String get identity => 'Identité';

  @override
  String get accountNameFooter =>
      'Votre nom apparaît auprès de votre responsable et de votre structure.';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get contactHeader => 'Contact';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailInvalid => 'Email invalide';

  @override
  String get profileUpdated => 'Profil mis à jour';

  @override
  String get passwordChanged =>
      'Mot de passe modifié. Vos autres appareils ont été déconnectés.';

  @override
  String get currentPasswordWrong => 'Mot de passe actuel incorrect';

  @override
  String get currentPasswordHeader => 'Mot de passe actuel';

  @override
  String get currentLabel => 'Actuel';

  @override
  String get enterCurrentPassword => 'Saisissez votre mot de passe actuel';

  @override
  String get newPasswordHeader => 'Nouveau mot de passe';

  @override
  String get newLabel => 'Nouveau';

  @override
  String passwordMinChars(int count) {
    return '$count caractères minimum';
  }

  @override
  String get passwordChooseDifferent => 'Choisissez un mot de passe différent';

  @override
  String get confirmLabel => 'Confirmer';

  @override
  String get passwordMismatch => 'Les deux saisies sont différentes';

  @override
  String get ruleDifferent => 'Différent du mot de passe actuel';

  @override
  String get ruleMatch => 'Les deux saisies sont identiques';

  @override
  String get passwordLogoutNote =>
      'Vos autres appareils seront déconnectés. Vous restez connecté sur celui-ci.';

  @override
  String get teamWarnNoGroup =>
      'Vous n’êtes rattaché à aucun groupe : vos zones et les missions de votre groupe apparaîtront dès que votre structure vous y aura ajouté.';

  @override
  String get teamWarnGroupNoZone =>
      'Votre groupe n’a pas encore de zone. Contactez votre chef d’équipe.';

  @override
  String get teamWarnNoZone =>
      'Aucune zone ne vous est encore ouverte. Contactez votre chef d’équipe.';

  @override
  String callContact(String name) {
    return 'Appeler $name';
  }

  @override
  String whatsappContact(String name) {
    return 'WhatsApp $name';
  }

  @override
  String get loadingShort => 'Chargement…';

  @override
  String get teamOffline => 'Équipe indisponible hors connexion';

  @override
  String get groupLabel => 'Groupe';

  @override
  String get noneMasc => 'Aucun';

  @override
  String membersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agents',
      one: '$count agent',
    );
    return '$_temp0';
  }

  @override
  String get notAssigned => 'Non désigné';

  @override
  String get myZones => 'Mes zones';

  @override
  String get myZone => 'Ma zone';

  @override
  String get noneFem => 'Aucune';

  @override
  String get myGroup => 'Mon groupe';

  @override
  String get myLead => 'Mon chef d’équipe';

  @override
  String get updateRequiredTitle => 'Mise à jour nécessaire';

  @override
  String updateUnsupportedPlain(String current) {
    return 'Cette version de l’application ($current) n’est plus prise en charge.';
  }

  @override
  String updateUnsupportedWithVersion(String current, String version) {
    return 'Cette version de l’application ($current) n’est plus prise en charge : installez la version $version ou plus récente.';
  }

  @override
  String get updateOfflineData =>
      'Vos journées et formulaires enregistrés sur le téléphone seront envoyés après la mise à jour.';

  @override
  String get updateDownload => 'Télécharger la mise à jour';

  @override
  String get updateAskLink =>
      'Demandez le lien de la nouvelle version à votre structure.';

  @override
  String updateAvailableShort(String version) {
    return 'Nouvelle version $version disponible.';
  }

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get updateWhatsNew => 'Nouveautés';

  @override
  String updateNewVersion(String version) {
    return 'Nouvelle version $version';
  }

  @override
  String get updateRecommended =>
      'Une mise à jour recommandée est disponible. Installez-la dès que possible.';

  @override
  String get updateNewAvailable =>
      'Une nouvelle version de l’application est disponible.';

  @override
  String get later => 'Plus tard';

  @override
  String get pushGiveRejectReason => 'Indiquez le motif du refus.';

  @override
  String get pushZoneApproved => 'Demande de zone approuvée.';

  @override
  String get pushStayInformed => 'Restez informé';

  @override
  String get pushPointRequests =>
      'Les demandes de zone de votre équipe, à approuver directement depuis la notification.';

  @override
  String get pushPointAlerts =>
      'Les alertes : retard, sortie de zone, GPS coupé.';

  @override
  String get pushPointAnswers => 'La réponse à vos demandes de zone.';

  @override
  String get pushPointMissions =>
      'Les nouvelles missions et les formulaires à corriger.';

  @override
  String get pushPointMessages =>
      'Les messages et les paiements, même application fermée.';

  @override
  String get pushEnable => 'Activer les notifications';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get understood => 'J’ai compris';

  @override
  String get see => 'Voir';

  @override
  String daysPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String formsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formulaires',
      one: '$count formulaire',
    );
    return '$_temp0';
  }

  @override
  String formsSentPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formulaires envoyés',
      one: '$count formulaire envoyé',
    );
    return '$_temp0';
  }

  @override
  String rejectedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rejetés',
      one: '$count rejeté',
    );
    return '$_temp0';
  }

  @override
  String get locBlockedTitle => 'Position bloquée par le navigateur';

  @override
  String get locBlockedWebMsg =>
      'Autorisez la position pour ce site : touchez le cadenas à gauche de l’adresse, puis « Position » → Autoriser. Rechargez ensuite la page.';

  @override
  String get locEnableTitle => 'Activez la localisation';

  @override
  String get locServiceDisabledMsg =>
      'La localisation du téléphone est désactivée. Activez-la pour démarrer votre journée.';

  @override
  String get locDeniedTitle => 'Autorisation refusée';

  @override
  String get locDeniedMsg =>
      'Autorisez l’accès à la position dans les réglages de l’application pour démarrer votre journée.';

  @override
  String get locShareTitle => 'Partage de votre position';

  @override
  String locShareWithPause(String structure) {
    return 'Votre position est partagée avec $structure uniquement pendant votre journée, pauses comprises.';
  }

  @override
  String locShareNoPause(String structure) {
    return 'Votre position est partagée avec $structure uniquement pendant votre journée, hors pauses.';
  }

  @override
  String get locTrackingStops =>
      'Le suivi s’arrête dès que vous terminez votre journée.';

  @override
  String get locWebNote =>
      'Version web : la position n’est partagée que tant que cette page reste ouverte et l’écran allumé. Pour le suivi écran éteint, utilisez l’app mobile.';

  @override
  String get locNotifNote =>
      'Une notification reste visible tant que le suivi est actif.';

  @override
  String get locAllowContinue => 'Autoriser et continuer';

  @override
  String zoneConfirmed(String name) {
    return 'Zone $name confirmée';
  }

  @override
  String zoneRequestSent(String name) {
    return 'Demande envoyée : votre responsable doit valider la zone $name';
  }

  @override
  String get zoneWhereToday => 'Où travaillez-vous aujourd’hui ?';

  @override
  String get zoneChooseWithPlaces =>
      'Choisissez une zone qui a encore des places.';

  @override
  String get zoneNoGroup =>
      'Vous n’êtes rattaché à aucun groupe. Contactez votre responsable pour obtenir des zones.';

  @override
  String get zoneNoneAssigned =>
      'Aucune zone ne vous est attribuée pour le moment.';

  @override
  String get zonePlacesUnlimited => 'Places illimitées';

  @override
  String get zoneFull => 'Complète';

  @override
  String zonePlacesLeft(int count, int capacity) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places libres sur $capacity',
      one: '$count place libre sur $capacity',
    );
    return '$_temp0';
  }

  @override
  String get zoneSemCurrent => ', votre zone actuelle';

  @override
  String get zoneValidationPossible => ' · validation possible';

  @override
  String get zoneNoMission => 'Aucune mission dans cette zone';

  @override
  String get goalManual => 'Validation par votre chef';

  @override
  String goalTotal(String value) {
    return '$value au total';
  }

  @override
  String goalForms(String value) {
    return '$value formulaires';
  }

  @override
  String get objective => 'Objectif';

  @override
  String get toReach => 'À atteindre';

  @override
  String get progress => 'Progression';

  @override
  String progressValue(String current, String target, String percent) {
    return '$current sur $target · $percent %';
  }

  @override
  String get dueDate => 'Échéance';

  @override
  String get formToFill => 'Formulaire à remplir';

  @override
  String get zoneStartHint =>
      'Choisissez cette zone puis démarrez votre journée pour envoyer vos formulaires.';

  @override
  String outsideZoneSince(String zone, String since) {
    return 'Hors de $zone depuis $since';
  }

  @override
  String outsideZoneDistance(String meters) {
    return ', à $meters';
  }

  @override
  String get leadWarnedYes => 'Votre responsable a été prévenu.';

  @override
  String leadWarnedNo(int minutes) {
    return 'Votre responsable sera prévenu au-delà de $minutes min.';
  }

  @override
  String get positionWaiting => 'Position en attente';

  @override
  String outsideSince(String since) {
    return 'Hors zone depuis $since';
  }

  @override
  String get inYourZone => 'Dans votre zone';

  @override
  String zoneCardSemantics(String zone, String label) {
    return 'Ma zone, $zone : $label. Ouvrir la carte';
  }

  @override
  String get noZoneToday => 'Aucune zone pour aujourd’hui';

  @override
  String get recenter => 'Recentrer';

  @override
  String get mapStyle => 'Style de la carte';

  @override
  String weekShortcutSummary(String hours, String days, String forms) {
    return '$hours · $days · $forms';
  }

  @override
  String get weekPrevious => 'Semaine précédente';

  @override
  String get weekNext => 'Semaine suivante';

  @override
  String get thisWeek => 'Cette semaine';

  @override
  String get weekWorkedTime => 'TEMPS TRAVAILLÉ';

  @override
  String get weekNoDay => 'aucune journée';

  @override
  String weekOfTarget(String hours) {
    return 'sur $hours visées';
  }

  @override
  String weekObjectivePct(int percent, int days, String perDay) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$percent % de l’objectif de vos $days jours travaillés ($perDay par jour)',
      one:
          '$percent % de l’objectif de votre $days jour travaillé ($perDay par jour)',
    );
    return '$_temp0';
  }

  @override
  String get daysLabel => 'Jours';

  @override
  String get workedHint => 'travaillés';

  @override
  String get formsLabel => 'Formulaires';

  @override
  String get sentHint => 'envoyés';

  @override
  String get averageLabel => 'Moyenne';

  @override
  String get perDayHint => 'par jour';

  @override
  String get weekMissionsHeader => 'Mes missions de la semaine';

  @override
  String get dayByDay => 'Jour par jour';

  @override
  String get weekSameAsPrevious => 'Autant que la semaine précédente';

  @override
  String weekVsPrevious(String delta) {
    return '$delta par rapport à la semaine précédente';
  }

  @override
  String weekHoursSemantics(String list) {
    return 'Heures par jour : $list';
  }

  @override
  String get hoursPerDay => 'Heures par jour';

  @override
  String objectiveHours(String hours) {
    return 'Objectif $hours';
  }

  @override
  String get myDay => 'Ma journée';

  @override
  String trackingInterrupted(String duration) {
    return 'Suivi interrompu pendant $duration (page quittée ou écran éteint). Il a repris.';
  }

  @override
  String get startNeedLocation =>
      'L’accès à la position est nécessaire pour démarrer la journée.';

  @override
  String get dayResumed => 'Journée reprise : votre temps continue.';

  @override
  String get dayStarted => 'Journée démarrée. Bon courage !';

  @override
  String get endDayTitle => 'Terminer la journée ?';

  @override
  String get endDayMessage =>
      'Le partage de votre position s’arrête et votre place dans la zone est libérée.';

  @override
  String get endDayConfirm => 'Terminer ma journée';

  @override
  String get dayEnded => 'Journée terminée. Merci !';

  @override
  String get pauseStarted => 'Pause commencée';

  @override
  String get resumeGood => 'Bonne reprise !';

  @override
  String get dayActive => 'Journée en cours';

  @override
  String get dayPaused => 'En pause';

  @override
  String get dayInterrupted => 'Journée interrompue';

  @override
  String get dayNotStarted => 'Journée non démarrée';

  @override
  String get dayReadyToStart => 'Prêt à démarrer';

  @override
  String workedSemantics(String worked, String target) {
    return 'Temps travaillé : $worked sur $target';
  }

  @override
  String ofTarget(String target) {
    return 'sur $target';
  }

  @override
  String get alreadyWorkedToday => 'Déjà travaillé aujourd’hui';

  @override
  String endedAtResumeZone(String time) {
    return 'Terminée à $time. Choisissez votre zone pour la reprendre.';
  }

  @override
  String endedAtNoCount(String time) {
    return 'Terminée à $time. La coupure ne compte pas.';
  }

  @override
  String get dayObjective => 'Objectif du jour';

  @override
  String fieldTime(String target) {
    return '$target de terrain';
  }

  @override
  String get chooseZoneToStart => 'Choisissez votre zone pour commencer.';

  @override
  String get startWhenInZone => 'Démarrez en arrivant dans votre zone.';

  @override
  String get metricStart => 'Début';

  @override
  String get metricPauses => 'Pauses';

  @override
  String get metricRemaining => 'Restant';

  @override
  String get gpsOffTitle => 'Position non partagée';

  @override
  String get gpsUnavailable => 'GPS indisponible';

  @override
  String get toCheck => 'À vérifier';

  @override
  String get batterySaver => 'Économie de batterie';

  @override
  String trackingLight(int pct) {
    return 'Suivi allégé · $pct %';
  }

  @override
  String get positionShared => 'Position partagée';

  @override
  String get searching => 'Recherche…';

  @override
  String get offline => 'Hors connexion';

  @override
  String pendingWaiting(int count) {
    return '$count en attente';
  }

  @override
  String get dataKept => 'Données gardées';

  @override
  String get sending => 'Envoi en cours';

  @override
  String get dataSent => 'Données envoyées';

  @override
  String get upToDate => 'À jour';

  @override
  String get trackingHeader => 'Suivi';

  @override
  String get webTrackingFooter =>
      'Version web : gardez cette page ouverte et l’écran allumé pendant votre journée. Pour le suivi écran éteint, utilisez l’app mobile.';

  @override
  String get zoneOfDay => 'Zone du jour';

  @override
  String get yourZone => 'votre zone';

  @override
  String keepZonePending(String zone) {
    return 'Vous gardez $zone en attendant la réponse de votre responsable.';
  }

  @override
  String get managerNotifiedDecision =>
      'Votre responsable a été prévenu. La décision s’affichera ici.';

  @override
  String get zoneRequested => 'Zone demandée';

  @override
  String get zoneWord => 'Zone';

  @override
  String get awaitingApproval => 'En attente de validation';

  @override
  String get change => 'Changer';

  @override
  String get cancelRequest => 'Annuler la demande';

  @override
  String get messageLabel => 'Message';

  @override
  String get closeMessage => 'Fermer le message';

  @override
  String get pause => 'Pause';

  @override
  String get endLabel => 'Terminer';

  @override
  String get resumeLabel => 'Reprendre';

  @override
  String get approvalPending => 'Validation en attente';

  @override
  String get chooseMyZone => 'Choisir ma zone';

  @override
  String get mobileOnlyNote =>
      'Votre structure demande un suivi continu, même écran éteint : démarrez votre journée depuis l’app mobile PerformX.';

  @override
  String get startOnMobile => 'Journée à démarrer sur l’app mobile';

  @override
  String get resumeMyDay => 'Reprendre ma journée';

  @override
  String get startMyDay => 'Démarrer ma journée';

  @override
  String get measureStock => 'Stock';

  @override
  String get measurePrice => 'Prix de vente';

  @override
  String get measureSold => 'Vendu';

  @override
  String get measureLosses => 'Pertes';

  @override
  String get measureOrdered => 'Commandé';

  @override
  String get fieldYes => 'Oui';

  @override
  String get fieldNo => 'Non';

  @override
  String get photoAttached => 'Photo jointe';

  @override
  String productsReadCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n produits relevés',
      one: '$n produit relevé',
    );
    return '$_temp0';
  }

  @override
  String rupturesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ruptures',
      one: '$n rupture',
    );
    return ' · $_temp0';
  }

  @override
  String readingsDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done/$total relevés',
      one: '$done/$total relevé',
    );
    return '$_temp0';
  }

  @override
  String get readAtLeastOne => 'Relevez au moins un produit';

  @override
  String get noProductToRead =>
      'Aucun produit à relever : le catalogue est vide.';

  @override
  String get searchProduct => 'Rechercher un produit';

  @override
  String get competitor => 'Concurrent';

  @override
  String get competitorTag => 'concurrent';

  @override
  String get aiSuggested => 'Proposé par l’IA, à vérifier';

  @override
  String get present => 'Présent';

  @override
  String get outOfStock => 'Rupture';

  @override
  String get outOfStockLong => 'En rupture';

  @override
  String byPackaging(String name) {
    return 'En ${name}s';
  }

  @override
  String oneUnitLess(String unit) {
    return 'Une $unit de moins';
  }

  @override
  String oneUnitMore(String unit) {
    return 'Une $unit de plus';
  }

  @override
  String get answers => 'Réponses';

  @override
  String get noPhoto => 'Pas de photo.';

  @override
  String get productFallback => 'Produit';

  @override
  String get unitFallback => 'Unité';

  @override
  String get noProductRead => 'Aucun produit relevé.';

  @override
  String get newMission => 'Nouvelle mission';

  @override
  String missionsInProgress(int count) {
    return '$count en cours';
  }

  @override
  String segmentOpen(int count) {
    return 'En cours ($count)';
  }

  @override
  String segmentDone(int count) {
    return 'Terminées ($count)';
  }

  @override
  String get noMissionInFilter => 'Aucune mission dans ce filtre.';

  @override
  String get noMissionDone => 'Aucune mission terminée.';

  @override
  String get noMissionOpen =>
      'Aucune mission en cours.\nVos missions apparaîtront ici.';

  @override
  String get statusTodo => 'À faire';

  @override
  String get statusInProgress => 'En cours';

  @override
  String get statusAchieved => 'Atteint';

  @override
  String get statusFailed => 'Échouée';

  @override
  String get inMyZone => 'Dans ma zone';

  @override
  String toDoIn(String zone) {
    return 'À faire à $zone';
  }

  @override
  String get noMissionInZoneToday =>
      'Aucune mission dans votre zone aujourd’hui';

  @override
  String get otherZones => 'Autres zones';

  @override
  String toDoInLow(String zones) {
    return 'à faire à $zones';
  }

  @override
  String get deactivated => 'Désactivée';

  @override
  String get personal => 'Personnelle';

  @override
  String get managerApproval => 'Validation du responsable';

  @override
  String xOfY(String current, String target) {
    return '$current sur $target';
  }

  @override
  String beforeDate(String date) {
    return 'avant le $date';
  }

  @override
  String missionSemantics(String title, String status, String percent) {
    return '$title, $status, $percent %';
  }

  @override
  String get scopeAll => 'Toutes';

  @override
  String get scopeMine => 'À moi';

  @override
  String get scopeContributed => 'Mes participations';

  @override
  String get rejectionDayRequired =>
      'Démarrez votre journée dans la zone de la mission, puis renvoyez-le.';

  @override
  String get rejectionWrongZone =>
      'Renvoyez-le pendant une journée dans une zone de la mission.';

  @override
  String get rejectionInvalidForm =>
      'Corrigez les champs signalés puis renvoyez-le.';

  @override
  String get rejectionMissionClosed =>
      'La mission est close : il ne peut plus être envoyé. Supprimez-le.';

  @override
  String get rejectionNotFound =>
      'La mission n’est plus disponible pour vous. Supprimez-le.';

  @override
  String get rejectionVisitFormNotAllowed =>
      'Ce formulaire n’est plus proposé pour les visites. Supprimez-le.';

  @override
  String get rejectionTooFar =>
      'Retournez devant le point de vente, puis renvoyez-le.';

  @override
  String get rejectionDefault =>
      'Corrigez-le puis renvoyez-le, ou supprimez-le.';

  @override
  String rejectedFormsBanner(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n formulaires refusés : à corriger ou supprimer.',
      one: '$n formulaire refusé : à corriger ou supprimer.',
    );
    return '$_temp0';
  }

  @override
  String get noRejectedForm => 'Aucun formulaire refusé.';

  @override
  String get rejectedFormsTitle => 'Formulaires refusés';

  @override
  String get rejectedFormsIntro =>
      'Le serveur ne les a pas acceptés. Ils sont gardés sur votre téléphone tant que vous ne les avez pas corrigés ou supprimés.';

  @override
  String submittedAtOn(String date, String time) {
    return 'Saisi le $date à $time';
  }

  @override
  String get rejectedWord => 'Refusé';

  @override
  String get deleteLabel => 'Supprimer';

  @override
  String get correctLabel => 'Corriger';

  @override
  String get newOutlet => 'Nouveau point de vente';

  @override
  String myRoute(int count) {
    return 'Ma tournée ($count à visiter)';
  }

  @override
  String get notYetVisited => 'Pas encore visités';

  @override
  String get toVisit => 'À visiter';

  @override
  String visitedCount(int count) {
    return 'Visités ($count)';
  }

  @override
  String get listView => 'Liste';

  @override
  String get mapView => 'Carte';

  @override
  String get noVisitYet =>
      'Pas encore de visite : touchez « Visiter » en haut de la fiche.';

  @override
  String get allVisited => 'Tous les points de vente ont été visités. Bravo !';

  @override
  String visitsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n visites',
      one: '$n visite',
    );
    return '$_temp0';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date à $time';
  }

  @override
  String get toLocate => 'À localiser';

  @override
  String get saveLabel => 'Enregistrer';

  @override
  String get createLabel => 'Créer';

  @override
  String get choose => 'Choisir';

  @override
  String get editMission => 'Modifier la mission';

  @override
  String get chooseAtLeastOneZone =>
      'Choisissez au moins une zone où la mission se fait';

  @override
  String get chooseFormType => 'Choisissez le type de formulaire';

  @override
  String get chooseGroup => 'Choisissez le groupe';

  @override
  String get chooseAgent => 'Choisissez l’agent';

  @override
  String get chooseSumField => 'Choisissez le champ à additionner';

  @override
  String get missionCreated =>
      'Mission créée : l’équipe la voit dès maintenant';

  @override
  String get missionUpdated => 'Mission mise à jour';

  @override
  String get dueHelp => 'Échéance de la mission';

  @override
  String get missionWord => 'Mission';

  @override
  String get titleLabel => 'Titre';

  @override
  String get giveTitle => 'Donnez un titre';

  @override
  String get instructions => 'Consignes';

  @override
  String get formWord => 'Formulaire';

  @override
  String get formFooter =>
      'Les agents remplissent ce formulaire à chaque visite ou action.';

  @override
  String get typeLabel => 'Type';

  @override
  String get formTypeTitle => 'Type de formulaire';

  @override
  String get forWhom => 'Pour qui';

  @override
  String get footerGroup =>
      'Objectif d’équipe : tous les agents du groupe y contribuent.';

  @override
  String get footerOpen =>
      'Tous les agents qui choisissent une de ses zones peuvent y contribuer.';

  @override
  String get footerAgent => 'Seul cet agent voit la mission.';

  @override
  String get assignGroup => 'Un groupe';

  @override
  String get assignAgent => 'Un agent';

  @override
  String get assignOpen => 'Ouverte';

  @override
  String get agentLabel => 'Agent';

  @override
  String get whereLabel => 'Où';

  @override
  String get whereFooter =>
      'L’agent voit la mission en choisissant l’une de ces zones et y envoie ses formulaires.';

  @override
  String get zonesOffline => 'Zones indisponibles hors connexion';

  @override
  String get noZoneForChoice => 'Aucune zone disponible pour ce choix';

  @override
  String get methodFixedFooter =>
      'La méthode de calcul ne change plus une fois la mission créée.';

  @override
  String get manualFooter =>
      'Vous déclarez vous-même la mission atteinte ou échouée.';

  @override
  String get autoFooter =>
      'La progression se calcule seule avec les formulaires acceptés.';

  @override
  String get measure => 'Mesure';

  @override
  String get measureTitle => 'Mesure de la progression';

  @override
  String get sumField => 'Champ additionné';

  @override
  String get sumFieldTitle => 'Champ à additionner';

  @override
  String get totalTarget => 'Total visé';

  @override
  String get positiveTarget => 'Indiquez une cible positive';

  @override
  String get removeDueDate => 'Retirer l’échéance';

  @override
  String get noFormType =>
      'Aucun type de formulaire : demandez à l’administrateur d’en créer un.';

  @override
  String get methodCount => 'Nombre de formulaires';

  @override
  String get methodFieldSum => 'Somme d’un champ';

  @override
  String get methodManual => 'Validation par le chef';

  @override
  String aiPrefilled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits pré-remplis par l’IA : vérifiez le relevé.',
      one: '$count produit pré-rempli par l’IA : vérifiez le relevé.',
    );
    return '$_temp0';
  }

  @override
  String get discardDraftTitle => 'Effacer le brouillon ?';

  @override
  String get discardDraftMsg =>
      'Les valeurs saisies et les photos prises seront perdues.';

  @override
  String get discard => 'Effacer';

  @override
  String get completeFlagged => 'Complétez les champs signalés.';

  @override
  String get formSent => 'Formulaire envoyé.';

  @override
  String get formSavedOffline =>
      'Formulaire enregistré sur le téléphone. Il sera envoyé dès le retour du réseau.';

  @override
  String get correctForm => 'Corriger le formulaire';

  @override
  String get visitWord => 'Visite';

  @override
  String get newForm => 'Nouveau formulaire';

  @override
  String rejectedReason(String reason) {
    return 'Refusé : $reason';
  }

  @override
  String draftResumed(String ago) {
    return 'Brouillon repris ($ago).';
  }

  @override
  String get requiredFieldsDraft =>
      'Les champs marqués * sont obligatoires. Votre saisie est gardée en brouillon au fur et à mesure.';

  @override
  String get requiredFields => 'Les champs marqués * sont obligatoires.';

  @override
  String get noFieldToFill =>
      'Aucun champ à remplir : enregistrez pour valider votre visite.';

  @override
  String get enterNumber => 'Saisissez un nombre';

  @override
  String unsupportedField(String label) {
    return '« $label » : champ pas encore pris en charge par cette version de l’app. Mettez-la à jour pour le remplir.';
  }

  @override
  String get chooseDate => 'Choisir une date';

  @override
  String get analysisSlow =>
      'L’analyse prend du temps : la photo sera analysée après l’envoi de la visite.';

  @override
  String get analysisOffline =>
      'Pas de réseau : la photo sera analysée après l’envoi de la visite.';

  @override
  String get cameraUnavailable =>
      'Appareil photo indisponible : autorisez-le dans les réglages du téléphone.';

  @override
  String get photoRequired => 'Photo obligatoire';

  @override
  String get photoTakenOpen => 'Photo prise, ouvrir en grand';

  @override
  String get photoTaken => 'Photo prise';

  @override
  String takenAt(String time) {
    return 'Prise à $time';
  }

  @override
  String accuracySuffix(int meters) {
    return ', position à $meters m près';
  }

  @override
  String takenAtNoGps(String time) {
    return 'Prise à $time, sans position (GPS indisponible)';
  }

  @override
  String get retake => 'Reprendre';

  @override
  String get removeLabel => 'Retirer';

  @override
  String get locating => 'Position en cours…';

  @override
  String get takePhoto => 'Prendre la photo';

  @override
  String get measuringPosition => 'Mesure de la position…';

  @override
  String get outletWord => 'Point de vente';

  @override
  String get positionWillSave =>
      'Sa position sera enregistrée avec votre visite.';

  @override
  String get positionNotFound =>
      'Position introuvable : activez la localisation pour calculer la tournée.';

  @override
  String tooFarMsg(String distance, int radius) {
    return 'Vous êtes à $distance : rapprochez-vous ($radius m au plus).';
  }

  @override
  String onSiteMsg(String distance) {
    return 'Vous êtes sur place (à $distance).';
  }

  @override
  String get refresh => 'Actualiser';

  @override
  String get outletStatusTitle => 'Statut du point de vente';

  @override
  String get outletStatusHint =>
      'Changez-le si la situation a évolué (ex. première commande : client actif).';

  @override
  String get outletComment => 'Commentaire sur le point de vente (facultatif)';

  @override
  String get aiAnalyzing =>
      'L’IA analyse le rayon… Vous pouvez continuer à remplir la visite.';

  @override
  String shelfScore(int score) {
    return 'Score du rayon : $score / 100';
  }

  @override
  String get aiReadingPrefilled =>
      'Relevé des produits pré-rempli par l’IA : vérifiez-le avant d’enregistrer.';

  @override
  String get aiUnavailable => 'IA indisponible';

  @override
  String noAnalysis(String reason) {
    return 'Pas d’analyse : $reason.';
  }

  @override
  String get analysisFailed =>
      'L’analyse a échoué : remplissez le relevé vous-même.';

  @override
  String get analyzeShelf => 'Analyser le rayon avec l’IA';

  @override
  String get rerunAnalysis => 'Relancer l’analyse';

  @override
  String get aiExplain =>
      'L’IA repère les produits, compte les faces et lit les prix : le relevé est pré-rempli.';

  @override
  String get editLabel => 'Modifier';

  @override
  String get editSubtitle => 'Titre, consignes, cible, échéance';

  @override
  String get declareReached => 'Déclarer atteinte';

  @override
  String get declareFailed => 'Déclarer échouée';

  @override
  String get deactivate => 'Désactiver';

  @override
  String get reactivate => 'Réactiver';

  @override
  String get deactivateSub => 'Les agents ne la voient plus ; rien n’est perdu';

  @override
  String get reactivateSub => 'Les agents la voient à nouveau';

  @override
  String get deleteMission => 'Supprimer la mission';

  @override
  String get missionReachedQ => 'Mission atteinte ?';

  @override
  String get missionFailedQ => 'Mission échouée ?';

  @override
  String get reachedMsg =>
      'L’équipe sera prévenue et la mission passera dans « Terminées ».';

  @override
  String get failedMsg => 'La mission sera close comme non atteinte.';

  @override
  String get deleteMissionQ => 'Supprimer la mission ?';

  @override
  String get deleteMissionMsg =>
      'La suppression est définitive. Si des formulaires ont déjà été envoyés, désactivez-la plutôt.';

  @override
  String get missionDeleted => 'Mission supprimée';

  @override
  String get missionMarkedReached => 'Mission déclarée atteinte';

  @override
  String get missionMarkedFailed => 'Mission déclarée échouée';

  @override
  String get missionDeactivated => 'Mission désactivée';

  @override
  String get missionReactivated => 'Mission réactivée';

  @override
  String get hasDependencies =>
      'Des formulaires ont déjà été reçus : désactivez la mission plutôt que de la supprimer.';

  @override
  String get manageMission => 'Gérer la mission';

  @override
  String get teamGoal => 'Objectif d’équipe';

  @override
  String get overview => 'Aperçu';

  @override
  String get myForms => 'Mes formulaires';

  @override
  String get methodFooterCount => 'Chaque formulaire envoyé compte pour 1.';

  @override
  String get methodFooterSum => 'Les montants saisis sont additionnés.';

  @override
  String get methodFooterOutlets =>
      'Chaque point de vente visité compte une fois, sur place uniquement.';

  @override
  String get methodFooterManual =>
      'Votre responsable valide l’atteinte de l’objectif.';

  @override
  String progressSemantics(String percent) {
    return 'Progression : $percent %';
  }

  @override
  String get manualLabel => 'manuel';

  @override
  String get outletsToVisit => 'Points de vente à visiter';

  @override
  String get outletsOfMission => 'Points de vente de la mission';

  @override
  String visitedOfTotal(int current, String target) {
    String _temp0 = intl.Intl.pluralLogic(
      current,
      locale: localeName,
      other: '$current visités sur $target',
      one: '$current visité sur $target',
    );
    return '$_temp0';
  }

  @override
  String get details => 'Détails';

  @override
  String get validation => 'Validation';

  @override
  String get zonesLabel => 'Zones';

  @override
  String get remuneration => 'Rémunération';

  @override
  String get ownToMission => 'Propre à la mission';

  @override
  String get earningsHeader => 'Ce que rapporte cette mission';

  @override
  String get earningsFooterMission =>
      'Conditions propres à cette mission. Vos gains de la période sont dans « Mes gains ».';

  @override
  String get earningsFooterType =>
      'Conditions du type de mission. Vos gains de la période sont dans « Mes gains ».';

  @override
  String get earningsFooterGrid =>
      'Selon votre grille de rémunération. Vos gains de la période sont dans « Mes gains ».';

  @override
  String get perAcceptedForm => 'Par formulaire accepté';

  @override
  String get commission => 'Commission';

  @override
  String commissionValue(String pct) {
    return '$pct % des montants';
  }

  @override
  String bonusAt(String threshold) {
    return 'Prime à $threshold % de l’objectif';
  }

  @override
  String formsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'formulaires',
      one: 'formulaire',
    );
    return '$_temp0';
  }

  @override
  String get myContribution => 'Ma contribution';

  @override
  String get contributionEmpty => 'Vos formulaires validés compteront ici.';

  @override
  String shareOfTeam(String share) {
    return '$share % de la progression de l’équipe';
  }

  @override
  String get contributions => 'Contributions';

  @override
  String get tapAgentToSee => 'Touchez un agent pour voir ses formulaires.';

  @override
  String get formRejected => 'Formulaire rejeté, l’agent a été prévenu';

  @override
  String get closeAll => 'Tout fermer';

  @override
  String get openAll => 'Tout ouvrir';

  @override
  String get pendingToSend => 'En attente d’envoi';

  @override
  String enteredAt(String time) {
    return 'Saisi à $time';
  }

  @override
  String get pending => 'En attente';

  @override
  String get noFormForFilters => 'Aucun formulaire pour ces filtres.';

  @override
  String get noFormYet => 'Aucun formulaire pour le moment.';

  @override
  String get clearFilters => 'Effacer les filtres';

  @override
  String get today => 'Aujourd’hui';

  @override
  String get yesterday => 'Hier';

  @override
  String get allAgents => 'Tous les agents';

  @override
  String get period => 'Période';

  @override
  String get allStatuses => 'Tous les statuts';

  @override
  String get statusValid => 'Valides';

  @override
  String get statusRejected => 'Rejetés';

  @override
  String get statusLabel => 'Statut';

  @override
  String get formSingular => 'Formulaire';

  @override
  String get rejectThisForm => 'Rejeter ce formulaire';

  @override
  String get rejectForm => 'Rejeter le formulaire';

  @override
  String get rejectFormMsg =>
      'Il ne comptera plus dans la progression. L’agent verra le motif.';

  @override
  String get reason => 'Motif';

  @override
  String get reasonHint => 'Ex. : visite en double';

  @override
  String get reject => 'Rejeter';

  @override
  String get cancel => 'Annuler';

  @override
  String get fixAndResend => 'Corriger et renvoyer';

  @override
  String get deleteThisForm => 'Supprimer ce formulaire';

  @override
  String get missionClosed =>
      'Cette mission est clôturée : elle ne reçoit plus de formulaires.';

  @override
  String get missionExpired =>
      'L’échéance de cette mission est dépassée : elle ne reçoit plus de formulaires.';

  @override
  String missionOtherZone(String zones) {
    return 'Cette mission se fait à : $zones. Vous travaillez aujourd’hui dans une autre zone.';
  }

  @override
  String get startDayToSend =>
      'Démarrez votre journée pour envoyer un formulaire.';

  @override
  String startDayToSendIn(String zones) {
    return 'Démarrez votre journée à $zones pour envoyer un formulaire.';
  }

  @override
  String get visitOutlet => 'Visiter un point de vente';

  @override
  String get resumeDraft => 'Reprendre mon brouillon';

  @override
  String draftStarted(String ago, int filled) {
    String _temp0 = intl.Intl.pluralLogic(
      filled,
      locale: localeName,
      other: '$filled champs remplis',
      one: '$filled champ rempli',
    );
    return 'Brouillon commencé $ago · $_temp0';
  }

  @override
  String get outletStatusNew => 'Nouveau';

  @override
  String get outletStatusProspect => 'Prospect';

  @override
  String get outletStatusActive => 'Client actif';

  @override
  String get outletStatusInactive => 'Inactif';

  @override
  String get outletStatusClosed => 'Fermé';

  @override
  String get neverVisited => 'Jamais visité';

  @override
  String get visitedToday => 'Visité aujourd’hui';

  @override
  String get openLarge => 'ouvrir en grand';

  @override
  String get photoNotLoaded => 'Photo non chargée, toucher pour réessayer';

  @override
  String get tapToRetry => 'Toucher pour réessayer';

  @override
  String get overdue => 'En retard';

  @override
  String get nothingYet => 'Rien pour le moment.';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get noVisitFormYet =>
      'Aucun formulaire de visite n’est encore proposé. Demandez à votre administrateur de les choisir (site web : Points de vente → ⋯ → Formulaires de visite).';

  @override
  String get whichFormToFill => 'Quel formulaire remplir ?';

  @override
  String visitedDaysAgo(int days) {
    return 'Visité il y a $days j';
  }

  @override
  String get addWord => 'Ajouter';

  @override
  String get clearWord => 'Effacer';

  @override
  String get allWord => 'Tous';

  @override
  String get outletSearchHint => 'Nom, gérant, téléphone, repère';

  @override
  String get teamStats => 'Statistiques de l’équipe';

  @override
  String get teamStatsSub =>
      'Formulaires, ventes, ruptures et prix de l’équipe';

  @override
  String get competitorProductsReported => 'Produits concurrents signalés';

  @override
  String get competitorAbsentHint =>
      'Un concurrent absent du catalogue ? Signalez-le';

  @override
  String get noOutletMatch => 'Aucun point de vente ne correspond';

  @override
  String get noOutlet => 'Aucun point de vente';

  @override
  String get changeSearchOrFilter => 'Changez la recherche ou le filtre.';

  @override
  String get addOutletHint =>
      'Touchez « Ajouter » devant un commerce pour l’enregistrer avec sa position.';

  @override
  String outletNotSaved(String name) {
    return '« $name » n’a pas été enregistré';
  }

  @override
  String get anotherOutletSend => 'C’est un autre commerce : envoyer';

  @override
  String outletCountSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points de vente',
      one: '$count point de vente',
    );
    return '$_temp0';
  }

  @override
  String outletsOverdueSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points de vente en retard de visite',
      one: '$count point de vente en retard de visite',
    );
    return '$_temp0';
  }

  @override
  String pendingOutletsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count enregistrements en attente d’envoi : ils partiront au retour du réseau.',
      one:
          '$count enregistrement en attente d’envoi : il partira au retour du réseau.',
    );
    return '$_temp0';
  }

  @override
  String get myRouteTitle => 'Ma tournée';

  @override
  String get noOverdueOutlet =>
      'Aucun de vos points de vente n’est en retard de visite. Bravo !';

  @override
  String get allMissionOutletsVisited =>
      'Tous les points de vente de cette mission ont été visités.';

  @override
  String stopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étapes',
      one: '$count étape',
    );
    return '$_temp0';
  }

  @override
  String routeWalkVisit(String travel, String visit) {
    return 'Environ $travel de trajet à pied et $visit de visites';
  }

  @override
  String routeClosest(int shown, int total) {
    return 'Les $shown plus proches sur $total à visiter.';
  }

  @override
  String get openInGoogleMaps => 'Ouvrir l’itinéraire dans Google Maps';

  @override
  String get googleMapsFirst10 =>
      'Google Maps affiche les 10 premières étapes.';

  @override
  String atDistance(String d) {
    return 'à $d';
  }

  @override
  String get visitVerb => 'Visiter';

  @override
  String get distancesAsCrow =>
      'Distances à vol d’oiseau : le trajet réel est un peu plus long.';

  @override
  String stopSemantics(int order, String name) {
    return 'Étape $order : $name';
  }

  @override
  String storefrontOf(String name) {
    return 'Devanture de $name';
  }

  @override
  String get outOfZoneWord => 'Hors zone';

  @override
  String sinceDate(String date) {
    return 'depuis le $date';
  }

  @override
  String get sellWord => 'Vendre';

  @override
  String get orderWord => 'Commander';

  @override
  String get callWord => 'Appeler';

  @override
  String get competitorWord => 'Concurrent';

  @override
  String get directionsWord => 'Itinéraire';

  @override
  String get locateWord => 'Localiser';

  @override
  String get locateHint =>
      'À localiser : devant le commerce, touchez « Localiser » pour enregistrer sa position.';

  @override
  String get informationWord => 'Informations';

  @override
  String get managerPhoneLandmark => 'Gérant, téléphone, repère…';

  @override
  String get managerWord => 'Gérant';

  @override
  String get phoneWord => 'Téléphone';

  @override
  String get landmarkWord => 'Repère';

  @override
  String get followedBy => 'Suivi par';

  @override
  String get noManagerZone => 'Sans responsable (agents de la zone)';

  @override
  String get addedBy => 'Ajouté par';

  @override
  String get statusHistory => 'Historique du statut';

  @override
  String seeAllHistory(int count) {
    return 'Voir tout l’historique ($count)';
  }

  @override
  String get commentAdded => 'Commentaire ajouté.';

  @override
  String statusSet(String label) {
    return 'Statut : $label.';
  }

  @override
  String get locateFailed => 'Position introuvable : activez la localisation.';

  @override
  String get positionSaved => 'Position enregistrée.';

  @override
  String get savedOnPhoneQueued =>
      'Enregistré sur le téléphone : envoyé au retour du réseau.';

  @override
  String get changeStatusTitle => 'Changer le statut';

  @override
  String get currentTag => '(actuel)';

  @override
  String get commentOptional => 'Commentaire (facultatif)';

  @override
  String get commentHintStatus => 'Ex. : première commande passée';

  @override
  String get saveWord => 'Enregistrer';

  @override
  String get visitThisOutlet => 'Visiter ce point de vente';

  @override
  String get defaultFrequency => 'Fréquence par défaut de la structure';

  @override
  String everyNDays(int days) {
    return 'Tous les $days jours';
  }

  @override
  String get visitFrequencySaved => 'Fréquence de visite enregistrée.';

  @override
  String overdueBy(int late, int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      late,
      locale: localeName,
      other: 'En retard de $late jours (tous les $freq j)',
      one: 'En retard de $late jour (tous les $freq j)',
    );
    return '$_temp0';
  }

  @override
  String nextVisitBefore(String date, int freq) {
    return 'Prochaine visite avant le $date (tous les $freq j)';
  }

  @override
  String get visitFrequency => 'Fréquence de visite';

  @override
  String get addedWord => 'Ajouté';

  @override
  String get noteWord => 'Note';

  @override
  String get completeMarkedFields => 'Complétez les champs signalés.';

  @override
  String get positionNotFoundRefresh =>
      'Position introuvable : activez la localisation puis touchez « Actualiser ».';

  @override
  String get savedOnPhoneWillSend =>
      'Enregistré sur le téléphone : il sera envoyé au retour du réseau.';

  @override
  String get outletSaved => 'Point de vente enregistré.';

  @override
  String get outletAdded => 'Point de vente ajouté.';

  @override
  String get isItOneOfThese => 'Est-ce l’un de ceux-ci ?';

  @override
  String get similarOutletNearby =>
      'Un point de vente semblable existe déjà tout près.';

  @override
  String get thatsIt => 'C’est lui';

  @override
  String get noAnotherShop => 'Non, c’est un autre commerce';

  @override
  String get outletNameLabel => 'Nom du point de vente *';

  @override
  String get outletNameHint => 'Ex. : Boutique Awa';

  @override
  String get nameRequired => 'Nom obligatoire';

  @override
  String get shopType => 'Type de commerce';

  @override
  String get whichShopType => 'Quel type de commerce ?';

  @override
  String get shopTypeHint => 'Ex. : Quincaillerie';

  @override
  String get summaryPhone => 'téléphone';

  @override
  String get summaryLandmark => 'repère';

  @override
  String get summarySheet => 'fiche';

  @override
  String get summaryStatus => 'statut';

  @override
  String get managerNameLabel => 'Nom du gérant';

  @override
  String get managerPhoneLabel => 'Téléphone du gérant';

  @override
  String get landmarkHint => 'Ex. : en face de la pharmacie du marché';

  @override
  String get saveInFrontHint =>
      'Enregistrez devant le commerce : sa position est celle du téléphone.';

  @override
  String get moreDetailsOptional => 'Plus de détails (facultatif)';

  @override
  String get storefront => 'Devanture';

  @override
  String get photoWord => 'Photo';

  @override
  String get retakeStorefront => 'Reprendre la photo de la devanture';

  @override
  String get takeStorefront => 'Prendre la photo de la devanture';

  @override
  String get positionNotFoundBare => 'Position introuvable';

  @override
  String positionSavedAccuracy(int accuracy) {
    return 'Position enregistrée (à $accuracy m près)';
  }

  @override
  String positionApproxAccuracy(int accuracy) {
    return 'Position approximative (à $accuracy m près) : sortez à découvert';
  }

  @override
  String get refreshWord => 'Actualiser';

  @override
  String get otherEllipsis => 'Autre…';

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits',
      one: '$count produit',
    );
    return '$_temp0';
  }

  @override
  String outOfStockCount(int count) {
    return '$count en rupture';
  }

  @override
  String get noStockout => 'aucune rupture';

  @override
  String readOnDate(String date) {
    return 'relevé le $date';
  }

  @override
  String get productsRead => 'Produits relevés';

  @override
  String get readingsOffline => 'Relevés indisponibles hors connexion.';

  @override
  String get noReadingYet =>
      'Aucun relevé pour le moment : faites une visite avec un formulaire de relevé pour noter la présence, le stock et le prix des produits.';

  @override
  String seeAllProducts(int count) {
    return 'Voir les $count produits';
  }

  @override
  String allCount(int count) {
    return 'Tous ($count)';
  }

  @override
  String outOfStockParen(int count) {
    return 'En rupture ($count)';
  }

  @override
  String ourProductsCount(int count) {
    return 'Nos produits ($count)';
  }

  @override
  String competitorsCount(int count) {
    return 'Concurrents ($count)';
  }

  @override
  String get noProductHere => 'Aucun produit ici.';

  @override
  String get lastVisits => 'Dernières visites';

  @override
  String get visitsPlus30 => '30+ visites';

  @override
  String lastVisitOn(String date) {
    return 'dernière le $date';
  }

  @override
  String get visitPhoto => 'Photo de la visite';

  @override
  String get rejectedLower => 'rejetée';

  @override
  String get seeAllVisits => 'Voir toutes les visites';

  @override
  String get firstVisitNow => 'Faire la première visite maintenant ?';

  @override
  String get firstVisitMessage =>
      'Vous êtes devant le commerce : relevez dès maintenant les produits, le stock et les prix.';

  @override
  String freeVisitForm(String name) {
    return 'Visite libre · $name';
  }

  @override
  String get visitsHistory => 'Historique des visites';

  @override
  String get myVisits => 'Mes visites';

  @override
  String get wholeTeam => 'Toute l’équipe';

  @override
  String get youHaventVisited =>
      'Vous n’avez pas encore visité ce point de vente.';

  @override
  String get noVisitYetShort => 'Pas encore de visite.';

  @override
  String get seeMore => 'Voir plus';

  @override
  String readingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits relevés',
      one: '$count produit relevé',
    );
    return '$_temp0';
  }

  @override
  String visitRejected(String reason) {
    return 'Visite rejetée : $reason';
  }

  @override
  String get teamForms => 'Formulaires de l’équipe';

  @override
  String get statsFromForms =>
      'D’après les formulaires remplis (visites et missions), champ par champ.';

  @override
  String get noFormInPeriod =>
      'Aucun formulaire envoyé sur la période. Les chiffres apparaissent dès les premières visites ou missions.';

  @override
  String get acceptedFormsOnly =>
      'Formulaires acceptés seulement : un formulaire rejeté ne compte pas.';

  @override
  String formsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formulaires',
      one: '$count formulaire',
    );
    return '$_temp0';
  }

  @override
  String seeQuestions(int count) {
    return 'Voir les $count questions';
  }

  @override
  String get seeLess => 'Voir moins';

  @override
  String repliesOutOf(int answered, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      answered,
      locale: localeName,
      other: '$answered réponses sur $total',
      one: '$answered réponse sur $total',
    );
    return '$_temp0';
  }

  @override
  String average(String n) {
    return 'moyenne $n';
  }

  @override
  String fromTo(String min, String max) {
    return 'de $min à $max';
  }

  @override
  String yesRate(String rate) {
    return '$rate % de Oui';
  }

  @override
  String yesNoCounts(String yes, String no) {
    return 'Oui $yes · Non $no';
  }

  @override
  String photosCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '$count photo',
    );
    return '$_temp0';
  }

  @override
  String takenOutOf(int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'prises sur $total formulaires',
      one: 'prises sur $total formulaire',
    );
    return '$_temp0';
  }

  @override
  String get freeAnswers =>
      'Réponses libres : à lire dans l’historique des visites.';

  @override
  String stockoutRatio(int out, int checked) {
    return 'rupture $out/$checked';
  }

  @override
  String avgStock(String q) {
    return 'stock moyen $q';
  }

  @override
  String avgPrice(String p) {
    return 'prix moyen $p';
  }

  @override
  String soldQty(String q) {
    return 'vendu $q';
  }

  @override
  String get last7Days => '7 derniers jours';

  @override
  String get last30Days => '30 derniers jours';

  @override
  String get salesWord => 'Ventes';

  @override
  String get visitsWord => 'Visites';

  @override
  String get productsWord => 'Produits';

  @override
  String get fromDeliveredPaid => 'D’après les commandes livrées ou payées.';

  @override
  String get ourProductsSold => 'Nos produits vendus';

  @override
  String get fromVisitReadings =>
      'D’après les relevés de visite : ce que l’agent voit dans les commerces, pour nos produits et ceux des concurrents.';

  @override
  String get noProductReadingPeriod =>
      'Aucun relevé produit sur la période. Pour suivre les ruptures et les prix, faites une visite avec un formulaire qui contient un « Relevé par produit ».';

  @override
  String get resoldByShops => 'Revendu par les commerces';

  @override
  String get ourProductsShort => 'Nos produits';

  @override
  String get competitorsShort => 'Concurrents';

  @override
  String get fromResaleVisit =>
      'D’après la revente constatée en visite (mesure « Vendu » des relevés).';

  @override
  String get noOrderDeliveredPeriod =>
      'Aucune commande livrée ou payée sur la période : une commande compte comme vente une fois livrée.';

  @override
  String get competitorSalesHint =>
      'Les ventes des concurrents se suivent avec les relevés produits en visite.';

  @override
  String get noOwnResale =>
      'Aucune revente de nos produits relevée sur la période.';

  @override
  String get noCompetitorResale =>
      'Aucune revente de la concurrence relevée sur la période (mesure « Vendu » des relevés).';

  @override
  String get mostOrdered => 'Les plus commandés';

  @override
  String get mostSold => 'Les plus vendus';

  @override
  String get leastOrdered => 'Les moins commandés';

  @override
  String get leastSold => 'Les moins vendus';

  @override
  String get soldWord => 'Vendu';

  @override
  String deliveredOrPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livrées ou payées',
      one: '$count livrée ou payée',
    );
    return '$_temp0';
  }

  @override
  String get collectedWord => 'Encaissé';

  @override
  String toCollectAmount(String amount) {
    return 'À encaisser : $amount';
  }

  @override
  String get toDeliverWord => 'À livrer';

  @override
  String get cancelledWord => 'Annulées';

  @override
  String get stockoutRateLabel => 'Taux de rupture';

  @override
  String percentValue(String rate) {
    return '$rate %';
  }

  @override
  String outOfReadings(String a, String b) {
    return '$a sur $b relevés';
  }

  @override
  String visitsWithReading(String n) {
    return '$n visites avec relevé';
  }

  @override
  String get resoldOurs => 'Revendu (nos produits)';

  @override
  String competitionValue(String v) {
    return 'Concurrence : $v';
  }

  @override
  String get lossesWord => 'Pertes';

  @override
  String get unitsOurs => 'unités (nos produits)';

  @override
  String get currentStockouts => 'Ruptures en cours';

  @override
  String get noCurrentStockout => 'Aucune rupture en cours sur la période.';

  @override
  String seeStockouts(int count) {
    return 'Voir les $count ruptures';
  }

  @override
  String get mostOftenOut => 'Produits les plus souvent en rupture';

  @override
  String rateRatio(String rate, String out, String checked) {
    return '$rate % ($out/$checked)';
  }

  @override
  String get priceVsCompetition => 'Prix face à la concurrence';

  @override
  String usPrice(String v) {
    return 'Nous : $v FCFA';
  }

  @override
  String competitionPrice(String v) {
    return 'Concurrence : $v FCFA';
  }

  @override
  String get samePrice => 'Même prix moyen';

  @override
  String wePricier(String pct) {
    return 'Nous sommes $pct % plus chers';
  }

  @override
  String weCheaper(String pct) {
    return 'Nous sommes $pct % moins chers';
  }

  @override
  String get ourProduct => 'Notre produit';

  @override
  String get noSaleDeliveredPaid => 'Aucune vente livrée ou payée';

  @override
  String soldOfWhichCollected(String sold, String paid) {
    return '$sold vendus, dont $paid encaissés';
  }

  @override
  String get noFormSent => 'Aucun formulaire envoyé';

  @override
  String get noStockoutSpotted => 'Aucune rupture repérée';

  @override
  String stockoutsSpotted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ruptures repérées en rayon',
      one: '$count rupture repérée en rayon',
    );
    return '$_temp0';
  }

  @override
  String inBriefDays(int days) {
    return 'En bref, sur $days jours';
  }

  @override
  String get reportProduct => 'Signaler un produit';

  @override
  String get reportIntro =>
      'Un produit concurrent que vous voyez dans un commerce n’est pas au catalogue ? Signalez-le : l’administrateur l’ajoute, puis vous pourrez le relever pendant vos visites.';

  @override
  String get nothingReportedYet => 'Vous n’avez encore rien signalé.';

  @override
  String get addedToCatalogue => 'Ajouté au catalogue';

  @override
  String notRetained(String reason) {
    return 'Non retenu : $reason';
  }

  @override
  String get awaitingAdmin => 'En attente de l’administrateur';

  @override
  String get notRetainedShort => 'Non retenu';

  @override
  String get awaitingShort => 'En attente';

  @override
  String reportPrefix(String name) {
    return 'Signalement · $name';
  }

  @override
  String get reportSavedQueued =>
      'Signalement enregistré sur le téléphone : envoyé au retour du réseau.';

  @override
  String get thanksAdminReview => 'Merci ! L’administrateur va l’examiner.';

  @override
  String alreadyInCatalogue(String label) {
    return '$label est déjà au catalogue : inutile de le signaler. Relevez-le pendant vos visites (présence, stock, prix).';
  }

  @override
  String get gotItWord => 'Compris';

  @override
  String get describeCompetitor =>
      'Un produit concurrent absent du catalogue : décrivez-le, l’administrateur l’ajoutera.';

  @override
  String seenAtShop(String name) {
    return 'Vu chez $name. Décrivez-le, l’administrateur l’ajoutera au catalogue.';
  }

  @override
  String get productNameLabel => 'Nom du produit *';

  @override
  String get productNameHint => 'Ex. : Youzou Cola';

  @override
  String newFormatOf(String name) {
    return 'Nouveau format de $name';
  }

  @override
  String get notNewFormat => 'Ce n’est pas un nouveau format';

  @override
  String get formatLabel => 'Format';

  @override
  String get brandLabel => 'Marque';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get categoryHint => 'Ex. : Boissons';

  @override
  String get productPhoto => 'Photo du produit';

  @override
  String get noteOptional => 'Remarque (facultatif)';

  @override
  String get noteHint => 'Ex. : vendu 250 FCFA, très demandé';

  @override
  String get sendReport => 'Envoyer le signalement';

  @override
  String get alreadyInCatalogueQ => 'Déjà au catalogue : est-ce l’un d’eux ?';

  @override
  String get otherFormat => 'Autre format';

  @override
  String get noneMatchesNew =>
      'Aucun ne correspond ? Continuez : c’est un nouveau produit.';

  @override
  String get signInTitle => 'Connexion';

  @override
  String get signInSubtitle =>
      'Avec le numéro de téléphone et le mot de passe fournis par votre structure.';

  @override
  String get phoneNumberLabel => 'Numéro de téléphone';

  @override
  String get enterYourPhone => 'Saisissez votre numéro de téléphone';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get enterYourPassword => 'Saisissez votre mot de passe';

  @override
  String get signInButton => 'Se connecter';

  @override
  String get forgotPasswordNote =>
      'Mot de passe oublié ou pas encore de compte ? Votre structure crée et réinitialise les accès.';

  @override
  String get appInstalledHome =>
      'PerformX est installée sur votre écran d’accueil.';

  @override
  String get installPerformx => 'Installer PerformX';

  @override
  String get installAppIntro =>
      'PerformX s’ouvrira depuis l’écran d’accueil, en plein écran, comme une app.';

  @override
  String get installIosStep1 =>
      'Dans Safari, touchez Partager (le carré avec une flèche).';

  @override
  String get installIosStep2 =>
      'Choisissez « Sur l’écran d’accueil », puis « Ajouter ».';

  @override
  String get installAndroidStep1 => 'Ouvrez le menu du navigateur (⋮ ou ⋯).';

  @override
  String get installAndroidStep2 =>
      'Choisissez « Installer l’application » ou « Ajouter à l’écran d’accueil ».';

  @override
  String get installCardSub => 'Sur l’écran d’accueil, comme une app';

  @override
  String get installLinkLabel => 'Installer l’app sur cet appareil';

  @override
  String get onboardSkip => 'Passer';

  @override
  String get onboardNext => 'Suivant';

  @override
  String get onboardStart => 'Commencer';

  @override
  String onboardPageOf(int current, int total) {
    return 'Page $current sur $total';
  }

  @override
  String get onboardLocationTitle => 'Votre journée, en un geste';

  @override
  String get onboardLocationBody =>
      'Démarrez votre journée dans votre zone : votre position est partagée avec votre équipe pendant le travail, jamais en dehors.';

  @override
  String get onboardMissionsTitle => 'Vos missions sur le terrain';

  @override
  String get onboardMissionsBody =>
      'Consultez vos objectifs, remplissez vos formulaires même sans réseau et suivez votre progression en direct.';

  @override
  String get onboardTeamTitle => 'Toute l’équipe, en temps réel';

  @override
  String get onboardTeamBody =>
      'Votre chef d’équipe vous accompagne : zones, alertes et messages arrivent aussitôt sur votre téléphone.';

  @override
  String get orderStatusTaken => 'Prise';

  @override
  String get orderStatusDelivered => 'Livrée';

  @override
  String get orderStatusPaid => 'Payée';

  @override
  String get orderStatusCancelled => 'Annulée';

  @override
  String get orderNoun => 'Commande';

  @override
  String get ordersWord => 'Commandes';

  @override
  String get totalWord => 'Total';

  @override
  String get alreadyPaid => 'Déjà payé';

  @override
  String get remainingToPay => 'Reste à payer';

  @override
  String get markDelivered => 'Marquer livrée';

  @override
  String get deliveredAndPaid => 'Livrée et payée';

  @override
  String get markPaid => 'Marquer payée';

  @override
  String get cancelOrder => 'Annuler la commande';

  @override
  String get shareReceiptLabel => 'Partager le reçu';

  @override
  String get reorderLabel => 'Commander à nouveau';

  @override
  String get historyWord => 'Historique';

  @override
  String get reasonHintOrder => 'Ex. : le client a changé d’avis';

  @override
  String get theTruck => 'le camion';

  @override
  String get atLeastOneQty => 'Saisissez la quantité d’au moins un produit.';

  @override
  String get validateOrderQ => 'Valider la commande ?';

  @override
  String get validateWord => 'Valider';

  @override
  String get validateOrder => 'Valider la commande';

  @override
  String get orderSavedQueued =>
      'Commande enregistrée sur le téléphone : elle sera envoyée au retour du réseau.';

  @override
  String get noPriceListDefined =>
      'Aucun type de client n’est défini : demandez à votre administrateur de fixer les prix.';

  @override
  String get orderNoteHint => 'Ex. : livrer avant midi';

  @override
  String get thisOutlet => 'ce point de vente';

  @override
  String get noOrderYet => 'Pas encore de commande.';

  @override
  String get noOrderYetHint =>
      'Pas encore de commande : touchez « Commander » en haut de la fiche.';

  @override
  String orderNowStatus(String status) {
    return 'Commande $status.';
  }

  @override
  String cancelledReason(String reason) {
    return 'Annulée : $reason';
  }

  @override
  String directSaleFrom(String van) {
    return 'Vente directe depuis $van : livrée sur place.';
  }

  @override
  String saleRef(String reference) {
    return 'Vente $reference';
  }

  @override
  String quotedComment(String comment) {
    return '« $comment »';
  }

  @override
  String ordersWithName(String name) {
    return 'Commandes · $name';
  }

  @override
  String orderSavedRef(String reference) {
    return 'Commande $reference enregistrée.';
  }

  @override
  String noPriceForType(String type) {
    return 'Aucun produit n’a de prix pour le type « $type ». Demandez à votre administrateur de les fixer.';
  }

  @override
  String reorderIntro(String reference) {
    return 'Reprise de $reference : vérifiez les quantités. Les prix sont ceux du jour.';
  }

  @override
  String priceListPrompt(String type) {
    return 'Tarif $type · saisissez les quantités commandées.';
  }

  @override
  String validateMoney(String amount) {
    return 'Valider · $amount';
  }

  @override
  String toDeliverN(int open) {
    return '$open à livrer';
  }

  @override
  String lastOnDate(String date) {
    return 'dernière le $date';
  }

  @override
  String seeAllOrders(int count) {
    return 'Voir les $count commandes';
  }

  @override
  String orderConfirmMsg(int count, String money, String outlet) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits pour $money chez $outlet.',
      one: '$count produit pour $money chez $outlet.',
    );
    return '$_temp0';
  }

  @override
  String orderGoneRemoved(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Plus proposés à ce point de vente, retirés : $list.',
      one: 'Plus proposé à ce point de vente, retiré : $list.',
    );
    return '$_temp0';
  }

  @override
  String ordersCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count commandes',
      one: '$count commande',
    );
    return '$_temp0';
  }

  @override
  String priceLabel(String name) {
    return 'Tarif $name';
  }

  @override
  String get paymentCash => 'Espèces';

  @override
  String get paymentMobileMoney => 'Mobile money';

  @override
  String get paymentBank => 'Virement';

  @override
  String get vanTabLoads => 'Approvisionnements';

  @override
  String get vanTabTransfers => 'Dépannages';

  @override
  String get vanTabLosses => 'Casse ou perte';

  @override
  String get vanTabUnloads => 'Retours au dépôt';

  @override
  String get scanColleagueCode => 'Scanner le code du collègue';

  @override
  String get aimAtCode => 'Visez le code affiché sur le téléphone du collègue.';

  @override
  String get saleNoun => 'Vente';

  @override
  String get paymentNoun => 'Paiement';

  @override
  String get returnToDepot => 'Retour au dépôt';

  @override
  String get loadReceipt => 'Réception du chargement';

  @override
  String receiptShareText(String reference, String outlet) {
    return 'Reçu $reference · $outlet';
  }

  @override
  String notEnoughInVan(String product, String qty) {
    return 'Pas assez de « $product » dans le camion : $qty.';
  }

  @override
  String get paidOverTotal => 'Le montant payé dépasse le total.';

  @override
  String get noCreditFullPay =>
      'Ce client n’a pas droit au crédit : la vente doit être payée en entier.';

  @override
  String creditAtMost(String amount) {
    return 'Crédit possible pour ce client : $amount au plus.';
  }

  @override
  String get giveOutOfZoneReason =>
      'Indiquez le motif de cette vente hors zone.';

  @override
  String get validateSaleQ => 'Valider la vente ?';

  @override
  String saleAtOutlet(String money, String outlet) {
    return '$money chez $outlet.';
  }

  @override
  String paidWithMethod(String money, String method) {
    return 'Payé : $money ($method).';
  }

  @override
  String onCreditSentence(String amount) {
    return 'À crédit : $amount.';
  }

  @override
  String get validateSale => 'Valider la vente';

  @override
  String get saleSavedQueued =>
      'Vente enregistrée sur le téléphone : elle sera envoyée au retour du réseau.';

  @override
  String saleSavedRef(String reference) {
    return 'Vente $reference enregistrée.';
  }

  @override
  String get noVanAssigned =>
      'Aucun camion ne vous est affecté : vous ne pouvez pas vendre directement. Demandez à votre responsable.';

  @override
  String noPriceForTypeShort(String type) {
    return 'Aucun produit n’a de prix pour le type « $type ».';
  }

  @override
  String get outOfSectorNoZone =>
      'Client hors de votre secteur : vente possible seulement sur place, avec un motif. Vos chefs sont prévenus.';

  @override
  String outOfSectorZone(String zone) {
    return 'Client hors de votre secteur (zone $zone) : vente possible seulement sur place, avec un motif. Vos chefs sont prévenus.';
  }

  @override
  String get outOfZoneReasonLabel => 'Motif de la vente hors zone *';

  @override
  String get outOfZoneReasonHint =>
      'Ex. : rupture urgente, son commercial est absent';

  @override
  String salePricePrompt(String type, String van) {
    return 'Tarif $type · $van. Saisissez les quantités vendues.';
  }

  @override
  String get vanNoProductForClient =>
      'Votre camion ne contient aucun produit proposé à ce client.';

  @override
  String pricePerUnitVan(String price, String unit, String qty) {
    return '$price / $unit · camion : $qty';
  }

  @override
  String paymentTotal(String amount) {
    return 'Paiement · total $amount';
  }

  @override
  String get paidNow => 'Payé maintenant';

  @override
  String onCreditAmount(String amount) {
    return 'À crédit : $amount';
  }

  @override
  String get paidInFull => 'Payée en entier';

  @override
  String get noCreditForClient => 'Ce client n’a pas droit au crédit.';

  @override
  String creditAvailable(String amount) {
    return 'Crédit possible : $amount';
  }

  @override
  String alreadyOwes(String amount) {
    return ' · doit déjà $amount';
  }

  @override
  String get sellToClient => 'Vendre à un client';

  @override
  String get clientName => 'Nom du client';

  @override
  String get theClosest => 'Les plus proches';

  @override
  String get resultsWord => 'Résultats';

  @override
  String get noClientNearby =>
      'Aucun de vos clients n’est proche. Cherchez-le par son nom.';

  @override
  String get noClientMatch => 'Aucun de vos clients ne correspond.';

  @override
  String get outOfSectorSale => 'Client d’un autre secteur ? Vente hors zone';

  @override
  String get creditAndPayments => 'Crédit et paiements';

  @override
  String get owesWord => 'Doit';

  @override
  String get creditPossible => 'Crédit possible';

  @override
  String get noCredit => 'Pas de crédit';

  @override
  String creditLimitLabel(String amount) {
    return 'Plafond : $amount';
  }

  @override
  String get collectPayment => 'Encaisser un paiement';

  @override
  String get enterAmountReceived => 'Saisissez le montant reçu.';

  @override
  String clientOwesOnly(String amount) {
    return 'Le client ne doit que $amount : vérifiez le montant.';
  }

  @override
  String get paymentSavedQueued =>
      'Paiement enregistré sur le téléphone : envoyé au retour du réseau.';

  @override
  String paymentSavedAmount(String amount) {
    return 'Paiement de $amount enregistré.';
  }

  @override
  String paymentOf(String name) {
    return 'Paiement de $name';
  }

  @override
  String owesSettleOldest(String amount) {
    return 'Doit $amount : le paiement règle ses ventes, les plus anciennes d’abord.';
  }

  @override
  String get amountReceived => 'Montant reçu';

  @override
  String get savePayment => 'Enregistrer le paiement';

  @override
  String get myVanTitle => 'Mon camion';

  @override
  String get noVanHome =>
      'Aucun camion ne vous est affecté. Demandez à votre responsable de vous en confier un.';

  @override
  String get theDepot => 'le dépôt';

  @override
  String get outOfZoneSale => 'Vente hors zone';

  @override
  String get vanHistorySub =>
      'Ventes, approvisionnements, dépannages, casse, retours';

  @override
  String get otherActions => 'Autres actions';

  @override
  String get requestTransfer => 'Demander un dépannage';

  @override
  String get loadToConfirm => 'Chargement à confirmer';

  @override
  String get checkAndConfirm => 'Vérifier et confirmer';

  @override
  String get onCredit => 'À crédit';

  @override
  String get handInCashHint =>
      'Remettez l’argent liquide à votre responsable en fin de journée.';

  @override
  String get inTheTruck => 'Dans le camion';

  @override
  String get truckEmpty =>
      'Le camion est vide. Votre responsable prépare votre chargement depuis le dépôt.';

  @override
  String get allSold =>
      'Tout est vendu : bravo ! Votre responsable peut recharger le camion.';

  @override
  String get noProductMatch => 'Aucun produit ne correspond.';

  @override
  String get soldOverStock =>
      'En rouge : vendu plus que le stock connu. Votre responsable vérifiera.';

  @override
  String get soonEmpty => 'Bientôt vide';

  @override
  String get soldOutWord => 'Épuisé';

  @override
  String get allSoldToday => 'Tout vendu aujourd’hui';

  @override
  String get dayRemaining => 'Reste de la journée';

  @override
  String get confirmReceiptQ => 'Confirmer la réception ?';

  @override
  String get confirmWord => 'Confirmer';

  @override
  String get receiptSavedQueued =>
      'Réception enregistrée : elle sera envoyée au retour du réseau.';

  @override
  String get loadReceived => 'Chargement reçu : votre stock est à jour.';

  @override
  String get loadAlreadyDone => 'Ce chargement est déjà traité.';

  @override
  String get loadNoteHint => 'Ex. : 2 bouteilles cassées';

  @override
  String get confirmReceipt => 'Confirmer la réception';

  @override
  String get giveLossReason =>
      'Indiquez le motif : casse, vol, produit périmé…';

  @override
  String get declareOverStock =>
      'Vous déclarez plus que le stock du camion : vérifiez.';

  @override
  String get declareBreakageQ => 'Déclarer la casse ?';

  @override
  String get declareReturnQ => 'Déclarer le retour ?';

  @override
  String get managerConfirmsDepot =>
      'Votre responsable confirmera à l’arrivée au dépôt.';

  @override
  String get breakageDeclared => 'Casse déclarée : votre stock est à jour.';

  @override
  String get returnDeclared =>
      'Retour déclaré : en attente de confirmation au dépôt.';

  @override
  String get lossIntro =>
      'Produits cassés, perdus, volés ou périmés : ils sortent de votre stock.';

  @override
  String get unloadIntro =>
      'Ce que vous rapportez au dépôt. Tout le stock restant est proposé : retirez ce que vous gardez.';

  @override
  String get depotWord => 'Dépôt';

  @override
  String get lossNoteHint => 'Ex. : casier tombé du camion';

  @override
  String get unloadNoteHint => 'Ex. : invendus du jour';

  @override
  String get declareBreakage => 'Déclarer la casse';

  @override
  String get declareReturn => 'Déclarer le retour';

  @override
  String get declareWord => 'Déclarer';

  @override
  String returnPending(String depot, String time) {
    return 'Retour vers $depot déclaré à $time : en attente de confirmation par votre responsable.';
  }

  @override
  String toHandIn(String amount) {
    return 'À remettre : $amount';
  }

  @override
  String remainingOf(String remaining, String total) {
    return 'reste $remaining sur $total';
  }

  @override
  String fromAtTime(String from, String time) {
    return 'Depuis $from · $time';
  }

  @override
  String productQty(String product, String qty) {
    return '$product : $qty';
  }

  @override
  String countArrived(String from) {
    return 'Depuis $from. Comptez ce qui est arrivé ; corrigez une quantité s’il manque quelque chose.';
  }

  @override
  String sentQty(String qty) {
    return 'Envoyé : $qty';
  }

  @override
  String inTruckQty(String qty) {
    return 'Dans le camion : $qty';
  }

  @override
  String soldOutToday(int count) {
    return 'Épuisés aujourd’hui ($count)';
  }

  @override
  String queuedOps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count opérations en attente d’envoi : le stock affiché en tient déjà compte.',
      one:
          '$count opération en attente d’envoi : le stock affiché en tient déjà compte.',
    );
    return '$_temp0';
  }

  @override
  String todaySales(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aujourd’hui · $count ventes',
      one: 'Aujourd’hui · $count vente',
    );
    return '$_temp0';
  }

  @override
  String allArrived(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tout est arrivé : $count produits entrent dans votre camion.',
      one: 'Tout est arrivé : $count produit entre dans votre camion.',
    );
    return '$_temp0';
  }

  @override
  String gapsReported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count écarts signalés à votre responsable.',
      one: '$count écart signalé à votre responsable.',
    );
    return '$_temp0';
  }

  @override
  String productsLeaveVan(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produits sortent de votre camion.',
      one: '$count produit sort de votre camion.',
    );
    return '$_temp0';
  }

  @override
  String get transferStatusOpen => 'Ouverte';

  @override
  String get transferStatusCovered => 'Couverte';

  @override
  String get transferStatusDone => 'Terminée';

  @override
  String get transferStatusClosed => 'Close';

  @override
  String get transferStatusExpired => 'Expirée';

  @override
  String get transfersInProgress => 'Dépannages en cours';

  @override
  String get showMyCode => 'Montrer mon code';

  @override
  String get closeRequestQ => 'Clore la demande ?';

  @override
  String get closeRequestMsg =>
      'Vos collègues ne viendront plus. Ce qui a déjà été remis reste dans votre camion.';

  @override
  String get iHaveWhatINeed => 'J’ai ce qu’il me faut';

  @override
  String get requestClosed => 'Demande close.';

  @override
  String get handoverScanCode => 'Remettre (scanner son code)';

  @override
  String get abandonPartQ => 'Abandonner votre part ?';

  @override
  String get abandonPartMsg =>
      'Elle sera de nouveau proposée aux autres collègues.';

  @override
  String get abandonWord => 'Abandonner';

  @override
  String get partAbandoned => 'Part abandonnée.';

  @override
  String get cantGoAnymore => 'Je ne peux plus y aller';

  @override
  String get otherTeamApprove => 'Autre équipe : votre chef validera.';

  @override
  String get takePart => 'Prendre une part';

  @override
  String get myTransferCode => 'Mon code de dépannage';

  @override
  String get transferCodeHint =>
      'Faites-le scanner par le collègue qui vous remet les produits : votre stock se met à jour.';

  @override
  String get transferCodeQrLabel => 'Code QR de votre demande de dépannage';

  @override
  String get requestSentNearby =>
      'Demande envoyée à vos collègues proches. Montrez votre code à ceux qui viennent.';

  @override
  String get requestIntro =>
      'Ce qu’il vous faut : vos collègues proches qui l’ont sont prévenus, et chacun peut vous en apporter une partie.';

  @override
  String get transferNoteHint => 'Ex. : rupture chez la Supérette';

  @override
  String get sendRequest => 'Envoyer la demande';

  @override
  String get sayWhatYouBring => 'Indiquez ce que vous pouvez apporter.';

  @override
  String get proposalSentApproval =>
      'Proposition envoyée : votre chef doit la valider avant la remise.';

  @override
  String get takeIntro =>
      'Ce que vous pouvez apporter. Le reste reste proposé aux autres collègues.';

  @override
  String get takeThisPart => 'Prendre cette part';

  @override
  String get sayWhatYouHandover => 'Indiquez ce que vous remettez.';

  @override
  String get notTransferCode =>
      'Ce code n’est pas un code de dépannage PerformX. Scannez le code affiché par votre collègue.';

  @override
  String get scanAndHandover => 'Scanner le code et remettre';

  @override
  String get positionNotFoundSearch =>
      'Position introuvable : activez la localisation, ou cherchez le client par son nom.';

  @override
  String get outOfZoneSearchIntro =>
      'Un client hors de votre secteur a besoin d’un produit en urgence ? Trouvez-le, rendez-vous chez lui et vendez sur place, en indiquant le motif. Vos chefs sont prévenus.';

  @override
  String get clientsAroundMe => 'Clients autour de moi';

  @override
  String get noClientFound => 'Aucun client trouvé.';

  @override
  String get inYourArea => 'dans votre secteur';

  @override
  String get awaitingBossApproval => ' · en attente de l’accord de votre chef';

  @override
  String myRequestStatus(String status) {
    return 'Ma demande · $status';
  }

  @override
  String lineReceivedOf(String name, String given, String requested) {
    return '$name : $given reçu sur $requested';
  }

  @override
  String stillSought(String remaining) {
    return ' · $remaining encore cherché';
  }

  @override
  String otherTeamProposes(String name, String summary) {
    return '$name (autre équipe) propose $summary : en attente de son chef.';
  }

  @override
  String arrivesWith(String name, String summary) {
    return '$name arrive avec $summary.';
  }

  @override
  String helpColleague(String name) {
    return 'Dépanner $name';
  }

  @override
  String reservedUntilSuffix(String time) {
    return ' · réservé jusqu’à $time';
  }

  @override
  String atDistanceParen(String distance) {
    return ' (à $distance)';
  }

  @override
  String needsColon(String who) {
    return '$who a besoin de :';
  }

  @override
  String qtyTimesHave(String qty, String name, String have) {
    return '$qty × $name · vous en avez $have';
  }

  @override
  String partReserved(String name) {
    return 'Part réservée pour 1 h. Allez remettre les produits et scannez le code de $name.';
  }

  @override
  String inYourTruck(String qty) {
    return 'Dans votre camion : $qty';
  }

  @override
  String missingHave(String remaining, String have) {
    return 'Il manque $remaining · vous en avez $have';
  }

  @override
  String handedOverTo(String name) {
    return 'Remis à $name : votre stock et le sien sont à jour.';
  }

  @override
  String handoverTo(String name) {
    return 'Remettre à $name';
  }

  @override
  String handoverIntro(String name) {
    return 'Vérifiez ce que vous remettez (au plus votre part), puis scannez le code affiché sur le téléphone de $name.';
  }

  @override
  String yourPart(String qty) {
    return 'Votre part : $qty';
  }

  @override
  String zonePrefix(String zone) {
    return 'Zone $zone';
  }

  @override
  String get noteFieldLabel => 'Note (facultatif)';

  @override
  String get vanHistoryTitle => 'Historique du camion';

  @override
  String get allProducts => 'Tous les produits';

  @override
  String get allClients => 'Tous les clients';

  @override
  String get allPayments => 'Tous les paiements';

  @override
  String get paidPlural => 'Payées';

  @override
  String get toConfirm => 'À confirmer';

  @override
  String get confirmedPlural => 'Confirmés';

  @override
  String get cancelledMascPlural => 'Annulés';

  @override
  String get pendingWord => 'En attente';

  @override
  String get validatedPlural => 'Validés';

  @override
  String get directionWord => 'Sens';

  @override
  String get receivedAndGiven => 'Reçus et donnés';

  @override
  String get receivedMine => 'Reçus (mes demandes)';

  @override
  String get givenToColleagues => 'Donnés (aux collègues)';

  @override
  String get stateWord => 'État';

  @override
  String get allStates => 'Tous les états';

  @override
  String get inProgressWord => 'En cours';

  @override
  String get finishedPlural => 'Terminés';

  @override
  String get periodWord => 'Période';

  @override
  String get chooseDates => 'Choisir les dates…';

  @override
  String get clientWord => 'Client';

  @override
  String get soldInPeriod => 'Vendu sur la période';

  @override
  String get receivedInPeriod => 'Reçu sur la période';

  @override
  String get leftTheTruck => 'Sorti du camion';

  @override
  String get returnedToDepot => 'Rendu au dépôt';

  @override
  String get transfersInPeriod => 'Dépannages de la période';

  @override
  String get fewerProducts => 'Moins de produits';

  @override
  String get receivedWithGap => 'Reçu avec écart';

  @override
  String get receivedWord => 'Reçu';

  @override
  String get awaitingManager => 'En attente du responsable';

  @override
  String get validatedWord => 'Validé';

  @override
  String get cancelledMascWord => 'Annulé';

  @override
  String get myTransferRequest => 'Ma demande de dépannage';

  @override
  String get waitingToSend => 'En attente d’envoi';

  @override
  String get sentThenCounted =>
      'Envoyé dès le retour du réseau, puis compté dans les totaux.';

  @override
  String get requestedHeader => 'Demandé';

  @override
  String get colleaguesHeader => 'Collègues';

  @override
  String get noSales => 'Aucune vente';

  @override
  String get noLoads => 'Aucun approvisionnement';

  @override
  String get noTransfers => 'Aucun dépannage';

  @override
  String get noLossesEmpty => 'Aucune casse ni perte';

  @override
  String get noUnloads => 'Aucun retour au dépôt';

  @override
  String salesPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ventes',
      one: '$count vente',
    );
    return '$_temp0';
  }

  @override
  String cancelledFemPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annulées',
      one: '$count annulée',
    );
    return '$_temp0';
  }

  @override
  String loadsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chargements',
      one: '$count chargement',
    );
    return '$_temp0';
  }

  @override
  String declarationsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count déclarations',
      one: '$count déclaration',
    );
    return '$_temp0';
  }

  @override
  String returnsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count retours',
      one: '$count retour',
    );
    return '$_temp0';
  }

  @override
  String requestsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes',
      one: '$count demande',
    );
    return '$_temp0';
  }

  @override
  String colleaguesHelpedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count collègues aidés',
      one: '$count collègue aidé',
    );
    return '$_temp0';
  }

  @override
  String seeMoreCount(int count) {
    return 'Voir plus ($count de plus)';
  }

  @override
  String collectedAmount(String amount) {
    return 'Encaissé $amount';
  }

  @override
  String onCreditAmountNoColon(String amount) {
    return 'À crédit $amount';
  }

  @override
  String receivedQty(String qty) {
    return 'Reçu $qty';
  }

  @override
  String givenQty(String qty) {
    return 'Donné $qty';
  }

  @override
  String onCreditRemaining(String amount) {
    return 'À crédit : reste $amount';
  }

  @override
  String reasonColon(String reason) {
    return 'Motif : $reason';
  }

  @override
  String loadFrom(String from) {
    return 'Chargement depuis $from';
  }

  @override
  String returnTo(String to) {
    return 'Retour vers $to';
  }

  @override
  String transferFrom(String name) {
    return 'Dépannage de $name';
  }

  @override
  String mySharePrefix(String summary) {
    return 'Ma part : $summary';
  }

  @override
  String receivedFrom(String names) {
    return 'Reçu de $names';
  }

  @override
  String emptyFiltered(String what) {
    return '$what avec ces filtres sur la période.';
  }

  @override
  String emptyPeriod(String what) {
    return '$what sur la période.';
  }

  @override
  String announcedReceived(String announced, String received) {
    return 'Annoncé $announced · reçu $received';
  }

  @override
  String noteColon(String note) {
    return 'Note : $note';
  }

  @override
  String confirmedOn(String date, String time) {
    return 'Confirmé le $date à $time';
  }

  @override
  String validatedByOn(String name, String date) {
    return 'Validé par $name le $date';
  }

  @override
  String requestedHandedOver(String requested, String given) {
    return 'Demandé $requested · remis $given';
  }

  @override
  String get noZoneWord => 'Sans zone';

  @override
  String get outsideHisZone => 'Hors de sa zone';

  @override
  String outsideZoneMin(int minutes) {
    return 'Hors zone · $minutes min';
  }

  @override
  String outsideZoneHm(int hours, String minutes) {
    return 'Hors zone · $hours h $minutes';
  }

  @override
  String get mapStyleStandard => 'Standard';

  @override
  String get mapStyleSobre => 'Sobre';

  @override
  String get mapStyleSombre => 'Sombre';

  @override
  String get mapStyleHumanitaire => 'Humanitaire';

  @override
  String get styleWord => 'Style';

  @override
  String get showHeader => 'Afficher';

  @override
  String get zonesWord => 'Zones';

  @override
  String get zonesSubtitle => 'Contours et noms des zones';

  @override
  String get agentNames => 'Noms des agents';

  @override
  String get underEachPin => 'Sous chaque pastille';

  @override
  String get alertsOnlyWord => 'Alertes seulement';

  @override
  String get alertsOnlySub => 'Hors zone, signal perdu, position simulée';

  @override
  String styleOf(String name) {
    return 'Style $name';
  }

  @override
  String get alertsWord => 'Alertes';

  @override
  String get dayReport => 'Bilan du jour';

  @override
  String get messageToTeam => 'Message à l’équipe';

  @override
  String get zoneRequestsSemanticsNone =>
      'Demandes de zone : aucune en attente';

  @override
  String zoneRequestsSemantics(int count) {
    return 'Demandes de zone : $count à valider';
  }

  @override
  String get zoneRequests => 'Demandes de zone';

  @override
  String get noRequestWaiting => 'Aucune demande en attente';

  @override
  String toApproveCount(int count) {
    return '$count à valider';
  }

  @override
  String get toWatch => 'À surveiller';

  @override
  String get allAlerts => 'Toutes les alertes';

  @override
  String get notOnDutyYet => 'Pas encore en journée';

  @override
  String get noAgentYet => 'Aucun agent dans votre équipe pour le moment.';

  @override
  String get signalLost => 'Signal perdu';

  @override
  String get simulatedPosition => 'Position simulée';

  @override
  String get noPosition => 'aucune position';

  @override
  String callName(String name) {
    return 'Appeler $name';
  }

  @override
  String agentAssignedTo(String name, String zone) {
    return '$name est affecté(e) à $zone. L’agent a été prévenu.';
  }

  @override
  String onDutySince(String time) {
    return 'En journée depuis $time';
  }

  @override
  String get signalLostMsg =>
      'Aucune position récente : GPS coupé, application fermée ou réseau absent.';

  @override
  String get simulatedPositionMsg =>
      'Le téléphone signale une position simulée (application de faux GPS).';

  @override
  String get outsideZoneMsg => 'La dernière position est en dehors de sa zone.';

  @override
  String get lastPosition => 'Dernière position';

  @override
  String get batteryWord => 'Batterie';

  @override
  String get seeOnMap => 'Voir sur la carte';

  @override
  String get changeZone => 'Changer de zone';

  @override
  String get newZone => 'Nouvelle zone';

  @override
  String get fullWord => 'Complète';

  @override
  String get unlimitedWord => 'Illimitée';

  @override
  String placesLeftPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '$count place',
    );
    return '$_temp0';
  }

  @override
  String onDutyCount(int count) {
    return '$count en journée';
  }

  @override
  String alertsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alertes',
      one: '$count alerte',
    );
    return '$_temp0';
  }

  @override
  String get seeWholeTeam => 'Voir toute l’équipe';

  @override
  String get mapStyleOptions => 'Style et options de la carte';

  @override
  String get agentsOnDuty => 'Agents en journée';

  @override
  String get noAlertAllGood => 'Aucune alerte : tout va bien.';

  @override
  String get noAgentOnDuty => 'Aucun agent en journée pour le moment.';

  @override
  String get closeWord => 'Fermer';

  @override
  String get hideRoute => 'Masquer le trajet';

  @override
  String get dayRoute => 'Itinéraire du jour';

  @override
  String get startWord => 'Début';

  @override
  String get noneWord => 'Aucune';

  @override
  String get distanceTravelled => 'Distance parcourue';

  @override
  String get pointsRecorded => 'Points enregistrés';

  @override
  String agentWithAlert(String name, String alert) {
    return '$name, $alert';
  }

  @override
  String get zoomIn => 'Zoomer';

  @override
  String get zoomOut => 'Dézoomer';

  @override
  String get immobileWord => 'Immobile';

  @override
  String get lowBattery => 'Batterie faible';

  @override
  String get dayNotStartedAlert => 'Journée pas démarrée';

  @override
  String get securityAlert => 'Alerte sécurité';

  @override
  String get alertWord => 'Alerte';

  @override
  String batteryPercent(String percent) {
    return 'Batterie $percent %';
  }

  @override
  String outsideZoneDist(String dist) {
    return 'Hors zone · $dist';
  }

  @override
  String get notStartedShort => 'Pas démarrée';

  @override
  String get noPositionReceived => 'Aucune position reçue';

  @override
  String lastPositionAtTime(String time) {
    return 'Dernière position à $time';
  }

  @override
  String get webLeftSuffix => ' · version web quittée ou écran éteint';

  @override
  String withinRadiusSince(String radius, String time) {
    return 'Dans un rayon de $radius m depuis $time';
  }

  @override
  String batteryAt(String percent) {
    return 'Batterie à $percent %';
  }

  @override
  String impossibleMove(String km, String seconds) {
    return 'Déplacement impossible : $km km en $seconds s';
  }

  @override
  String get fakeGpsApp => 'Application de fausse position GPS';

  @override
  String outsideZoneUpTo(String zone, String dist) {
    return 'Hors de $zone, jusqu’à $dist';
  }

  @override
  String get hisZoneWord => 'sa zone';

  @override
  String expectedStartAt(String time) {
    return 'Début attendu à $time';
  }

  @override
  String get helpRequest => 'Demande d’aide';

  @override
  String get positionUnavailable => 'position indisponible';

  @override
  String get cancelledByAgent => 'annulée par l’agent';

  @override
  String closedQuote(String note) {
    return 'close : « $note »';
  }

  @override
  String get reclosedWord => 'Refermées';

  @override
  String agentsToWatch(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agents à surveiller',
      one: '$count agent à surveiller',
    );
    return '$_temp0';
  }

  @override
  String takenCareSuffix(int count) {
    return ' · $count pris en charge';
  }

  @override
  String get lastSevenDays => 'Les 7 derniers jours';

  @override
  String get noOpenAlerts => 'Aucune alerte en cours';

  @override
  String get noClosedAlerts => 'Aucune alerte refermée';

  @override
  String get allGoodField => 'Tout va bien sur le terrain.';

  @override
  String get nothingSevenDays => 'Rien sur les 7 derniers jours.';

  @override
  String sinceDuration(String d) {
    return 'Depuis $d';
  }

  @override
  String agentAlertsSemantics(String name, String chips) {
    return '$name : $chips. Ouvrir le détail';
  }

  @override
  String handlingBy(String name, String time) {
    return '$name s’en occupe · $time';
  }

  @override
  String get alertsTakenCare => 'Alertes prises en charge';

  @override
  String get alertClosedInformed => 'Alerte close : l’agent est informé';

  @override
  String handlingSince(String name, String time) {
    return '$name s’en occupe depuis $time';
  }

  @override
  String noteQuoteSuffix(String note) {
    return ' : « $note »';
  }

  @override
  String get whatYouDidOptional => 'Ce que vous avez fait (facultatif)';

  @override
  String get ackNoteHint => 'Ex. Appelé : en rendez-vous client';

  @override
  String get iHandleIt => 'Je m’en occupe';

  @override
  String get seePosition => 'Voir la position';

  @override
  String get closeAlertSafe => 'Clore l’alerte (agent en sécurité)';

  @override
  String get prevDay => 'Jour précédent';

  @override
  String get nextDay => 'Jour suivant';

  @override
  String get notStartedYet => 'Pas encore démarré';

  @override
  String get absentsWord => 'Absents';

  @override
  String get daysWord => 'Journées';

  @override
  String get noAgentInTeam => 'Aucun agent dans votre équipe.';

  @override
  String get agentsOnOrLeft => 'agents en journée ou partis';

  @override
  String get agentsWorked => 'agents ont travaillé';

  @override
  String get timeWorked => 'Temps travaillé';

  @override
  String get formsWord => 'Formulaires';

  @override
  String formsRejectedLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Formulaires · $count rejetés',
      one: 'Formulaires · $count rejeté',
    );
    return '$_temp0';
  }

  @override
  String get zoneExits => 'Sorties de zone';

  @override
  String lateCount(int count) {
    return '$count en retard';
  }

  @override
  String daysNotClosed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count journées non clôturées',
      one: '$count journée non clôturée',
    );
    return '$_temp0';
  }

  @override
  String get noDay => 'Pas de journée';

  @override
  String get inProgressLower => 'en cours';

  @override
  String formsCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count formulaires',
      one: '$count formulaire',
    );
    return '$_temp0';
  }

  @override
  String get lateWord => 'En retard';

  @override
  String get notClosedWord => 'Non clôturée';

  @override
  String zoneExitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sorties de zone',
      one: '$count sortie de zone',
    );
    return '$_temp0';
  }

  @override
  String hoursPercent(String hours, int percent) {
    return '$hours · $percent %';
  }

  @override
  String whatsappName(String name) {
    return 'WhatsApp $name';
  }

  @override
  String messageSentTo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Message envoyé à $count agents',
      one: 'Message envoyé à $count agent',
    );
    return '$_temp0';
  }

  @override
  String get eachAgentNotified =>
      'Chaque agent le reçoit en notification dans l’application.';

  @override
  String get messageWord => 'Message';

  @override
  String get messageHint => 'Ex. Réunion à 17 h au bureau du Plateau.';

  @override
  String wholeTeamCount(int count) {
    return 'Toute l’équipe ($count)';
  }

  @override
  String get chooseWord => 'Choisir';

  @override
  String get sendWord => 'Envoyer';

  @override
  String get requestsTitle => 'Demandes';

  @override
  String zoneChoicesToApprove(int count) {
    return '$count choix de zone à valider';
  }

  @override
  String get allUpToDate =>
      'Tout est à jour.\nLes demandes de vos agents apparaîtront ici.';

  @override
  String zoneApprovedFor(String zone, String agent) {
    return 'Zone $zone validée pour $agent';
  }

  @override
  String get requestRefused => 'Demande refusée';

  @override
  String get expiredWord => 'Expire';

  @override
  String expiresInMin(int minutes) {
    return 'Expire dans $minutes min';
  }

  @override
  String get changeToward => 'Changement vers';

  @override
  String get refuseWord => 'Refuser';

  @override
  String get refuseRequest => 'Refuser la demande';

  @override
  String agentWillChooseOther(String name) {
    return '$name sera prévenu et choisira une autre zone.';
  }

  @override
  String get reasonOptional => 'Motif (facultatif)';

  @override
  String dayXofY(int day, int total) {
    return 'Jour $day sur $total';
  }

  @override
  String get noGainYet => 'Aucun gain pour l’instant';

  @override
  String estimateCaption(String period) {
    return 'Estimation · $period';
  }

  @override
  String get calculatedLive => 'Calculée en direct à partir de votre activité';

  @override
  String get noPayGridYou =>
      'Aucune grille de rémunération ne vous est encore attribuée. Rapprochez-vous de votre responsable.';

  @override
  String get periodDetail => 'Détail de la période';

  @override
  String get estimatedTotal => 'Total estimé';

  @override
  String get finalAmountNote =>
      'Le montant définitif est fixé quand votre structure valide la paie, ajustements compris.';

  @override
  String get validatedPays => 'Paies validées';

  @override
  String get paidOutsideApp =>
      'Votre structure vous paie en dehors de l’application (Mobile Money, banque).';

  @override
  String get noValidatedPay => 'Aucune paie validée pour l’instant';

  @override
  String paidOn(String date) {
    return 'Payée le $date';
  }

  @override
  String get validatedAwaitingPayment => 'Validée, en attente de paiement';

  @override
  String payOf(String period) {
    return 'Paie de $period';
  }

  @override
  String get toPayWord => 'À payer';

  @override
  String get calculatedGains => 'Gains calculés';

  @override
  String get subtotal => 'Sous-total';

  @override
  String get adjustments => 'Ajustements';

  @override
  String get netToPay => 'Net à payer';

  @override
  String get referenceWord => 'Référence';

  @override
  String teamCaption(String period) {
    return 'Équipe · $period';
  }

  @override
  String agentsLiveEstimate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agents · estimation en direct',
      one: '$count agent · estimation en direct',
    );
    return '$_temp0';
  }

  @override
  String agentsNoGrid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count agents n’ont pas de grille de rémunération : signalez-le à l’administrateur.',
      one:
          '$count agent n’a pas de grille de rémunération : signalez-le à l’administrateur.',
    );
    return '$_temp0';
  }

  @override
  String get agentsWord => 'Agents';

  @override
  String get currentPeriodEstimate =>
      'Estimation de la période en cours, mise à jour en direct.';

  @override
  String get noAgentInTeamShort => 'Aucun agent dans votre équipe';

  @override
  String get noGridWord => 'Sans grille';

  @override
  String get estimatedDetail => 'Détail estimé';

  @override
  String payToApprove(String run) {
    return 'Paie de $run · à valider';
  }

  @override
  String get proposeBeforeValidation =>
      'Proposez une prime ou une retenue avant la validation : l’administrateur décide, l’agent est prévenu.';

  @override
  String proposalsPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count propositions en attente',
      one: '$count proposition en attente',
    );
    return '$_temp0';
  }

  @override
  String get adjustedWord => 'ajusté';

  @override
  String get proposeWord => 'Proposer';

  @override
  String get proposalSentAdmin => 'Proposition envoyée à l’administrateur';

  @override
  String get bonusWord => 'Prime';

  @override
  String get deductionWord => 'Retenue';

  @override
  String get amountWord => 'Montant';

  @override
  String get reasonSeenByAgent => 'Motif (vu par l’agent)';

  @override
  String get adjustmentReasonHint => 'Ex. Meilleur résultat de l’équipe';

  @override
  String get proposeBonus => 'Proposer la prime';

  @override
  String get proposeDeduction => 'Proposer la retenue';

  @override
  String get alreadyProposed => 'Déjà proposé';

  @override
  String get approvedWord => 'Approuvé';

  @override
  String get refusedWord => 'Refusé';

  @override
  String get faceIdFingerprint => 'Face ID / empreinte';

  @override
  String get verificationCancelled => 'Vérification annulée ou refusée.';

  @override
  String get appLocked => 'Application verrouillée';

  @override
  String unlockWith(String method) {
    return 'Déverrouiller avec $method';
  }

  @override
  String get fingerprintWord => 'empreinte';

  @override
  String get verificationFailed =>
      'Vérification non aboutie : le déverrouillage n’est pas activé.';

  @override
  String get securityWord => 'Sécurité';

  @override
  String biometricFooter(String method) {
    return 'L’app demande $method à son ouverture et après 2 minutes en arrière-plan. Le code du téléphone reste possible en secours.';
  }

  @override
  String get triggerSafetyAlertQ => 'Déclencher une alerte sécurité ?';

  @override
  String get chiefNotifiedImmediately =>
      'Votre chef et votre structure seront prévenus immédiatement, avec votre position.';

  @override
  String get alertVerb => 'Alerter';

  @override
  String get safetyAlertInProgressOpen => 'Alerte sécurité en cours. Ouvrir';

  @override
  String get alertWaitingNetwork => 'Alerte en attente du réseau';

  @override
  String get safetyAlertInProgress => 'Alerte sécurité en cours';

  @override
  String get notifiesChiefOrg => 'Prévient votre chef et votre structure';

  @override
  String get holdMore => 'Maintenez encore…';

  @override
  String get inDangerHold =>
      'En danger ? Maintenez 2 secondes pour prévenir votre chef et votre structure.';

  @override
  String get sendingAlert => 'Envoi de l’alerte…';

  @override
  String get noNetwork => 'Pas de réseau';

  @override
  String get alertSent => 'Alerte envoyée';

  @override
  String get noAlertInProgress => 'Aucune alerte en cours';

  @override
  String get alertWillSendOnNetwork =>
      'L’alerte partira dès le retour du réseau. Appelez directement si vous le pouvez.';

  @override
  String get chiefNotified => 'Votre chef et votre structure sont prévenus.';

  @override
  String get positionAttached => 'Votre position est jointe à l’alerte.';

  @override
  String get alertClosedOrCancelled => 'Votre alerte a été close ou annulée.';

  @override
  String handlingByName(String name) {
    return '$name s’en occupe';
  }

  @override
  String sentAt(String time) {
    return 'Envoyée à $time';
  }

  @override
  String get positionSent => 'Position transmise';

  @override
  String get positionUnavailableCap => 'Position indisponible';

  @override
  String accuracyMeters(int meters) {
    return 'À $meters m près';
  }

  @override
  String callLeadName(String name) {
    return 'Appeler $name (mon chef)';
  }

  @override
  String get sendMyPosition => 'Envoyer ma position actuelle';

  @override
  String get positionSentMsg => 'Position envoyée';

  @override
  String get cancelAlertQ => 'Annuler l’alerte ?';

  @override
  String get falseAlarmInfo =>
      'Votre chef et votre structure seront informés qu’il s’agit d’une fausse alerte.';

  @override
  String get cancelAlert => 'Annuler l’alerte';

  @override
  String get alertCancelled => 'Alerte annulée';

  @override
  String get falseAlarmCancel => 'Fausse alerte ? Annuler l’alerte';

  @override
  String get backWord => 'Retour';

  @override
  String get goodResume => 'Bonne reprise !';

  @override
  String get pinchToZoom => 'Écartez deux doigts pour zoomer';

  @override
  String get placeWord => 'Quartier, ville';

  @override
  String get approxDistrictHint =>
      'Position approximative : le centre du quartier. Une fois devant le commerce, touchez « Localiser » pour enregistrer sa vraie position.';

  @override
  String get approxCityHint =>
      'Position approximative : le centre de la ville (quartier introuvable sur la carte). Une fois devant le commerce, touchez « Localiser ».';

  @override
  String get directionsToDistrict => 'Itinéraire vers le quartier';

  @override
  String get directionsToCity => 'Itinéraire vers le centre-ville';

  @override
  String approxGroup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points de vente à localiser',
      one: '1 point de vente à localiser',
    );
    return '$_temp0';
  }

  @override
  String get cityWord => 'Ville';

  @override
  String get districtWord => 'Quartier';

  @override
  String purchaseNeedsQuantity(String result, String option, String purchases) {
    return '« $result » indique « $option » : saisissez au moins une quantité dans « $purchases ».';
  }

  @override
  String purchaseNotBought(
    String result,
    String option,
    String purchases,
    String bought,
  ) {
    return '« $result » indique « $option » : laissez les quantités de « $purchases » à 0, ou choisissez « $bought ».';
  }
}
