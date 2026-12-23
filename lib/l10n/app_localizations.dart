import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L
/// returned by `L.of(context)`.
///
/// Applications need to include `L.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L.localizationsDelegates,
///   supportedLocales: L.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L.supportedLocales
/// property.
abstract class L {
  L(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L of(BuildContext context) {
    return Localizations.of<L>(context, L)!;
  }

  static const LocalizationsDelegate<L> delegate = _LDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @language.
  ///
  /// In fr, this message translates to:
  /// **'Langue'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Français ou anglais'**
  String get languageSubtitle;

  /// No description provided for @languageFrench.
  ///
  /// In fr, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @languageEnglish.
  ///
  /// In fr, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @appearance.
  ///
  /// In fr, this message translates to:
  /// **'Apparence'**
  String get appearance;

  /// No description provided for @navDay.
  ///
  /// In fr, this message translates to:
  /// **'Journée'**
  String get navDay;

  /// No description provided for @navMissions.
  ///
  /// In fr, this message translates to:
  /// **'Missions'**
  String get navMissions;

  /// No description provided for @navOutlets.
  ///
  /// In fr, this message translates to:
  /// **'Points de vente'**
  String get navOutlets;

  /// No description provided for @navVan.
  ///
  /// In fr, this message translates to:
  /// **'Camion'**
  String get navVan;

  /// No description provided for @navProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @navTeam.
  ///
  /// In fr, this message translates to:
  /// **'Équipe'**
  String get navTeam;

  /// No description provided for @navMap.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get navMap;

  /// No description provided for @navRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes'**
  String get navRequests;

  /// No description provided for @retry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get retry;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter'**
  String get logout;

  /// No description provided for @offlineSaved.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne · Données enregistrées sur le téléphone'**
  String get offlineSaved;

  /// No description provided for @offlineSince.
  ///
  /// In fr, this message translates to:
  /// **'Hors ligne · Données de votre dernière connexion ({when})'**
  String offlineSince(String when);

  /// No description provided for @whenYesterday.
  ///
  /// In fr, this message translates to:
  /// **'hier à {time}'**
  String whenYesterday(String time);

  /// No description provided for @whenDate.
  ///
  /// In fr, this message translates to:
  /// **'le {date} à {time}'**
  String whenDate(String date, String time);

  /// No description provided for @suspendedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Accès suspendu'**
  String get suspendedTitle;

  /// No description provided for @suspendedBody.
  ///
  /// In fr, this message translates to:
  /// **'L’abonnement de {org} est suspendu. Votre position n’est plus partagée. Contactez votre responsable.'**
  String suspendedBody(String org);

  /// No description provided for @pendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Compte en attente'**
  String get pendingTitle;

  /// No description provided for @pendingTitleRejected.
  ///
  /// In fr, this message translates to:
  /// **'Inscription non retenue'**
  String get pendingTitleRejected;

  /// No description provided for @pendingBody.
  ///
  /// In fr, this message translates to:
  /// **'L’inscription de {org} est en cours de validation par l’éditeur. Vous pourrez accéder à l’application dès qu’elle sera validée.'**
  String pendingBody(String org);

  /// No description provided for @pendingBodyRejected.
  ///
  /// In fr, this message translates to:
  /// **'L’inscription de {org} n’a pas été retenue par l’éditeur.'**
  String pendingBodyRejected(String org);

  /// No description provided for @logoutConfirmTitle.
  ///
  /// In fr, this message translates to:
  /// **'Se déconnecter ?'**
  String get logoutConfirmTitle;

  /// No description provided for @logoutPendingWarning.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{Attention : une donnée n’a pas encore été envoyée et sera perdue. Reconnectez-vous au réseau avant de vous déconnecter.} other{Attention : {count} données n’ont pas encore été envoyées et seront perdues. Reconnectez-vous au réseau avant de vous déconnecter.}}'**
  String logoutPendingWarning(int count);

  /// No description provided for @logoutNormal.
  ///
  /// In fr, this message translates to:
  /// **'Vous devrez saisir à nouveau votre numéro et votre mot de passe.'**
  String get logoutNormal;

  /// No description provided for @photoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Photo de profil'**
  String get photoTitle;

  /// No description provided for @photoTake.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une photo'**
  String get photoTake;

  /// No description provided for @photoGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir dans la galerie'**
  String get photoGallery;

  /// No description provided for @photoRemove.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la photo'**
  String get photoRemove;

  /// No description provided for @photoRemoved.
  ///
  /// In fr, this message translates to:
  /// **'Photo supprimée'**
  String get photoRemoved;

  /// No description provided for @photoUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Photo mise à jour'**
  String get photoUpdated;

  /// No description provided for @photoDenied.
  ///
  /// In fr, this message translates to:
  /// **'Accès à l’appareil photo ou aux photos refusé. Autorisez-le dans les réglages du téléphone.'**
  String get photoDenied;

  /// No description provided for @changePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo de profil'**
  String get changePhoto;

  /// No description provided for @roleTeamLead.
  ///
  /// In fr, this message translates to:
  /// **'Chef d’équipe'**
  String get roleTeamLead;

  /// No description provided for @roleAgent.
  ///
  /// In fr, this message translates to:
  /// **'Agent de terrain'**
  String get roleAgent;

  /// No description provided for @myActivity.
  ///
  /// In fr, this message translates to:
  /// **'Mon activité'**
  String get myActivity;

  /// No description provided for @myWeek.
  ///
  /// In fr, this message translates to:
  /// **'Ma semaine'**
  String get myWeek;

  /// No description provided for @myWeekSub.
  ///
  /// In fr, this message translates to:
  /// **'Heures, objectif et formulaires'**
  String get myWeekSub;

  /// No description provided for @myStats.
  ///
  /// In fr, this message translates to:
  /// **'Mes statistiques'**
  String get myStats;

  /// No description provided for @myStatsSub.
  ///
  /// In fr, this message translates to:
  /// **'Mes formulaires, ventes, ruptures et prix'**
  String get myStatsSub;

  /// No description provided for @myEarnings.
  ///
  /// In fr, this message translates to:
  /// **'Mes gains'**
  String get myEarnings;

  /// No description provided for @teamEarnings.
  ///
  /// In fr, this message translates to:
  /// **'Gains de l’équipe'**
  String get teamEarnings;

  /// No description provided for @security.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get security;

  /// No description provided for @settingsHeader.
  ///
  /// In fr, this message translates to:
  /// **'Réglages'**
  String get settingsHeader;

  /// No description provided for @myAccount.
  ///
  /// In fr, this message translates to:
  /// **'Mon compte'**
  String get myAccount;

  /// No description provided for @myAccountSub.
  ///
  /// In fr, this message translates to:
  /// **'Informations, mot de passe, verrouillage'**
  String get myAccountSub;

  /// No description provided for @notifications.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @help.
  ///
  /// In fr, this message translates to:
  /// **'Aide'**
  String get help;

  /// No description provided for @helpSub.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir l’app, contacter {org}'**
  String helpSub(String org);

  /// No description provided for @themeAuto.
  ///
  /// In fr, this message translates to:
  /// **'Automatique'**
  String get themeAuto;

  /// No description provided for @themeLight.
  ///
  /// In fr, this message translates to:
  /// **'Clair'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get themeDark;

  /// No description provided for @myTeam.
  ///
  /// In fr, this message translates to:
  /// **'Mon équipe'**
  String get myTeam;

  /// No description provided for @teamNoLead.
  ///
  /// In fr, this message translates to:
  /// **'Chef non désigné'**
  String get teamNoLead;

  /// No description provided for @teamLead.
  ///
  /// In fr, this message translates to:
  /// **'Chef : {name}'**
  String teamLead(String name);

  /// No description provided for @myInfo.
  ///
  /// In fr, this message translates to:
  /// **'Mes informations'**
  String get myInfo;

  /// No description provided for @phoneFooter.
  ///
  /// In fr, this message translates to:
  /// **'Votre numéro sert à vous connecter : seule votre structure peut le modifier.'**
  String get phoneFooter;

  /// No description provided for @personalInfo.
  ///
  /// In fr, this message translates to:
  /// **'Informations personnelles'**
  String get personalInfo;

  /// No description provided for @phoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phoneLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get passwordLabel;

  /// No description provided for @privacy.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité'**
  String get privacy;

  /// No description provided for @pauseIncluded.
  ///
  /// In fr, this message translates to:
  /// **', pauses comprises'**
  String get pauseIncluded;

  /// No description provided for @pauseExcluded.
  ///
  /// In fr, this message translates to:
  /// **', sans les pauses'**
  String get pauseExcluded;

  /// No description provided for @privacyFooter.
  ///
  /// In fr, this message translates to:
  /// **'Votre position est partagée avec {org} uniquement pendant votre journée de travail{pause}. Le suivi s’arrête dès que vous terminez la journée.'**
  String privacyFooter(String org, String pause);

  /// No description provided for @locationSharing.
  ///
  /// In fr, this message translates to:
  /// **'Partage de position'**
  String get locationSharing;

  /// No description provided for @onDuty.
  ///
  /// In fr, this message translates to:
  /// **'En journée'**
  String get onDuty;

  /// No description provided for @discoverApp.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir l’app'**
  String get discoverApp;

  /// No description provided for @discoverAppSub.
  ///
  /// In fr, this message translates to:
  /// **'Les écrans principaux en quelques pages'**
  String get discoverAppSub;

  /// No description provided for @myOrg.
  ///
  /// In fr, this message translates to:
  /// **'Ma structure'**
  String get myOrg;

  /// No description provided for @callOrg.
  ///
  /// In fr, this message translates to:
  /// **'Appeler la structure'**
  String get callOrg;

  /// No description provided for @notificationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @noNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notification'**
  String get noNotifications;

  /// No description provided for @fieldRequired.
  ///
  /// In fr, this message translates to:
  /// **'Champ obligatoire'**
  String get fieldRequired;

  /// No description provided for @accountInfoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get accountInfoTitle;

  /// No description provided for @identity.
  ///
  /// In fr, this message translates to:
  /// **'Identité'**
  String get identity;

  /// No description provided for @accountNameFooter.
  ///
  /// In fr, this message translates to:
  /// **'Votre nom apparaît auprès de votre responsable et de votre structure.'**
  String get accountNameFooter;

  /// No description provided for @firstName.
  ///
  /// In fr, this message translates to:
  /// **'Prénom'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get lastName;

  /// No description provided for @contactHeader.
  ///
  /// In fr, this message translates to:
  /// **'Contact'**
  String get contactHeader;

  /// No description provided for @emailLabel.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Email invalide'**
  String get emailInvalid;

  /// No description provided for @profileUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Profil mis à jour'**
  String get profileUpdated;

  /// No description provided for @passwordChanged.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe modifié. Vos autres appareils ont été déconnectés.'**
  String get passwordChanged;

  /// No description provided for @currentPasswordWrong.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe actuel incorrect'**
  String get currentPasswordWrong;

  /// No description provided for @currentPasswordHeader.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe actuel'**
  String get currentPasswordHeader;

  /// No description provided for @currentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Actuel'**
  String get currentLabel;

  /// No description provided for @enterCurrentPassword.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre mot de passe actuel'**
  String get enterCurrentPassword;

  /// No description provided for @newPasswordHeader.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPasswordHeader;

  /// No description provided for @newLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau'**
  String get newLabel;

  /// No description provided for @passwordMinChars.
  ///
  /// In fr, this message translates to:
  /// **'{count} caractères minimum'**
  String passwordMinChars(int count);

  /// No description provided for @passwordChooseDifferent.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez un mot de passe différent'**
  String get passwordChooseDifferent;

  /// No description provided for @confirmLabel.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmLabel;

  /// No description provided for @passwordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux saisies sont différentes'**
  String get passwordMismatch;

  /// No description provided for @ruleDifferent.
  ///
  /// In fr, this message translates to:
  /// **'Différent du mot de passe actuel'**
  String get ruleDifferent;

  /// No description provided for @ruleMatch.
  ///
  /// In fr, this message translates to:
  /// **'Les deux saisies sont identiques'**
  String get ruleMatch;

  /// No description provided for @passwordLogoutNote.
  ///
  /// In fr, this message translates to:
  /// **'Vos autres appareils seront déconnectés. Vous restez connecté sur celui-ci.'**
  String get passwordLogoutNote;

  /// No description provided for @teamWarnNoGroup.
  ///
  /// In fr, this message translates to:
  /// **'Vous n’êtes rattaché à aucun groupe : vos zones et les missions de votre groupe apparaîtront dès que votre structure vous y aura ajouté.'**
  String get teamWarnNoGroup;

  /// No description provided for @teamWarnGroupNoZone.
  ///
  /// In fr, this message translates to:
  /// **'Votre groupe n’a pas encore de zone. Contactez votre chef d’équipe.'**
  String get teamWarnGroupNoZone;

  /// No description provided for @teamWarnNoZone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune zone ne vous est encore ouverte. Contactez votre chef d’équipe.'**
  String get teamWarnNoZone;

  /// No description provided for @callContact.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name}'**
  String callContact(String name);

  /// No description provided for @whatsappContact.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp {name}'**
  String whatsappContact(String name);

  /// No description provided for @loadingShort.
  ///
  /// In fr, this message translates to:
  /// **'Chargement…'**
  String get loadingShort;

  /// No description provided for @teamOffline.
  ///
  /// In fr, this message translates to:
  /// **'Équipe indisponible hors connexion'**
  String get teamOffline;

  /// No description provided for @groupLabel.
  ///
  /// In fr, this message translates to:
  /// **'Groupe'**
  String get groupLabel;

  /// No description provided for @noneMasc.
  ///
  /// In fr, this message translates to:
  /// **'Aucun'**
  String get noneMasc;

  /// No description provided for @membersCount.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} agent} other{{count} agents}}'**
  String membersCount(int count);

  /// No description provided for @notAssigned.
  ///
  /// In fr, this message translates to:
  /// **'Non désigné'**
  String get notAssigned;

  /// No description provided for @myZones.
  ///
  /// In fr, this message translates to:
  /// **'Mes zones'**
  String get myZones;

  /// No description provided for @myZone.
  ///
  /// In fr, this message translates to:
  /// **'Ma zone'**
  String get myZone;

  /// No description provided for @noneFem.
  ///
  /// In fr, this message translates to:
  /// **'Aucune'**
  String get noneFem;

  /// No description provided for @myGroup.
  ///
  /// In fr, this message translates to:
  /// **'Mon groupe'**
  String get myGroup;

  /// No description provided for @myLead.
  ///
  /// In fr, this message translates to:
  /// **'Mon chef d’équipe'**
  String get myLead;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour nécessaire'**
  String get updateRequiredTitle;

  /// No description provided for @updateUnsupportedPlain.
  ///
  /// In fr, this message translates to:
  /// **'Cette version de l’application ({current}) n’est plus prise en charge.'**
  String updateUnsupportedPlain(String current);

  /// No description provided for @updateUnsupportedWithVersion.
  ///
  /// In fr, this message translates to:
  /// **'Cette version de l’application ({current}) n’est plus prise en charge : installez la version {version} ou plus récente.'**
  String updateUnsupportedWithVersion(String current, String version);

  /// No description provided for @updateOfflineData.
  ///
  /// In fr, this message translates to:
  /// **'Vos journées et formulaires enregistrés sur le téléphone seront envoyés après la mise à jour.'**
  String get updateOfflineData;

  /// No description provided for @updateDownload.
  ///
  /// In fr, this message translates to:
  /// **'Télécharger la mise à jour'**
  String get updateDownload;

  /// No description provided for @updateAskLink.
  ///
  /// In fr, this message translates to:
  /// **'Demandez le lien de la nouvelle version à votre structure.'**
  String get updateAskLink;

  /// No description provided for @updateAvailableShort.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle version {version} disponible.'**
  String updateAvailableShort(String version);

  /// No description provided for @updateNow.
  ///
  /// In fr, this message translates to:
  /// **'Mettre à jour'**
  String get updateNow;

  /// No description provided for @updateWhatsNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveautés'**
  String get updateWhatsNew;

  /// No description provided for @updateNewVersion.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle version {version}'**
  String updateNewVersion(String version);

  /// No description provided for @updateRecommended.
  ///
  /// In fr, this message translates to:
  /// **'Une mise à jour recommandée est disponible. Installez-la dès que possible.'**
  String get updateRecommended;

  /// No description provided for @updateNewAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Une nouvelle version de l’application est disponible.'**
  String get updateNewAvailable;

  /// No description provided for @later.
  ///
  /// In fr, this message translates to:
  /// **'Plus tard'**
  String get later;

  /// No description provided for @pushGiveRejectReason.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez le motif du refus.'**
  String get pushGiveRejectReason;

  /// No description provided for @pushZoneApproved.
  ///
  /// In fr, this message translates to:
  /// **'Demande de zone approuvée.'**
  String get pushZoneApproved;

  /// No description provided for @pushStayInformed.
  ///
  /// In fr, this message translates to:
  /// **'Restez informé'**
  String get pushStayInformed;

  /// No description provided for @pushPointRequests.
  ///
  /// In fr, this message translates to:
  /// **'Les demandes de zone de votre équipe, à approuver directement depuis la notification.'**
  String get pushPointRequests;

  /// No description provided for @pushPointAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Les alertes : retard, sortie de zone, GPS coupé.'**
  String get pushPointAlerts;

  /// No description provided for @pushPointAnswers.
  ///
  /// In fr, this message translates to:
  /// **'La réponse à vos demandes de zone.'**
  String get pushPointAnswers;

  /// No description provided for @pushPointMissions.
  ///
  /// In fr, this message translates to:
  /// **'Les nouvelles missions et les formulaires à corriger.'**
  String get pushPointMissions;

  /// No description provided for @pushPointMessages.
  ///
  /// In fr, this message translates to:
  /// **'Les messages et les paiements, même application fermée.'**
  String get pushPointMessages;

  /// No description provided for @pushEnable.
  ///
  /// In fr, this message translates to:
  /// **'Activer les notifications'**
  String get pushEnable;

  /// No description provided for @openSettings.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir les réglages'**
  String get openSettings;

  /// No description provided for @understood.
  ///
  /// In fr, this message translates to:
  /// **'J’ai compris'**
  String get understood;

  /// No description provided for @see.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get see;

  /// No description provided for @daysPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} jour} other{{count} jours}}'**
  String daysPlural(int count);

  /// No description provided for @formsPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} formulaire} other{{count} formulaires}}'**
  String formsPlural(int count);

  /// No description provided for @formsSentPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} formulaire envoyé} other{{count} formulaires envoyés}}'**
  String formsSentPlural(int count);

  /// No description provided for @rejectedPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} rejeté} other{{count} rejetés}}'**
  String rejectedPlural(int count);

  /// No description provided for @locBlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Position bloquée par le navigateur'**
  String get locBlockedTitle;

  /// No description provided for @locBlockedWebMsg.
  ///
  /// In fr, this message translates to:
  /// **'Autorisez la position pour ce site : touchez le cadenas à gauche de l’adresse, puis « Position » → Autoriser. Rechargez ensuite la page.'**
  String get locBlockedWebMsg;

  /// No description provided for @locEnableTitle.
  ///
  /// In fr, this message translates to:
  /// **'Activez la localisation'**
  String get locEnableTitle;

  /// No description provided for @locServiceDisabledMsg.
  ///
  /// In fr, this message translates to:
  /// **'La localisation du téléphone est désactivée. Activez-la pour démarrer votre journée.'**
  String get locServiceDisabledMsg;

  /// No description provided for @locDeniedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Autorisation refusée'**
  String get locDeniedTitle;

  /// No description provided for @locDeniedMsg.
  ///
  /// In fr, this message translates to:
  /// **'Autorisez l’accès à la position dans les réglages de l’application pour démarrer votre journée.'**
  String get locDeniedMsg;

  /// No description provided for @locShareTitle.
  ///
  /// In fr, this message translates to:
  /// **'Partage de votre position'**
  String get locShareTitle;

  /// No description provided for @locShareWithPause.
  ///
  /// In fr, this message translates to:
  /// **'Votre position est partagée avec {structure} uniquement pendant votre journée, pauses comprises.'**
  String locShareWithPause(String structure);

  /// No description provided for @locShareNoPause.
  ///
  /// In fr, this message translates to:
  /// **'Votre position est partagée avec {structure} uniquement pendant votre journée, hors pauses.'**
  String locShareNoPause(String structure);

  /// No description provided for @locTrackingStops.
  ///
  /// In fr, this message translates to:
  /// **'Le suivi s’arrête dès que vous terminez votre journée.'**
  String get locTrackingStops;

  /// No description provided for @locWebNote.
  ///
  /// In fr, this message translates to:
  /// **'Version web : la position n’est partagée que tant que cette page reste ouverte et l’écran allumé. Pour le suivi écran éteint, utilisez l’app mobile.'**
  String get locWebNote;

  /// No description provided for @locNotifNote.
  ///
  /// In fr, this message translates to:
  /// **'Une notification reste visible tant que le suivi est actif.'**
  String get locNotifNote;

  /// No description provided for @locAllowContinue.
  ///
  /// In fr, this message translates to:
  /// **'Autoriser et continuer'**
  String get locAllowContinue;

  /// No description provided for @zoneConfirmed.
  ///
  /// In fr, this message translates to:
  /// **'Zone {name} confirmée'**
  String zoneConfirmed(String name);

  /// No description provided for @zoneRequestSent.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée : votre responsable doit valider la zone {name}'**
  String zoneRequestSent(String name);

  /// No description provided for @zoneWhereToday.
  ///
  /// In fr, this message translates to:
  /// **'Où travaillez-vous aujourd’hui ?'**
  String get zoneWhereToday;

  /// No description provided for @zoneChooseWithPlaces.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez une zone qui a encore des places.'**
  String get zoneChooseWithPlaces;

  /// No description provided for @zoneNoGroup.
  ///
  /// In fr, this message translates to:
  /// **'Vous n’êtes rattaché à aucun groupe. Contactez votre responsable pour obtenir des zones.'**
  String get zoneNoGroup;

  /// No description provided for @zoneNoneAssigned.
  ///
  /// In fr, this message translates to:
  /// **'Aucune zone ne vous est attribuée pour le moment.'**
  String get zoneNoneAssigned;

  /// No description provided for @zonePlacesUnlimited.
  ///
  /// In fr, this message translates to:
  /// **'Places illimitées'**
  String get zonePlacesUnlimited;

  /// No description provided for @zoneFull.
  ///
  /// In fr, this message translates to:
  /// **'Complète'**
  String get zoneFull;

  /// No description provided for @zonePlacesLeft.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} place libre sur {capacity}} other{{count} places libres sur {capacity}}}'**
  String zonePlacesLeft(int count, int capacity);

  /// No description provided for @zoneSemCurrent.
  ///
  /// In fr, this message translates to:
  /// **', votre zone actuelle'**
  String get zoneSemCurrent;

  /// No description provided for @zoneValidationPossible.
  ///
  /// In fr, this message translates to:
  /// **' · validation possible'**
  String get zoneValidationPossible;

  /// No description provided for @zoneNoMission.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission dans cette zone'**
  String get zoneNoMission;

  /// No description provided for @goalManual.
  ///
  /// In fr, this message translates to:
  /// **'Validation par votre chef'**
  String get goalManual;

  /// No description provided for @goalTotal.
  ///
  /// In fr, this message translates to:
  /// **'{value} au total'**
  String goalTotal(String value);

  /// No description provided for @goalForms.
  ///
  /// In fr, this message translates to:
  /// **'{value} formulaires'**
  String goalForms(String value);

  /// No description provided for @objective.
  ///
  /// In fr, this message translates to:
  /// **'Objectif'**
  String get objective;

  /// No description provided for @toReach.
  ///
  /// In fr, this message translates to:
  /// **'À atteindre'**
  String get toReach;

  /// No description provided for @progress.
  ///
  /// In fr, this message translates to:
  /// **'Progression'**
  String get progress;

  /// No description provided for @progressValue.
  ///
  /// In fr, this message translates to:
  /// **'{current} sur {target} · {percent} %'**
  String progressValue(String current, String target, String percent);

  /// No description provided for @dueDate.
  ///
  /// In fr, this message translates to:
  /// **'Échéance'**
  String get dueDate;

  /// No description provided for @formToFill.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire à remplir'**
  String get formToFill;

  /// No description provided for @zoneStartHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez cette zone puis démarrez votre journée pour envoyer vos formulaires.'**
  String get zoneStartHint;

  /// No description provided for @outsideZoneSince.
  ///
  /// In fr, this message translates to:
  /// **'Hors de {zone} depuis {since}'**
  String outsideZoneSince(String zone, String since);

  /// No description provided for @outsideZoneDistance.
  ///
  /// In fr, this message translates to:
  /// **', à {meters}'**
  String outsideZoneDistance(String meters);

  /// No description provided for @leadWarnedYes.
  ///
  /// In fr, this message translates to:
  /// **'Votre responsable a été prévenu.'**
  String get leadWarnedYes;

  /// No description provided for @leadWarnedNo.
  ///
  /// In fr, this message translates to:
  /// **'Votre responsable sera prévenu au-delà de {minutes} min.'**
  String leadWarnedNo(int minutes);

  /// No description provided for @positionWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Position en attente'**
  String get positionWaiting;

  /// No description provided for @outsideSince.
  ///
  /// In fr, this message translates to:
  /// **'Hors zone depuis {since}'**
  String outsideSince(String since);

  /// No description provided for @inYourZone.
  ///
  /// In fr, this message translates to:
  /// **'Dans votre zone'**
  String get inYourZone;

  /// No description provided for @zoneCardSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Ma zone, {zone} : {label}. Ouvrir la carte'**
  String zoneCardSemantics(String zone, String label);

  /// No description provided for @noZoneToday.
  ///
  /// In fr, this message translates to:
  /// **'Aucune zone pour aujourd’hui'**
  String get noZoneToday;

  /// No description provided for @recenter.
  ///
  /// In fr, this message translates to:
  /// **'Recentrer'**
  String get recenter;

  /// No description provided for @mapStyle.
  ///
  /// In fr, this message translates to:
  /// **'Style de la carte'**
  String get mapStyle;

  /// No description provided for @weekShortcutSummary.
  ///
  /// In fr, this message translates to:
  /// **'{hours} · {days} · {forms}'**
  String weekShortcutSummary(String hours, String days, String forms);

  /// No description provided for @weekPrevious.
  ///
  /// In fr, this message translates to:
  /// **'Semaine précédente'**
  String get weekPrevious;

  /// No description provided for @weekNext.
  ///
  /// In fr, this message translates to:
  /// **'Semaine suivante'**
  String get weekNext;

  /// No description provided for @thisWeek.
  ///
  /// In fr, this message translates to:
  /// **'Cette semaine'**
  String get thisWeek;

  /// No description provided for @weekWorkedTime.
  ///
  /// In fr, this message translates to:
  /// **'TEMPS TRAVAILLÉ'**
  String get weekWorkedTime;

  /// No description provided for @weekNoDay.
  ///
  /// In fr, this message translates to:
  /// **'aucune journée'**
  String get weekNoDay;

  /// No description provided for @weekOfTarget.
  ///
  /// In fr, this message translates to:
  /// **'sur {hours} visées'**
  String weekOfTarget(String hours);

  /// No description provided for @weekObjectivePct.
  ///
  /// In fr, this message translates to:
  /// **'{days,plural, one{{percent} % de l’objectif de votre {days} jour travaillé ({perDay} par jour)} other{{percent} % de l’objectif de vos {days} jours travaillés ({perDay} par jour)}}'**
  String weekObjectivePct(int percent, int days, String perDay);

  /// No description provided for @daysLabel.
  ///
  /// In fr, this message translates to:
  /// **'Jours'**
  String get daysLabel;

  /// No description provided for @workedHint.
  ///
  /// In fr, this message translates to:
  /// **'travaillés'**
  String get workedHint;

  /// No description provided for @formsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Formulaires'**
  String get formsLabel;

  /// No description provided for @sentHint.
  ///
  /// In fr, this message translates to:
  /// **'envoyés'**
  String get sentHint;

  /// No description provided for @averageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Moyenne'**
  String get averageLabel;

  /// No description provided for @perDayHint.
  ///
  /// In fr, this message translates to:
  /// **'par jour'**
  String get perDayHint;

  /// No description provided for @weekMissionsHeader.
  ///
  /// In fr, this message translates to:
  /// **'Mes missions de la semaine'**
  String get weekMissionsHeader;

  /// No description provided for @dayByDay.
  ///
  /// In fr, this message translates to:
  /// **'Jour par jour'**
  String get dayByDay;

  /// No description provided for @weekSameAsPrevious.
  ///
  /// In fr, this message translates to:
  /// **'Autant que la semaine précédente'**
  String get weekSameAsPrevious;

  /// No description provided for @weekVsPrevious.
  ///
  /// In fr, this message translates to:
  /// **'{delta} par rapport à la semaine précédente'**
  String weekVsPrevious(String delta);

  /// No description provided for @weekHoursSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Heures par jour : {list}'**
  String weekHoursSemantics(String list);

  /// No description provided for @hoursPerDay.
  ///
  /// In fr, this message translates to:
  /// **'Heures par jour'**
  String get hoursPerDay;

  /// No description provided for @objectiveHours.
  ///
  /// In fr, this message translates to:
  /// **'Objectif {hours}'**
  String objectiveHours(String hours);

  /// No description provided for @myDay.
  ///
  /// In fr, this message translates to:
  /// **'Ma journée'**
  String get myDay;

  /// No description provided for @trackingInterrupted.
  ///
  /// In fr, this message translates to:
  /// **'Suivi interrompu pendant {duration} (page quittée ou écran éteint). Il a repris.'**
  String trackingInterrupted(String duration);

  /// No description provided for @startNeedLocation.
  ///
  /// In fr, this message translates to:
  /// **'L’accès à la position est nécessaire pour démarrer la journée.'**
  String get startNeedLocation;

  /// No description provided for @dayResumed.
  ///
  /// In fr, this message translates to:
  /// **'Journée reprise : votre temps continue.'**
  String get dayResumed;

  /// No description provided for @dayStarted.
  ///
  /// In fr, this message translates to:
  /// **'Journée démarrée. Bon courage !'**
  String get dayStarted;

  /// No description provided for @endDayTitle.
  ///
  /// In fr, this message translates to:
  /// **'Terminer la journée ?'**
  String get endDayTitle;

  /// No description provided for @endDayMessage.
  ///
  /// In fr, this message translates to:
  /// **'Le partage de votre position s’arrête et votre place dans la zone est libérée.'**
  String get endDayMessage;

  /// No description provided for @endDayConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Terminer ma journée'**
  String get endDayConfirm;

  /// No description provided for @dayEnded.
  ///
  /// In fr, this message translates to:
  /// **'Journée terminée. Merci !'**
  String get dayEnded;

  /// No description provided for @pauseStarted.
  ///
  /// In fr, this message translates to:
  /// **'Pause commencée'**
  String get pauseStarted;

  /// No description provided for @resumeGood.
  ///
  /// In fr, this message translates to:
  /// **'Bonne reprise !'**
  String get resumeGood;

  /// No description provided for @dayActive.
  ///
  /// In fr, this message translates to:
  /// **'Journée en cours'**
  String get dayActive;

  /// No description provided for @dayPaused.
  ///
  /// In fr, this message translates to:
  /// **'En pause'**
  String get dayPaused;

  /// No description provided for @dayInterrupted.
  ///
  /// In fr, this message translates to:
  /// **'Journée interrompue'**
  String get dayInterrupted;

  /// No description provided for @dayNotStarted.
  ///
  /// In fr, this message translates to:
  /// **'Journée non démarrée'**
  String get dayNotStarted;

  /// No description provided for @dayReadyToStart.
  ///
  /// In fr, this message translates to:
  /// **'Prêt à démarrer'**
  String get dayReadyToStart;

  /// No description provided for @workedSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Temps travaillé : {worked} sur {target}'**
  String workedSemantics(String worked, String target);

  /// No description provided for @ofTarget.
  ///
  /// In fr, this message translates to:
  /// **'sur {target}'**
  String ofTarget(String target);

  /// No description provided for @alreadyWorkedToday.
  ///
  /// In fr, this message translates to:
  /// **'Déjà travaillé aujourd’hui'**
  String get alreadyWorkedToday;

  /// No description provided for @endedAtResumeZone.
  ///
  /// In fr, this message translates to:
  /// **'Terminée à {time}. Choisissez votre zone pour la reprendre.'**
  String endedAtResumeZone(String time);

  /// No description provided for @endedAtNoCount.
  ///
  /// In fr, this message translates to:
  /// **'Terminée à {time}. La coupure ne compte pas.'**
  String endedAtNoCount(String time);

  /// No description provided for @dayObjective.
  ///
  /// In fr, this message translates to:
  /// **'Objectif du jour'**
  String get dayObjective;

  /// No description provided for @fieldTime.
  ///
  /// In fr, this message translates to:
  /// **'{target} de terrain'**
  String fieldTime(String target);

  /// No description provided for @chooseZoneToStart.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez votre zone pour commencer.'**
  String get chooseZoneToStart;

  /// No description provided for @startWhenInZone.
  ///
  /// In fr, this message translates to:
  /// **'Démarrez en arrivant dans votre zone.'**
  String get startWhenInZone;

  /// No description provided for @metricStart.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get metricStart;

  /// No description provided for @metricPauses.
  ///
  /// In fr, this message translates to:
  /// **'Pauses'**
  String get metricPauses;

  /// No description provided for @metricRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Restant'**
  String get metricRemaining;

  /// No description provided for @gpsOffTitle.
  ///
  /// In fr, this message translates to:
  /// **'Position non partagée'**
  String get gpsOffTitle;

  /// No description provided for @gpsUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'GPS indisponible'**
  String get gpsUnavailable;

  /// No description provided for @toCheck.
  ///
  /// In fr, this message translates to:
  /// **'À vérifier'**
  String get toCheck;

  /// No description provided for @batterySaver.
  ///
  /// In fr, this message translates to:
  /// **'Économie de batterie'**
  String get batterySaver;

  /// No description provided for @trackingLight.
  ///
  /// In fr, this message translates to:
  /// **'Suivi allégé · {pct} %'**
  String trackingLight(int pct);

  /// No description provided for @positionShared.
  ///
  /// In fr, this message translates to:
  /// **'Position partagée'**
  String get positionShared;

  /// No description provided for @searching.
  ///
  /// In fr, this message translates to:
  /// **'Recherche…'**
  String get searching;

  /// No description provided for @offline.
  ///
  /// In fr, this message translates to:
  /// **'Hors connexion'**
  String get offline;

  /// No description provided for @pendingWaiting.
  ///
  /// In fr, this message translates to:
  /// **'{count} en attente'**
  String pendingWaiting(int count);

  /// No description provided for @dataKept.
  ///
  /// In fr, this message translates to:
  /// **'Données gardées'**
  String get dataKept;

  /// No description provided for @sending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi en cours'**
  String get sending;

  /// No description provided for @dataSent.
  ///
  /// In fr, this message translates to:
  /// **'Données envoyées'**
  String get dataSent;

  /// No description provided for @upToDate.
  ///
  /// In fr, this message translates to:
  /// **'À jour'**
  String get upToDate;

  /// No description provided for @trackingHeader.
  ///
  /// In fr, this message translates to:
  /// **'Suivi'**
  String get trackingHeader;

  /// No description provided for @webTrackingFooter.
  ///
  /// In fr, this message translates to:
  /// **'Version web : gardez cette page ouverte et l’écran allumé pendant votre journée. Pour le suivi écran éteint, utilisez l’app mobile.'**
  String get webTrackingFooter;

  /// No description provided for @zoneOfDay.
  ///
  /// In fr, this message translates to:
  /// **'Zone du jour'**
  String get zoneOfDay;

  /// No description provided for @yourZone.
  ///
  /// In fr, this message translates to:
  /// **'votre zone'**
  String get yourZone;

  /// No description provided for @keepZonePending.
  ///
  /// In fr, this message translates to:
  /// **'Vous gardez {zone} en attendant la réponse de votre responsable.'**
  String keepZonePending(String zone);

  /// No description provided for @managerNotifiedDecision.
  ///
  /// In fr, this message translates to:
  /// **'Votre responsable a été prévenu. La décision s’affichera ici.'**
  String get managerNotifiedDecision;

  /// No description provided for @zoneRequested.
  ///
  /// In fr, this message translates to:
  /// **'Zone demandée'**
  String get zoneRequested;

  /// No description provided for @zoneWord.
  ///
  /// In fr, this message translates to:
  /// **'Zone'**
  String get zoneWord;

  /// No description provided for @awaitingApproval.
  ///
  /// In fr, this message translates to:
  /// **'En attente de validation'**
  String get awaitingApproval;

  /// No description provided for @change.
  ///
  /// In fr, this message translates to:
  /// **'Changer'**
  String get change;

  /// No description provided for @cancelRequest.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la demande'**
  String get cancelRequest;

  /// No description provided for @messageLabel.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get messageLabel;

  /// No description provided for @closeMessage.
  ///
  /// In fr, this message translates to:
  /// **'Fermer le message'**
  String get closeMessage;

  /// No description provided for @pause.
  ///
  /// In fr, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @endLabel.
  ///
  /// In fr, this message translates to:
  /// **'Terminer'**
  String get endLabel;

  /// No description provided for @resumeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get resumeLabel;

  /// No description provided for @approvalPending.
  ///
  /// In fr, this message translates to:
  /// **'Validation en attente'**
  String get approvalPending;

  /// No description provided for @chooseMyZone.
  ///
  /// In fr, this message translates to:
  /// **'Choisir ma zone'**
  String get chooseMyZone;

  /// No description provided for @mobileOnlyNote.
  ///
  /// In fr, this message translates to:
  /// **'Votre structure demande un suivi continu, même écran éteint : démarrez votre journée depuis l’app mobile PerformX.'**
  String get mobileOnlyNote;

  /// No description provided for @startOnMobile.
  ///
  /// In fr, this message translates to:
  /// **'Journée à démarrer sur l’app mobile'**
  String get startOnMobile;

  /// No description provided for @resumeMyDay.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre ma journée'**
  String get resumeMyDay;

  /// No description provided for @startMyDay.
  ///
  /// In fr, this message translates to:
  /// **'Démarrer ma journée'**
  String get startMyDay;

  /// No description provided for @measureStock.
  ///
  /// In fr, this message translates to:
  /// **'Stock'**
  String get measureStock;

  /// No description provided for @measurePrice.
  ///
  /// In fr, this message translates to:
  /// **'Prix de vente'**
  String get measurePrice;

  /// No description provided for @measureSold.
  ///
  /// In fr, this message translates to:
  /// **'Vendu'**
  String get measureSold;

  /// No description provided for @measureLosses.
  ///
  /// In fr, this message translates to:
  /// **'Pertes'**
  String get measureLosses;

  /// No description provided for @measureOrdered.
  ///
  /// In fr, this message translates to:
  /// **'Commandé'**
  String get measureOrdered;

  /// No description provided for @fieldYes.
  ///
  /// In fr, this message translates to:
  /// **'Oui'**
  String get fieldYes;

  /// No description provided for @fieldNo.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get fieldNo;

  /// No description provided for @photoAttached.
  ///
  /// In fr, this message translates to:
  /// **'Photo jointe'**
  String get photoAttached;

  /// No description provided for @productsReadCount.
  ///
  /// In fr, this message translates to:
  /// **'{n,plural, one{{n} produit relevé} other{{n} produits relevés}}'**
  String productsReadCount(int n);

  /// No description provided for @rupturesSuffix.
  ///
  /// In fr, this message translates to:
  /// **' · {n,plural, one{{n} rupture} other{{n} ruptures}}'**
  String rupturesSuffix(int n);

  /// No description provided for @readingsDone.
  ///
  /// In fr, this message translates to:
  /// **'{done,plural, one{{done}/{total} relevé} other{{done}/{total} relevés}}'**
  String readingsDone(int done, int total);

  /// No description provided for @readAtLeastOne.
  ///
  /// In fr, this message translates to:
  /// **'Relevez au moins un produit'**
  String get readAtLeastOne;

  /// No description provided for @noProductToRead.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit à relever : le catalogue est vide.'**
  String get noProductToRead;

  /// No description provided for @searchProduct.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un produit'**
  String get searchProduct;

  /// No description provided for @competitor.
  ///
  /// In fr, this message translates to:
  /// **'Concurrent'**
  String get competitor;

  /// No description provided for @competitorTag.
  ///
  /// In fr, this message translates to:
  /// **'concurrent'**
  String get competitorTag;

  /// No description provided for @aiSuggested.
  ///
  /// In fr, this message translates to:
  /// **'Proposé par l’IA, à vérifier'**
  String get aiSuggested;

  /// No description provided for @present.
  ///
  /// In fr, this message translates to:
  /// **'Présent'**
  String get present;

  /// No description provided for @outOfStock.
  ///
  /// In fr, this message translates to:
  /// **'Rupture'**
  String get outOfStock;

  /// No description provided for @outOfStockLong.
  ///
  /// In fr, this message translates to:
  /// **'En rupture'**
  String get outOfStockLong;

  /// No description provided for @byPackaging.
  ///
  /// In fr, this message translates to:
  /// **'En {name}s'**
  String byPackaging(String name);

  /// No description provided for @oneUnitLess.
  ///
  /// In fr, this message translates to:
  /// **'Une {unit} de moins'**
  String oneUnitLess(String unit);

  /// No description provided for @oneUnitMore.
  ///
  /// In fr, this message translates to:
  /// **'Une {unit} de plus'**
  String oneUnitMore(String unit);

  /// No description provided for @answers.
  ///
  /// In fr, this message translates to:
  /// **'Réponses'**
  String get answers;

  /// No description provided for @noPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Pas de photo.'**
  String get noPhoto;

  /// No description provided for @productFallback.
  ///
  /// In fr, this message translates to:
  /// **'Produit'**
  String get productFallback;

  /// No description provided for @unitFallback.
  ///
  /// In fr, this message translates to:
  /// **'Unité'**
  String get unitFallback;

  /// No description provided for @noProductRead.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit relevé.'**
  String get noProductRead;

  /// No description provided for @newMission.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle mission'**
  String get newMission;

  /// No description provided for @missionsInProgress.
  ///
  /// In fr, this message translates to:
  /// **'{count} en cours'**
  String missionsInProgress(int count);

  /// No description provided for @segmentOpen.
  ///
  /// In fr, this message translates to:
  /// **'En cours ({count})'**
  String segmentOpen(int count);

  /// No description provided for @segmentDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminées ({count})'**
  String segmentDone(int count);

  /// No description provided for @noMissionInFilter.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission dans ce filtre.'**
  String get noMissionInFilter;

  /// No description provided for @noMissionDone.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission terminée.'**
  String get noMissionDone;

  /// No description provided for @noMissionOpen.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission en cours.\nVos missions apparaîtront ici.'**
  String get noMissionOpen;

  /// No description provided for @statusTodo.
  ///
  /// In fr, this message translates to:
  /// **'À faire'**
  String get statusTodo;

  /// No description provided for @statusInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get statusInProgress;

  /// No description provided for @statusAchieved.
  ///
  /// In fr, this message translates to:
  /// **'Atteint'**
  String get statusAchieved;

  /// No description provided for @statusFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échouée'**
  String get statusFailed;

  /// No description provided for @inMyZone.
  ///
  /// In fr, this message translates to:
  /// **'Dans ma zone'**
  String get inMyZone;

  /// No description provided for @toDoIn.
  ///
  /// In fr, this message translates to:
  /// **'À faire à {zone}'**
  String toDoIn(String zone);

  /// No description provided for @noMissionInZoneToday.
  ///
  /// In fr, this message translates to:
  /// **'Aucune mission dans votre zone aujourd’hui'**
  String get noMissionInZoneToday;

  /// No description provided for @otherZones.
  ///
  /// In fr, this message translates to:
  /// **'Autres zones'**
  String get otherZones;

  /// No description provided for @toDoInLow.
  ///
  /// In fr, this message translates to:
  /// **'à faire à {zones}'**
  String toDoInLow(String zones);

  /// No description provided for @deactivated.
  ///
  /// In fr, this message translates to:
  /// **'Désactivée'**
  String get deactivated;

  /// No description provided for @personal.
  ///
  /// In fr, this message translates to:
  /// **'Personnelle'**
  String get personal;

  /// No description provided for @managerApproval.
  ///
  /// In fr, this message translates to:
  /// **'Validation du responsable'**
  String get managerApproval;

  /// No description provided for @xOfY.
  ///
  /// In fr, this message translates to:
  /// **'{current} sur {target}'**
  String xOfY(String current, String target);

  /// No description provided for @beforeDate.
  ///
  /// In fr, this message translates to:
  /// **'avant le {date}'**
  String beforeDate(String date);

  /// No description provided for @missionSemantics.
  ///
  /// In fr, this message translates to:
  /// **'{title}, {status}, {percent} %'**
  String missionSemantics(String title, String status, String percent);

  /// No description provided for @scopeAll.
  ///
  /// In fr, this message translates to:
  /// **'Toutes'**
  String get scopeAll;

  /// No description provided for @scopeMine.
  ///
  /// In fr, this message translates to:
  /// **'À moi'**
  String get scopeMine;

  /// No description provided for @scopeContributed.
  ///
  /// In fr, this message translates to:
  /// **'Mes participations'**
  String get scopeContributed;

  /// No description provided for @rejectionDayRequired.
  ///
  /// In fr, this message translates to:
  /// **'Démarrez votre journée dans la zone de la mission, puis renvoyez-le.'**
  String get rejectionDayRequired;

  /// No description provided for @rejectionWrongZone.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyez-le pendant une journée dans une zone de la mission.'**
  String get rejectionWrongZone;

  /// No description provided for @rejectionInvalidForm.
  ///
  /// In fr, this message translates to:
  /// **'Corrigez les champs signalés puis renvoyez-le.'**
  String get rejectionInvalidForm;

  /// No description provided for @rejectionMissionClosed.
  ///
  /// In fr, this message translates to:
  /// **'La mission est close : il ne peut plus être envoyé. Supprimez-le.'**
  String get rejectionMissionClosed;

  /// No description provided for @rejectionNotFound.
  ///
  /// In fr, this message translates to:
  /// **'La mission n’est plus disponible pour vous. Supprimez-le.'**
  String get rejectionNotFound;

  /// No description provided for @rejectionVisitFormNotAllowed.
  ///
  /// In fr, this message translates to:
  /// **'Ce formulaire n’est plus proposé pour les visites. Supprimez-le.'**
  String get rejectionVisitFormNotAllowed;

  /// No description provided for @rejectionTooFar.
  ///
  /// In fr, this message translates to:
  /// **'Retournez devant le point de vente, puis renvoyez-le.'**
  String get rejectionTooFar;

  /// No description provided for @rejectionDefault.
  ///
  /// In fr, this message translates to:
  /// **'Corrigez-le puis renvoyez-le, ou supprimez-le.'**
  String get rejectionDefault;

  /// No description provided for @rejectedFormsBanner.
  ///
  /// In fr, this message translates to:
  /// **'{n,plural, one{{n} formulaire refusé : à corriger ou supprimer.} other{{n} formulaires refusés : à corriger ou supprimer.}}'**
  String rejectedFormsBanner(int n);

  /// No description provided for @noRejectedForm.
  ///
  /// In fr, this message translates to:
  /// **'Aucun formulaire refusé.'**
  String get noRejectedForm;

  /// No description provided for @rejectedFormsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Formulaires refusés'**
  String get rejectedFormsTitle;

  /// No description provided for @rejectedFormsIntro.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur ne les a pas acceptés. Ils sont gardés sur votre téléphone tant que vous ne les avez pas corrigés ou supprimés.'**
  String get rejectedFormsIntro;

  /// No description provided for @submittedAtOn.
  ///
  /// In fr, this message translates to:
  /// **'Saisi le {date} à {time}'**
  String submittedAtOn(String date, String time);

  /// No description provided for @rejectedWord.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get rejectedWord;

  /// No description provided for @deleteLabel.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get deleteLabel;

  /// No description provided for @correctLabel.
  ///
  /// In fr, this message translates to:
  /// **'Corriger'**
  String get correctLabel;

  /// No description provided for @newOutlet.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau point de vente'**
  String get newOutlet;

  /// No description provided for @myRoute.
  ///
  /// In fr, this message translates to:
  /// **'Ma tournée ({count} à visiter)'**
  String myRoute(int count);

  /// No description provided for @notYetVisited.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore visités'**
  String get notYetVisited;

  /// No description provided for @toVisit.
  ///
  /// In fr, this message translates to:
  /// **'À visiter'**
  String get toVisit;

  /// No description provided for @visitedCount.
  ///
  /// In fr, this message translates to:
  /// **'Visités ({count})'**
  String visitedCount(int count);

  /// No description provided for @listView.
  ///
  /// In fr, this message translates to:
  /// **'Liste'**
  String get listView;

  /// No description provided for @mapView.
  ///
  /// In fr, this message translates to:
  /// **'Carte'**
  String get mapView;

  /// No description provided for @noVisitYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de visite : touchez « Visiter » en haut de la fiche.'**
  String get noVisitYet;

  /// No description provided for @allVisited.
  ///
  /// In fr, this message translates to:
  /// **'Tous les points de vente ont été visités. Bravo !'**
  String get allVisited;

  /// No description provided for @visitsCount.
  ///
  /// In fr, this message translates to:
  /// **'{n,plural, one{{n} visite} other{{n} visites}}'**
  String visitsCount(int n);

  /// No description provided for @dateAtTime.
  ///
  /// In fr, this message translates to:
  /// **'{date} à {time}'**
  String dateAtTime(String date, String time);

  /// No description provided for @toLocate.
  ///
  /// In fr, this message translates to:
  /// **'À localiser'**
  String get toLocate;

  /// No description provided for @saveLabel.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get saveLabel;

  /// No description provided for @createLabel.
  ///
  /// In fr, this message translates to:
  /// **'Créer'**
  String get createLabel;

  /// No description provided for @choose.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get choose;

  /// No description provided for @editMission.
  ///
  /// In fr, this message translates to:
  /// **'Modifier la mission'**
  String get editMission;

  /// No description provided for @chooseAtLeastOneZone.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez au moins une zone où la mission se fait'**
  String get chooseAtLeastOneZone;

  /// No description provided for @chooseFormType.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez le type de formulaire'**
  String get chooseFormType;

  /// No description provided for @chooseGroup.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez le groupe'**
  String get chooseGroup;

  /// No description provided for @chooseAgent.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez l’agent'**
  String get chooseAgent;

  /// No description provided for @chooseSumField.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez le champ à additionner'**
  String get chooseSumField;

  /// No description provided for @missionCreated.
  ///
  /// In fr, this message translates to:
  /// **'Mission créée : l’équipe la voit dès maintenant'**
  String get missionCreated;

  /// No description provided for @missionUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Mission mise à jour'**
  String get missionUpdated;

  /// No description provided for @dueHelp.
  ///
  /// In fr, this message translates to:
  /// **'Échéance de la mission'**
  String get dueHelp;

  /// No description provided for @missionWord.
  ///
  /// In fr, this message translates to:
  /// **'Mission'**
  String get missionWord;

  /// No description provided for @titleLabel.
  ///
  /// In fr, this message translates to:
  /// **'Titre'**
  String get titleLabel;

  /// No description provided for @giveTitle.
  ///
  /// In fr, this message translates to:
  /// **'Donnez un titre'**
  String get giveTitle;

  /// No description provided for @instructions.
  ///
  /// In fr, this message translates to:
  /// **'Consignes'**
  String get instructions;

  /// No description provided for @formWord.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire'**
  String get formWord;

  /// No description provided for @formFooter.
  ///
  /// In fr, this message translates to:
  /// **'Les agents remplissent ce formulaire à chaque visite ou action.'**
  String get formFooter;

  /// No description provided for @typeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Type'**
  String get typeLabel;

  /// No description provided for @formTypeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Type de formulaire'**
  String get formTypeTitle;

  /// No description provided for @forWhom.
  ///
  /// In fr, this message translates to:
  /// **'Pour qui'**
  String get forWhom;

  /// No description provided for @footerGroup.
  ///
  /// In fr, this message translates to:
  /// **'Objectif d’équipe : tous les agents du groupe y contribuent.'**
  String get footerGroup;

  /// No description provided for @footerOpen.
  ///
  /// In fr, this message translates to:
  /// **'Tous les agents qui choisissent une de ses zones peuvent y contribuer.'**
  String get footerOpen;

  /// No description provided for @footerAgent.
  ///
  /// In fr, this message translates to:
  /// **'Seul cet agent voit la mission.'**
  String get footerAgent;

  /// No description provided for @assignGroup.
  ///
  /// In fr, this message translates to:
  /// **'Un groupe'**
  String get assignGroup;

  /// No description provided for @assignAgent.
  ///
  /// In fr, this message translates to:
  /// **'Un agent'**
  String get assignAgent;

  /// No description provided for @assignOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouverte'**
  String get assignOpen;

  /// No description provided for @agentLabel.
  ///
  /// In fr, this message translates to:
  /// **'Agent'**
  String get agentLabel;

  /// No description provided for @whereLabel.
  ///
  /// In fr, this message translates to:
  /// **'Où'**
  String get whereLabel;

  /// No description provided for @whereFooter.
  ///
  /// In fr, this message translates to:
  /// **'L’agent voit la mission en choisissant l’une de ces zones et y envoie ses formulaires.'**
  String get whereFooter;

  /// No description provided for @zonesOffline.
  ///
  /// In fr, this message translates to:
  /// **'Zones indisponibles hors connexion'**
  String get zonesOffline;

  /// No description provided for @noZoneForChoice.
  ///
  /// In fr, this message translates to:
  /// **'Aucune zone disponible pour ce choix'**
  String get noZoneForChoice;

  /// No description provided for @methodFixedFooter.
  ///
  /// In fr, this message translates to:
  /// **'La méthode de calcul ne change plus une fois la mission créée.'**
  String get methodFixedFooter;

  /// No description provided for @manualFooter.
  ///
  /// In fr, this message translates to:
  /// **'Vous déclarez vous-même la mission atteinte ou échouée.'**
  String get manualFooter;

  /// No description provided for @autoFooter.
  ///
  /// In fr, this message translates to:
  /// **'La progression se calcule seule avec les formulaires acceptés.'**
  String get autoFooter;

  /// No description provided for @measure.
  ///
  /// In fr, this message translates to:
  /// **'Mesure'**
  String get measure;

  /// No description provided for @measureTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mesure de la progression'**
  String get measureTitle;

  /// No description provided for @sumField.
  ///
  /// In fr, this message translates to:
  /// **'Champ additionné'**
  String get sumField;

  /// No description provided for @sumFieldTitle.
  ///
  /// In fr, this message translates to:
  /// **'Champ à additionner'**
  String get sumFieldTitle;

  /// No description provided for @totalTarget.
  ///
  /// In fr, this message translates to:
  /// **'Total visé'**
  String get totalTarget;

  /// No description provided for @positiveTarget.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez une cible positive'**
  String get positiveTarget;

  /// No description provided for @removeDueDate.
  ///
  /// In fr, this message translates to:
  /// **'Retirer l’échéance'**
  String get removeDueDate;

  /// No description provided for @noFormType.
  ///
  /// In fr, this message translates to:
  /// **'Aucun type de formulaire : demandez à l’administrateur d’en créer un.'**
  String get noFormType;

  /// No description provided for @methodCount.
  ///
  /// In fr, this message translates to:
  /// **'Nombre de formulaires'**
  String get methodCount;

  /// No description provided for @methodFieldSum.
  ///
  /// In fr, this message translates to:
  /// **'Somme d’un champ'**
  String get methodFieldSum;

  /// No description provided for @methodManual.
  ///
  /// In fr, this message translates to:
  /// **'Validation par le chef'**
  String get methodManual;

  /// No description provided for @aiPrefilled.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} produit pré-rempli par l’IA : vérifiez le relevé.} other{{count} produits pré-remplis par l’IA : vérifiez le relevé.}}'**
  String aiPrefilled(int count);

  /// No description provided for @discardDraftTitle.
  ///
  /// In fr, this message translates to:
  /// **'Effacer le brouillon ?'**
  String get discardDraftTitle;

  /// No description provided for @discardDraftMsg.
  ///
  /// In fr, this message translates to:
  /// **'Les valeurs saisies et les photos prises seront perdues.'**
  String get discardDraftMsg;

  /// No description provided for @discard.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get discard;

  /// No description provided for @completeFlagged.
  ///
  /// In fr, this message translates to:
  /// **'Complétez les champs signalés.'**
  String get completeFlagged;

  /// No description provided for @formSent.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire envoyé.'**
  String get formSent;

  /// No description provided for @formSavedOffline.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire enregistré sur le téléphone. Il sera envoyé dès le retour du réseau.'**
  String get formSavedOffline;

  /// No description provided for @correctForm.
  ///
  /// In fr, this message translates to:
  /// **'Corriger le formulaire'**
  String get correctForm;

  /// No description provided for @visitWord.
  ///
  /// In fr, this message translates to:
  /// **'Visite'**
  String get visitWord;

  /// No description provided for @newForm.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau formulaire'**
  String get newForm;

  /// No description provided for @rejectedReason.
  ///
  /// In fr, this message translates to:
  /// **'Refusé : {reason}'**
  String rejectedReason(String reason);

  /// No description provided for @draftResumed.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon repris ({ago}).'**
  String draftResumed(String ago);

  /// No description provided for @requiredFieldsDraft.
  ///
  /// In fr, this message translates to:
  /// **'Les champs marqués * sont obligatoires. Votre saisie est gardée en brouillon au fur et à mesure.'**
  String get requiredFieldsDraft;

  /// No description provided for @requiredFields.
  ///
  /// In fr, this message translates to:
  /// **'Les champs marqués * sont obligatoires.'**
  String get requiredFields;

  /// No description provided for @noFieldToFill.
  ///
  /// In fr, this message translates to:
  /// **'Aucun champ à remplir : enregistrez pour valider votre visite.'**
  String get noFieldToFill;

  /// No description provided for @enterNumber.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez un nombre'**
  String get enterNumber;

  /// No description provided for @unsupportedField.
  ///
  /// In fr, this message translates to:
  /// **'« {label} » : champ pas encore pris en charge par cette version de l’app. Mettez-la à jour pour le remplir.'**
  String unsupportedField(String label);

  /// No description provided for @chooseDate.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une date'**
  String get chooseDate;

  /// No description provided for @analysisSlow.
  ///
  /// In fr, this message translates to:
  /// **'L’analyse prend du temps : la photo sera analysée après l’envoi de la visite.'**
  String get analysisSlow;

  /// No description provided for @analysisOffline.
  ///
  /// In fr, this message translates to:
  /// **'Pas de réseau : la photo sera analysée après l’envoi de la visite.'**
  String get analysisOffline;

  /// No description provided for @cameraUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Appareil photo indisponible : autorisez-le dans les réglages du téléphone.'**
  String get cameraUnavailable;

  /// No description provided for @photoRequired.
  ///
  /// In fr, this message translates to:
  /// **'Photo obligatoire'**
  String get photoRequired;

  /// No description provided for @photoTakenOpen.
  ///
  /// In fr, this message translates to:
  /// **'Photo prise, ouvrir en grand'**
  String get photoTakenOpen;

  /// No description provided for @photoTaken.
  ///
  /// In fr, this message translates to:
  /// **'Photo prise'**
  String get photoTaken;

  /// No description provided for @takenAt.
  ///
  /// In fr, this message translates to:
  /// **'Prise à {time}'**
  String takenAt(String time);

  /// No description provided for @accuracySuffix.
  ///
  /// In fr, this message translates to:
  /// **', position à {meters} m près'**
  String accuracySuffix(int meters);

  /// No description provided for @takenAtNoGps.
  ///
  /// In fr, this message translates to:
  /// **'Prise à {time}, sans position (GPS indisponible)'**
  String takenAtNoGps(String time);

  /// No description provided for @retake.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre'**
  String get retake;

  /// No description provided for @removeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Retirer'**
  String get removeLabel;

  /// No description provided for @locating.
  ///
  /// In fr, this message translates to:
  /// **'Position en cours…'**
  String get locating;

  /// No description provided for @takePhoto.
  ///
  /// In fr, this message translates to:
  /// **'Prendre la photo'**
  String get takePhoto;

  /// No description provided for @measuringPosition.
  ///
  /// In fr, this message translates to:
  /// **'Mesure de la position…'**
  String get measuringPosition;

  /// No description provided for @outletWord.
  ///
  /// In fr, this message translates to:
  /// **'Point de vente'**
  String get outletWord;

  /// No description provided for @positionWillSave.
  ///
  /// In fr, this message translates to:
  /// **'Sa position sera enregistrée avec votre visite.'**
  String get positionWillSave;

  /// No description provided for @positionNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable : activez la localisation pour calculer la tournée.'**
  String get positionNotFound;

  /// No description provided for @tooFarMsg.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes à {distance} : rapprochez-vous ({radius} m au plus).'**
  String tooFarMsg(String distance, int radius);

  /// No description provided for @onSiteMsg.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes sur place (à {distance}).'**
  String onSiteMsg(String distance);

  /// No description provided for @refresh.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get refresh;

  /// No description provided for @outletStatusTitle.
  ///
  /// In fr, this message translates to:
  /// **'Statut du point de vente'**
  String get outletStatusTitle;

  /// No description provided for @outletStatusHint.
  ///
  /// In fr, this message translates to:
  /// **'Changez-le si la situation a évolué (ex. première commande : client actif).'**
  String get outletStatusHint;

  /// No description provided for @outletComment.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire sur le point de vente (facultatif)'**
  String get outletComment;

  /// No description provided for @aiAnalyzing.
  ///
  /// In fr, this message translates to:
  /// **'L’IA analyse le rayon… Vous pouvez continuer à remplir la visite.'**
  String get aiAnalyzing;

  /// No description provided for @shelfScore.
  ///
  /// In fr, this message translates to:
  /// **'Score du rayon : {score} / 100'**
  String shelfScore(int score);

  /// No description provided for @aiReadingPrefilled.
  ///
  /// In fr, this message translates to:
  /// **'Relevé des produits pré-rempli par l’IA : vérifiez-le avant d’enregistrer.'**
  String get aiReadingPrefilled;

  /// No description provided for @aiUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'IA indisponible'**
  String get aiUnavailable;

  /// No description provided for @noAnalysis.
  ///
  /// In fr, this message translates to:
  /// **'Pas d’analyse : {reason}.'**
  String noAnalysis(String reason);

  /// No description provided for @analysisFailed.
  ///
  /// In fr, this message translates to:
  /// **'L’analyse a échoué : remplissez le relevé vous-même.'**
  String get analysisFailed;

  /// No description provided for @analyzeShelf.
  ///
  /// In fr, this message translates to:
  /// **'Analyser le rayon avec l’IA'**
  String get analyzeShelf;

  /// No description provided for @rerunAnalysis.
  ///
  /// In fr, this message translates to:
  /// **'Relancer l’analyse'**
  String get rerunAnalysis;

  /// No description provided for @aiExplain.
  ///
  /// In fr, this message translates to:
  /// **'L’IA repère les produits, compte les faces et lit les prix : le relevé est pré-rempli.'**
  String get aiExplain;

  /// No description provided for @editLabel.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get editLabel;

  /// No description provided for @editSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Titre, consignes, cible, échéance'**
  String get editSubtitle;

  /// No description provided for @declareReached.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer atteinte'**
  String get declareReached;

  /// No description provided for @declareFailed.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer échouée'**
  String get declareFailed;

  /// No description provided for @deactivate.
  ///
  /// In fr, this message translates to:
  /// **'Désactiver'**
  String get deactivate;

  /// No description provided for @reactivate.
  ///
  /// In fr, this message translates to:
  /// **'Réactiver'**
  String get reactivate;

  /// No description provided for @deactivateSub.
  ///
  /// In fr, this message translates to:
  /// **'Les agents ne la voient plus ; rien n’est perdu'**
  String get deactivateSub;

  /// No description provided for @reactivateSub.
  ///
  /// In fr, this message translates to:
  /// **'Les agents la voient à nouveau'**
  String get reactivateSub;

  /// No description provided for @deleteMission.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la mission'**
  String get deleteMission;

  /// No description provided for @missionReachedQ.
  ///
  /// In fr, this message translates to:
  /// **'Mission atteinte ?'**
  String get missionReachedQ;

  /// No description provided for @missionFailedQ.
  ///
  /// In fr, this message translates to:
  /// **'Mission échouée ?'**
  String get missionFailedQ;

  /// No description provided for @reachedMsg.
  ///
  /// In fr, this message translates to:
  /// **'L’équipe sera prévenue et la mission passera dans « Terminées ».'**
  String get reachedMsg;

  /// No description provided for @failedMsg.
  ///
  /// In fr, this message translates to:
  /// **'La mission sera close comme non atteinte.'**
  String get failedMsg;

  /// No description provided for @deleteMissionQ.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer la mission ?'**
  String get deleteMissionQ;

  /// No description provided for @deleteMissionMsg.
  ///
  /// In fr, this message translates to:
  /// **'La suppression est définitive. Si des formulaires ont déjà été envoyés, désactivez-la plutôt.'**
  String get deleteMissionMsg;

  /// No description provided for @missionDeleted.
  ///
  /// In fr, this message translates to:
  /// **'Mission supprimée'**
  String get missionDeleted;

  /// No description provided for @missionMarkedReached.
  ///
  /// In fr, this message translates to:
  /// **'Mission déclarée atteinte'**
  String get missionMarkedReached;

  /// No description provided for @missionMarkedFailed.
  ///
  /// In fr, this message translates to:
  /// **'Mission déclarée échouée'**
  String get missionMarkedFailed;

  /// No description provided for @missionDeactivated.
  ///
  /// In fr, this message translates to:
  /// **'Mission désactivée'**
  String get missionDeactivated;

  /// No description provided for @missionReactivated.
  ///
  /// In fr, this message translates to:
  /// **'Mission réactivée'**
  String get missionReactivated;

  /// No description provided for @hasDependencies.
  ///
  /// In fr, this message translates to:
  /// **'Des formulaires ont déjà été reçus : désactivez la mission plutôt que de la supprimer.'**
  String get hasDependencies;

  /// No description provided for @manageMission.
  ///
  /// In fr, this message translates to:
  /// **'Gérer la mission'**
  String get manageMission;

  /// No description provided for @teamGoal.
  ///
  /// In fr, this message translates to:
  /// **'Objectif d’équipe'**
  String get teamGoal;

  /// No description provided for @overview.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu'**
  String get overview;

  /// No description provided for @myForms.
  ///
  /// In fr, this message translates to:
  /// **'Mes formulaires'**
  String get myForms;

  /// No description provided for @methodFooterCount.
  ///
  /// In fr, this message translates to:
  /// **'Chaque formulaire envoyé compte pour 1.'**
  String get methodFooterCount;

  /// No description provided for @methodFooterSum.
  ///
  /// In fr, this message translates to:
  /// **'Les montants saisis sont additionnés.'**
  String get methodFooterSum;

  /// No description provided for @methodFooterOutlets.
  ///
  /// In fr, this message translates to:
  /// **'Chaque point de vente visité compte une fois, sur place uniquement.'**
  String get methodFooterOutlets;

  /// No description provided for @methodFooterManual.
  ///
  /// In fr, this message translates to:
  /// **'Votre responsable valide l’atteinte de l’objectif.'**
  String get methodFooterManual;

  /// No description provided for @progressSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Progression : {percent} %'**
  String progressSemantics(String percent);

  /// No description provided for @manualLabel.
  ///
  /// In fr, this message translates to:
  /// **'manuel'**
  String get manualLabel;

  /// No description provided for @outletsToVisit.
  ///
  /// In fr, this message translates to:
  /// **'Points de vente à visiter'**
  String get outletsToVisit;

  /// No description provided for @outletsOfMission.
  ///
  /// In fr, this message translates to:
  /// **'Points de vente de la mission'**
  String get outletsOfMission;

  /// No description provided for @visitedOfTotal.
  ///
  /// In fr, this message translates to:
  /// **'{current,plural, one{{current} visité sur {target}} other{{current} visités sur {target}}}'**
  String visitedOfTotal(int current, String target);

  /// No description provided for @details.
  ///
  /// In fr, this message translates to:
  /// **'Détails'**
  String get details;

  /// No description provided for @validation.
  ///
  /// In fr, this message translates to:
  /// **'Validation'**
  String get validation;

  /// No description provided for @zonesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Zones'**
  String get zonesLabel;

  /// No description provided for @remuneration.
  ///
  /// In fr, this message translates to:
  /// **'Rémunération'**
  String get remuneration;

  /// No description provided for @ownToMission.
  ///
  /// In fr, this message translates to:
  /// **'Propre à la mission'**
  String get ownToMission;

  /// No description provided for @earningsHeader.
  ///
  /// In fr, this message translates to:
  /// **'Ce que rapporte cette mission'**
  String get earningsHeader;

  /// No description provided for @earningsFooterMission.
  ///
  /// In fr, this message translates to:
  /// **'Conditions propres à cette mission. Vos gains de la période sont dans « Mes gains ».'**
  String get earningsFooterMission;

  /// No description provided for @earningsFooterType.
  ///
  /// In fr, this message translates to:
  /// **'Conditions du type de mission. Vos gains de la période sont dans « Mes gains ».'**
  String get earningsFooterType;

  /// No description provided for @earningsFooterGrid.
  ///
  /// In fr, this message translates to:
  /// **'Selon votre grille de rémunération. Vos gains de la période sont dans « Mes gains ».'**
  String get earningsFooterGrid;

  /// No description provided for @perAcceptedForm.
  ///
  /// In fr, this message translates to:
  /// **'Par formulaire accepté'**
  String get perAcceptedForm;

  /// No description provided for @commission.
  ///
  /// In fr, this message translates to:
  /// **'Commission'**
  String get commission;

  /// No description provided for @commissionValue.
  ///
  /// In fr, this message translates to:
  /// **'{pct} % des montants'**
  String commissionValue(String pct);

  /// No description provided for @bonusAt.
  ///
  /// In fr, this message translates to:
  /// **'Prime à {threshold} % de l’objectif'**
  String bonusAt(String threshold);

  /// No description provided for @formsUnit.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{formulaire} other{formulaires}}'**
  String formsUnit(int count);

  /// No description provided for @myContribution.
  ///
  /// In fr, this message translates to:
  /// **'Ma contribution'**
  String get myContribution;

  /// No description provided for @contributionEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Vos formulaires validés compteront ici.'**
  String get contributionEmpty;

  /// No description provided for @shareOfTeam.
  ///
  /// In fr, this message translates to:
  /// **'{share} % de la progression de l’équipe'**
  String shareOfTeam(String share);

  /// No description provided for @contributions.
  ///
  /// In fr, this message translates to:
  /// **'Contributions'**
  String get contributions;

  /// No description provided for @tapAgentToSee.
  ///
  /// In fr, this message translates to:
  /// **'Touchez un agent pour voir ses formulaires.'**
  String get tapAgentToSee;

  /// No description provided for @formRejected.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire rejeté, l’agent a été prévenu'**
  String get formRejected;

  /// No description provided for @closeAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout fermer'**
  String get closeAll;

  /// No description provided for @openAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout ouvrir'**
  String get openAll;

  /// No description provided for @pendingToSend.
  ///
  /// In fr, this message translates to:
  /// **'En attente d’envoi'**
  String get pendingToSend;

  /// No description provided for @enteredAt.
  ///
  /// In fr, this message translates to:
  /// **'Saisi à {time}'**
  String enteredAt(String time);

  /// No description provided for @pending.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get pending;

  /// No description provided for @noFormForFilters.
  ///
  /// In fr, this message translates to:
  /// **'Aucun formulaire pour ces filtres.'**
  String get noFormForFilters;

  /// No description provided for @noFormYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun formulaire pour le moment.'**
  String get noFormYet;

  /// No description provided for @clearFilters.
  ///
  /// In fr, this message translates to:
  /// **'Effacer les filtres'**
  String get clearFilters;

  /// No description provided for @today.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd’hui'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get yesterday;

  /// No description provided for @allAgents.
  ///
  /// In fr, this message translates to:
  /// **'Tous les agents'**
  String get allAgents;

  /// No description provided for @period.
  ///
  /// In fr, this message translates to:
  /// **'Période'**
  String get period;

  /// No description provided for @allStatuses.
  ///
  /// In fr, this message translates to:
  /// **'Tous les statuts'**
  String get allStatuses;

  /// No description provided for @statusValid.
  ///
  /// In fr, this message translates to:
  /// **'Valides'**
  String get statusValid;

  /// No description provided for @statusRejected.
  ///
  /// In fr, this message translates to:
  /// **'Rejetés'**
  String get statusRejected;

  /// No description provided for @statusLabel.
  ///
  /// In fr, this message translates to:
  /// **'Statut'**
  String get statusLabel;

  /// No description provided for @formSingular.
  ///
  /// In fr, this message translates to:
  /// **'Formulaire'**
  String get formSingular;

  /// No description provided for @rejectThisForm.
  ///
  /// In fr, this message translates to:
  /// **'Rejeter ce formulaire'**
  String get rejectThisForm;

  /// No description provided for @rejectForm.
  ///
  /// In fr, this message translates to:
  /// **'Rejeter le formulaire'**
  String get rejectForm;

  /// No description provided for @rejectFormMsg.
  ///
  /// In fr, this message translates to:
  /// **'Il ne comptera plus dans la progression. L’agent verra le motif.'**
  String get rejectFormMsg;

  /// No description provided for @reason.
  ///
  /// In fr, this message translates to:
  /// **'Motif'**
  String get reason;

  /// No description provided for @reasonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : visite en double'**
  String get reasonHint;

  /// No description provided for @reject.
  ///
  /// In fr, this message translates to:
  /// **'Rejeter'**
  String get reject;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @fixAndResend.
  ///
  /// In fr, this message translates to:
  /// **'Corriger et renvoyer'**
  String get fixAndResend;

  /// No description provided for @deleteThisForm.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer ce formulaire'**
  String get deleteThisForm;

  /// No description provided for @missionClosed.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission est clôturée : elle ne reçoit plus de formulaires.'**
  String get missionClosed;

  /// No description provided for @missionExpired.
  ///
  /// In fr, this message translates to:
  /// **'L’échéance de cette mission est dépassée : elle ne reçoit plus de formulaires.'**
  String get missionExpired;

  /// No description provided for @missionOtherZone.
  ///
  /// In fr, this message translates to:
  /// **'Cette mission se fait à : {zones}. Vous travaillez aujourd’hui dans une autre zone.'**
  String missionOtherZone(String zones);

  /// No description provided for @startDayToSend.
  ///
  /// In fr, this message translates to:
  /// **'Démarrez votre journée pour envoyer un formulaire.'**
  String get startDayToSend;

  /// No description provided for @startDayToSendIn.
  ///
  /// In fr, this message translates to:
  /// **'Démarrez votre journée à {zones} pour envoyer un formulaire.'**
  String startDayToSendIn(String zones);

  /// No description provided for @visitOutlet.
  ///
  /// In fr, this message translates to:
  /// **'Visiter un point de vente'**
  String get visitOutlet;

  /// No description provided for @resumeDraft.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre mon brouillon'**
  String get resumeDraft;

  /// No description provided for @draftStarted.
  ///
  /// In fr, this message translates to:
  /// **'Brouillon commencé {ago} · {filled,plural, one{{filled} champ rempli} other{{filled} champs remplis}}'**
  String draftStarted(String ago, int filled);

  /// No description provided for @outletStatusNew.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau'**
  String get outletStatusNew;

  /// No description provided for @outletStatusProspect.
  ///
  /// In fr, this message translates to:
  /// **'Prospect'**
  String get outletStatusProspect;

  /// No description provided for @outletStatusActive.
  ///
  /// In fr, this message translates to:
  /// **'Client actif'**
  String get outletStatusActive;

  /// No description provided for @outletStatusInactive.
  ///
  /// In fr, this message translates to:
  /// **'Inactif'**
  String get outletStatusInactive;

  /// No description provided for @outletStatusClosed.
  ///
  /// In fr, this message translates to:
  /// **'Fermé'**
  String get outletStatusClosed;

  /// No description provided for @neverVisited.
  ///
  /// In fr, this message translates to:
  /// **'Jamais visité'**
  String get neverVisited;

  /// No description provided for @visitedToday.
  ///
  /// In fr, this message translates to:
  /// **'Visité aujourd’hui'**
  String get visitedToday;

  /// No description provided for @openLarge.
  ///
  /// In fr, this message translates to:
  /// **'ouvrir en grand'**
  String get openLarge;

  /// No description provided for @photoNotLoaded.
  ///
  /// In fr, this message translates to:
  /// **'Photo non chargée, toucher pour réessayer'**
  String get photoNotLoaded;

  /// No description provided for @tapToRetry.
  ///
  /// In fr, this message translates to:
  /// **'Toucher pour réessayer'**
  String get tapToRetry;

  /// No description provided for @overdue.
  ///
  /// In fr, this message translates to:
  /// **'En retard'**
  String get overdue;

  /// No description provided for @nothingYet.
  ///
  /// In fr, this message translates to:
  /// **'Rien pour le moment.'**
  String get nothingYet;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @noVisitFormYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun formulaire de visite n’est encore proposé. Demandez à votre administrateur de les choisir (site web : Points de vente → ⋯ → Formulaires de visite).'**
  String get noVisitFormYet;

  /// No description provided for @whichFormToFill.
  ///
  /// In fr, this message translates to:
  /// **'Quel formulaire remplir ?'**
  String get whichFormToFill;

  /// No description provided for @visitedDaysAgo.
  ///
  /// In fr, this message translates to:
  /// **'Visité il y a {days} j'**
  String visitedDaysAgo(int days);

  /// No description provided for @addWord.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get addWord;

  /// No description provided for @clearWord.
  ///
  /// In fr, this message translates to:
  /// **'Effacer'**
  String get clearWord;

  /// No description provided for @allWord.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get allWord;

  /// No description provided for @outletSearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Nom, gérant, téléphone, repère'**
  String get outletSearchHint;

  /// No description provided for @teamStats.
  ///
  /// In fr, this message translates to:
  /// **'Statistiques de l’équipe'**
  String get teamStats;

  /// No description provided for @teamStatsSub.
  ///
  /// In fr, this message translates to:
  /// **'Formulaires, ventes, ruptures et prix de l’équipe'**
  String get teamStatsSub;

  /// No description provided for @competitorProductsReported.
  ///
  /// In fr, this message translates to:
  /// **'Produits concurrents signalés'**
  String get competitorProductsReported;

  /// No description provided for @competitorAbsentHint.
  ///
  /// In fr, this message translates to:
  /// **'Un concurrent absent du catalogue ? Signalez-le'**
  String get competitorAbsentHint;

  /// No description provided for @noOutletMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun point de vente ne correspond'**
  String get noOutletMatch;

  /// No description provided for @noOutlet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun point de vente'**
  String get noOutlet;

  /// No description provided for @changeSearchOrFilter.
  ///
  /// In fr, this message translates to:
  /// **'Changez la recherche ou le filtre.'**
  String get changeSearchOrFilter;

  /// No description provided for @addOutletHint.
  ///
  /// In fr, this message translates to:
  /// **'Touchez « Ajouter » devant un commerce pour l’enregistrer avec sa position.'**
  String get addOutletHint;

  /// No description provided for @outletNotSaved.
  ///
  /// In fr, this message translates to:
  /// **'« {name} » n’a pas été enregistré'**
  String outletNotSaved(String name);

  /// No description provided for @anotherOutletSend.
  ///
  /// In fr, this message translates to:
  /// **'C’est un autre commerce : envoyer'**
  String get anotherOutletSend;

  /// No description provided for @outletCountSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} point de vente} other{{count} points de vente}}'**
  String outletCountSubtitle(int count);

  /// No description provided for @outletsOverdueSub.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} point de vente en retard de visite} other{{count} points de vente en retard de visite}}'**
  String outletsOverdueSub(int count);

  /// No description provided for @pendingOutletsWaiting.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} enregistrement en attente d’envoi : il partira au retour du réseau.} other{{count} enregistrements en attente d’envoi : ils partiront au retour du réseau.}}'**
  String pendingOutletsWaiting(int count);

  /// No description provided for @myRouteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Ma tournée'**
  String get myRouteTitle;

  /// No description provided for @noOverdueOutlet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun de vos points de vente n’est en retard de visite. Bravo !'**
  String get noOverdueOutlet;

  /// No description provided for @allMissionOutletsVisited.
  ///
  /// In fr, this message translates to:
  /// **'Tous les points de vente de cette mission ont été visités.'**
  String get allMissionOutletsVisited;

  /// No description provided for @stopsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} étape} other{{count} étapes}}'**
  String stopsCount(int count);

  /// No description provided for @routeWalkVisit.
  ///
  /// In fr, this message translates to:
  /// **'Environ {travel} de trajet à pied et {visit} de visites'**
  String routeWalkVisit(String travel, String visit);

  /// No description provided for @routeClosest.
  ///
  /// In fr, this message translates to:
  /// **'Les {shown} plus proches sur {total} à visiter.'**
  String routeClosest(int shown, int total);

  /// No description provided for @openInGoogleMaps.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir l’itinéraire dans Google Maps'**
  String get openInGoogleMaps;

  /// No description provided for @googleMapsFirst10.
  ///
  /// In fr, this message translates to:
  /// **'Google Maps affiche les 10 premières étapes.'**
  String get googleMapsFirst10;

  /// No description provided for @atDistance.
  ///
  /// In fr, this message translates to:
  /// **'à {d}'**
  String atDistance(String d);

  /// No description provided for @visitVerb.
  ///
  /// In fr, this message translates to:
  /// **'Visiter'**
  String get visitVerb;

  /// No description provided for @distancesAsCrow.
  ///
  /// In fr, this message translates to:
  /// **'Distances à vol d’oiseau : le trajet réel est un peu plus long.'**
  String get distancesAsCrow;

  /// No description provided for @stopSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Étape {order} : {name}'**
  String stopSemantics(int order, String name);

  /// No description provided for @storefrontOf.
  ///
  /// In fr, this message translates to:
  /// **'Devanture de {name}'**
  String storefrontOf(String name);

  /// No description provided for @outOfZoneWord.
  ///
  /// In fr, this message translates to:
  /// **'Hors zone'**
  String get outOfZoneWord;

  /// No description provided for @sinceDate.
  ///
  /// In fr, this message translates to:
  /// **'depuis le {date}'**
  String sinceDate(String date);

  /// No description provided for @sellWord.
  ///
  /// In fr, this message translates to:
  /// **'Vendre'**
  String get sellWord;

  /// No description provided for @orderWord.
  ///
  /// In fr, this message translates to:
  /// **'Commander'**
  String get orderWord;

  /// No description provided for @callWord.
  ///
  /// In fr, this message translates to:
  /// **'Appeler'**
  String get callWord;

  /// No description provided for @competitorWord.
  ///
  /// In fr, this message translates to:
  /// **'Concurrent'**
  String get competitorWord;

  /// No description provided for @directionsWord.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire'**
  String get directionsWord;

  /// No description provided for @locateWord.
  ///
  /// In fr, this message translates to:
  /// **'Localiser'**
  String get locateWord;

  /// No description provided for @locateHint.
  ///
  /// In fr, this message translates to:
  /// **'À localiser : devant le commerce, touchez « Localiser » pour enregistrer sa position.'**
  String get locateHint;

  /// No description provided for @informationWord.
  ///
  /// In fr, this message translates to:
  /// **'Informations'**
  String get informationWord;

  /// No description provided for @managerPhoneLandmark.
  ///
  /// In fr, this message translates to:
  /// **'Gérant, téléphone, repère…'**
  String get managerPhoneLandmark;

  /// No description provided for @managerWord.
  ///
  /// In fr, this message translates to:
  /// **'Gérant'**
  String get managerWord;

  /// No description provided for @phoneWord.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phoneWord;

  /// No description provided for @landmarkWord.
  ///
  /// In fr, this message translates to:
  /// **'Repère'**
  String get landmarkWord;

  /// No description provided for @followedBy.
  ///
  /// In fr, this message translates to:
  /// **'Suivi par'**
  String get followedBy;

  /// No description provided for @noManagerZone.
  ///
  /// In fr, this message translates to:
  /// **'Sans responsable (agents de la zone)'**
  String get noManagerZone;

  /// No description provided for @addedBy.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté par'**
  String get addedBy;

  /// No description provided for @statusHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique du statut'**
  String get statusHistory;

  /// No description provided for @seeAllHistory.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout l’historique ({count})'**
  String seeAllHistory(int count);

  /// No description provided for @commentAdded.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire ajouté.'**
  String get commentAdded;

  /// No description provided for @statusSet.
  ///
  /// In fr, this message translates to:
  /// **'Statut : {label}.'**
  String statusSet(String label);

  /// No description provided for @locateFailed.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable : activez la localisation.'**
  String get locateFailed;

  /// No description provided for @positionSaved.
  ///
  /// In fr, this message translates to:
  /// **'Position enregistrée.'**
  String get positionSaved;

  /// No description provided for @savedOnPhoneQueued.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré sur le téléphone : envoyé au retour du réseau.'**
  String get savedOnPhoneQueued;

  /// No description provided for @changeStatusTitle.
  ///
  /// In fr, this message translates to:
  /// **'Changer le statut'**
  String get changeStatusTitle;

  /// No description provided for @currentTag.
  ///
  /// In fr, this message translates to:
  /// **'(actuel)'**
  String get currentTag;

  /// No description provided for @commentOptional.
  ///
  /// In fr, this message translates to:
  /// **'Commentaire (facultatif)'**
  String get commentOptional;

  /// No description provided for @commentHintStatus.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : première commande passée'**
  String get commentHintStatus;

  /// No description provided for @saveWord.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer'**
  String get saveWord;

  /// No description provided for @visitThisOutlet.
  ///
  /// In fr, this message translates to:
  /// **'Visiter ce point de vente'**
  String get visitThisOutlet;

  /// No description provided for @defaultFrequency.
  ///
  /// In fr, this message translates to:
  /// **'Fréquence par défaut de la structure'**
  String get defaultFrequency;

  /// No description provided for @everyNDays.
  ///
  /// In fr, this message translates to:
  /// **'Tous les {days} jours'**
  String everyNDays(int days);

  /// No description provided for @visitFrequencySaved.
  ///
  /// In fr, this message translates to:
  /// **'Fréquence de visite enregistrée.'**
  String get visitFrequencySaved;

  /// No description provided for @overdueBy.
  ///
  /// In fr, this message translates to:
  /// **'{late,plural, one{En retard de {late} jour (tous les {freq} j)} other{En retard de {late} jours (tous les {freq} j)}}'**
  String overdueBy(int late, int freq);

  /// No description provided for @nextVisitBefore.
  ///
  /// In fr, this message translates to:
  /// **'Prochaine visite avant le {date} (tous les {freq} j)'**
  String nextVisitBefore(String date, int freq);

  /// No description provided for @visitFrequency.
  ///
  /// In fr, this message translates to:
  /// **'Fréquence de visite'**
  String get visitFrequency;

  /// No description provided for @addedWord.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté'**
  String get addedWord;

  /// No description provided for @noteWord.
  ///
  /// In fr, this message translates to:
  /// **'Note'**
  String get noteWord;

  /// No description provided for @completeMarkedFields.
  ///
  /// In fr, this message translates to:
  /// **'Complétez les champs signalés.'**
  String get completeMarkedFields;

  /// No description provided for @positionNotFoundRefresh.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable : activez la localisation puis touchez « Actualiser ».'**
  String get positionNotFoundRefresh;

  /// No description provided for @savedOnPhoneWillSend.
  ///
  /// In fr, this message translates to:
  /// **'Enregistré sur le téléphone : il sera envoyé au retour du réseau.'**
  String get savedOnPhoneWillSend;

  /// No description provided for @outletSaved.
  ///
  /// In fr, this message translates to:
  /// **'Point de vente enregistré.'**
  String get outletSaved;

  /// No description provided for @outletAdded.
  ///
  /// In fr, this message translates to:
  /// **'Point de vente ajouté.'**
  String get outletAdded;

  /// No description provided for @isItOneOfThese.
  ///
  /// In fr, this message translates to:
  /// **'Est-ce l’un de ceux-ci ?'**
  String get isItOneOfThese;

  /// No description provided for @similarOutletNearby.
  ///
  /// In fr, this message translates to:
  /// **'Un point de vente semblable existe déjà tout près.'**
  String get similarOutletNearby;

  /// No description provided for @thatsIt.
  ///
  /// In fr, this message translates to:
  /// **'C’est lui'**
  String get thatsIt;

  /// No description provided for @noAnotherShop.
  ///
  /// In fr, this message translates to:
  /// **'Non, c’est un autre commerce'**
  String get noAnotherShop;

  /// No description provided for @outletNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du point de vente *'**
  String get outletNameLabel;

  /// No description provided for @outletNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Boutique Awa'**
  String get outletNameHint;

  /// No description provided for @nameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Nom obligatoire'**
  String get nameRequired;

  /// No description provided for @shopType.
  ///
  /// In fr, this message translates to:
  /// **'Type de commerce'**
  String get shopType;

  /// No description provided for @whichShopType.
  ///
  /// In fr, this message translates to:
  /// **'Quel type de commerce ?'**
  String get whichShopType;

  /// No description provided for @shopTypeHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Quincaillerie'**
  String get shopTypeHint;

  /// No description provided for @summaryPhone.
  ///
  /// In fr, this message translates to:
  /// **'téléphone'**
  String get summaryPhone;

  /// No description provided for @summaryLandmark.
  ///
  /// In fr, this message translates to:
  /// **'repère'**
  String get summaryLandmark;

  /// No description provided for @summarySheet.
  ///
  /// In fr, this message translates to:
  /// **'fiche'**
  String get summarySheet;

  /// No description provided for @summaryStatus.
  ///
  /// In fr, this message translates to:
  /// **'statut'**
  String get summaryStatus;

  /// No description provided for @managerNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du gérant'**
  String get managerNameLabel;

  /// No description provided for @managerPhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone du gérant'**
  String get managerPhoneLabel;

  /// No description provided for @landmarkHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : en face de la pharmacie du marché'**
  String get landmarkHint;

  /// No description provided for @saveInFrontHint.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrez devant le commerce : sa position est celle du téléphone.'**
  String get saveInFrontHint;

  /// No description provided for @moreDetailsOptional.
  ///
  /// In fr, this message translates to:
  /// **'Plus de détails (facultatif)'**
  String get moreDetailsOptional;

  /// No description provided for @storefront.
  ///
  /// In fr, this message translates to:
  /// **'Devanture'**
  String get storefront;

  /// No description provided for @photoWord.
  ///
  /// In fr, this message translates to:
  /// **'Photo'**
  String get photoWord;

  /// No description provided for @retakeStorefront.
  ///
  /// In fr, this message translates to:
  /// **'Reprendre la photo de la devanture'**
  String get retakeStorefront;

  /// No description provided for @takeStorefront.
  ///
  /// In fr, this message translates to:
  /// **'Prendre la photo de la devanture'**
  String get takeStorefront;

  /// No description provided for @positionNotFoundBare.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable'**
  String get positionNotFoundBare;

  /// No description provided for @positionSavedAccuracy.
  ///
  /// In fr, this message translates to:
  /// **'Position enregistrée (à {accuracy} m près)'**
  String positionSavedAccuracy(int accuracy);

  /// No description provided for @positionApproxAccuracy.
  ///
  /// In fr, this message translates to:
  /// **'Position approximative (à {accuracy} m près) : sortez à découvert'**
  String positionApproxAccuracy(int accuracy);

  /// No description provided for @refreshWord.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get refreshWord;

  /// No description provided for @otherEllipsis.
  ///
  /// In fr, this message translates to:
  /// **'Autre…'**
  String get otherEllipsis;

  /// No description provided for @productsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} produit} other{{count} produits}}'**
  String productsCount(int count);

  /// No description provided for @outOfStockCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} en rupture'**
  String outOfStockCount(int count);

  /// No description provided for @noStockout.
  ///
  /// In fr, this message translates to:
  /// **'aucune rupture'**
  String get noStockout;

  /// No description provided for @readOnDate.
  ///
  /// In fr, this message translates to:
  /// **'relevé le {date}'**
  String readOnDate(String date);

  /// No description provided for @productsRead.
  ///
  /// In fr, this message translates to:
  /// **'Produits relevés'**
  String get productsRead;

  /// No description provided for @readingsOffline.
  ///
  /// In fr, this message translates to:
  /// **'Relevés indisponibles hors connexion.'**
  String get readingsOffline;

  /// No description provided for @noReadingYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun relevé pour le moment : faites une visite avec un formulaire de relevé pour noter la présence, le stock et le prix des produits.'**
  String get noReadingYet;

  /// No description provided for @seeAllProducts.
  ///
  /// In fr, this message translates to:
  /// **'Voir les {count} produits'**
  String seeAllProducts(int count);

  /// No description provided for @allCount.
  ///
  /// In fr, this message translates to:
  /// **'Tous ({count})'**
  String allCount(int count);

  /// No description provided for @outOfStockParen.
  ///
  /// In fr, this message translates to:
  /// **'En rupture ({count})'**
  String outOfStockParen(int count);

  /// No description provided for @ourProductsCount.
  ///
  /// In fr, this message translates to:
  /// **'Nos produits ({count})'**
  String ourProductsCount(int count);

  /// No description provided for @competitorsCount.
  ///
  /// In fr, this message translates to:
  /// **'Concurrents ({count})'**
  String competitorsCount(int count);

  /// No description provided for @noProductHere.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit ici.'**
  String get noProductHere;

  /// No description provided for @lastVisits.
  ///
  /// In fr, this message translates to:
  /// **'Dernières visites'**
  String get lastVisits;

  /// No description provided for @visitsPlus30.
  ///
  /// In fr, this message translates to:
  /// **'30+ visites'**
  String get visitsPlus30;

  /// No description provided for @lastVisitOn.
  ///
  /// In fr, this message translates to:
  /// **'dernière le {date}'**
  String lastVisitOn(String date);

  /// No description provided for @visitPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo de la visite'**
  String get visitPhoto;

  /// No description provided for @rejectedLower.
  ///
  /// In fr, this message translates to:
  /// **'rejetée'**
  String get rejectedLower;

  /// No description provided for @seeAllVisits.
  ///
  /// In fr, this message translates to:
  /// **'Voir toutes les visites'**
  String get seeAllVisits;

  /// No description provided for @firstVisitNow.
  ///
  /// In fr, this message translates to:
  /// **'Faire la première visite maintenant ?'**
  String get firstVisitNow;

  /// No description provided for @firstVisitMessage.
  ///
  /// In fr, this message translates to:
  /// **'Vous êtes devant le commerce : relevez dès maintenant les produits, le stock et les prix.'**
  String get firstVisitMessage;

  /// No description provided for @freeVisitForm.
  ///
  /// In fr, this message translates to:
  /// **'Visite libre · {name}'**
  String freeVisitForm(String name);

  /// No description provided for @visitsHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des visites'**
  String get visitsHistory;

  /// No description provided for @myVisits.
  ///
  /// In fr, this message translates to:
  /// **'Mes visites'**
  String get myVisits;

  /// No description provided for @wholeTeam.
  ///
  /// In fr, this message translates to:
  /// **'Toute l’équipe'**
  String get wholeTeam;

  /// No description provided for @youHaventVisited.
  ///
  /// In fr, this message translates to:
  /// **'Vous n’avez pas encore visité ce point de vente.'**
  String get youHaventVisited;

  /// No description provided for @noVisitYetShort.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de visite.'**
  String get noVisitYetShort;

  /// No description provided for @seeMore.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus'**
  String get seeMore;

  /// No description provided for @readingsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} produit relevé} other{{count} produits relevés}}'**
  String readingsCount(int count);

  /// No description provided for @visitRejected.
  ///
  /// In fr, this message translates to:
  /// **'Visite rejetée : {reason}'**
  String visitRejected(String reason);

  /// No description provided for @teamForms.
  ///
  /// In fr, this message translates to:
  /// **'Formulaires de l’équipe'**
  String get teamForms;

  /// No description provided for @statsFromForms.
  ///
  /// In fr, this message translates to:
  /// **'D’après les formulaires remplis (visites et missions), champ par champ.'**
  String get statsFromForms;

  /// No description provided for @noFormInPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Aucun formulaire envoyé sur la période. Les chiffres apparaissent dès les premières visites ou missions.'**
  String get noFormInPeriod;

  /// No description provided for @acceptedFormsOnly.
  ///
  /// In fr, this message translates to:
  /// **'Formulaires acceptés seulement : un formulaire rejeté ne compte pas.'**
  String get acceptedFormsOnly;

  /// No description provided for @formsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} formulaire} other{{count} formulaires}}'**
  String formsCount(int count);

  /// No description provided for @seeQuestions.
  ///
  /// In fr, this message translates to:
  /// **'Voir les {count} questions'**
  String seeQuestions(int count);

  /// No description provided for @seeLess.
  ///
  /// In fr, this message translates to:
  /// **'Voir moins'**
  String get seeLess;

  /// No description provided for @repliesOutOf.
  ///
  /// In fr, this message translates to:
  /// **'{answered,plural, one{{answered} réponse sur {total}} other{{answered} réponses sur {total}}}'**
  String repliesOutOf(int answered, int total);

  /// No description provided for @average.
  ///
  /// In fr, this message translates to:
  /// **'moyenne {n}'**
  String average(String n);

  /// No description provided for @fromTo.
  ///
  /// In fr, this message translates to:
  /// **'de {min} à {max}'**
  String fromTo(String min, String max);

  /// No description provided for @yesRate.
  ///
  /// In fr, this message translates to:
  /// **'{rate} % de Oui'**
  String yesRate(String rate);

  /// No description provided for @yesNoCounts.
  ///
  /// In fr, this message translates to:
  /// **'Oui {yes} · Non {no}'**
  String yesNoCounts(String yes, String no);

  /// No description provided for @photosCount.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} photo} other{{count} photos}}'**
  String photosCount(int count);

  /// No description provided for @takenOutOf.
  ///
  /// In fr, this message translates to:
  /// **'{total,plural, one{prises sur {total} formulaire} other{prises sur {total} formulaires}}'**
  String takenOutOf(int total);

  /// No description provided for @freeAnswers.
  ///
  /// In fr, this message translates to:
  /// **'Réponses libres : à lire dans l’historique des visites.'**
  String get freeAnswers;

  /// No description provided for @stockoutRatio.
  ///
  /// In fr, this message translates to:
  /// **'rupture {out}/{checked}'**
  String stockoutRatio(int out, int checked);

  /// No description provided for @avgStock.
  ///
  /// In fr, this message translates to:
  /// **'stock moyen {q}'**
  String avgStock(String q);

  /// No description provided for @avgPrice.
  ///
  /// In fr, this message translates to:
  /// **'prix moyen {p}'**
  String avgPrice(String p);

  /// No description provided for @soldQty.
  ///
  /// In fr, this message translates to:
  /// **'vendu {q}'**
  String soldQty(String q);

  /// No description provided for @last7Days.
  ///
  /// In fr, this message translates to:
  /// **'7 derniers jours'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In fr, this message translates to:
  /// **'30 derniers jours'**
  String get last30Days;

  /// No description provided for @salesWord.
  ///
  /// In fr, this message translates to:
  /// **'Ventes'**
  String get salesWord;

  /// No description provided for @visitsWord.
  ///
  /// In fr, this message translates to:
  /// **'Visites'**
  String get visitsWord;

  /// No description provided for @productsWord.
  ///
  /// In fr, this message translates to:
  /// **'Produits'**
  String get productsWord;

  /// No description provided for @fromDeliveredPaid.
  ///
  /// In fr, this message translates to:
  /// **'D’après les commandes livrées ou payées.'**
  String get fromDeliveredPaid;

  /// No description provided for @ourProductsSold.
  ///
  /// In fr, this message translates to:
  /// **'Nos produits vendus'**
  String get ourProductsSold;

  /// No description provided for @fromVisitReadings.
  ///
  /// In fr, this message translates to:
  /// **'D’après les relevés de visite : ce que l’agent voit dans les commerces, pour nos produits et ceux des concurrents.'**
  String get fromVisitReadings;

  /// No description provided for @noProductReadingPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Aucun relevé produit sur la période. Pour suivre les ruptures et les prix, faites une visite avec un formulaire qui contient un « Relevé par produit ».'**
  String get noProductReadingPeriod;

  /// No description provided for @resoldByShops.
  ///
  /// In fr, this message translates to:
  /// **'Revendu par les commerces'**
  String get resoldByShops;

  /// No description provided for @ourProductsShort.
  ///
  /// In fr, this message translates to:
  /// **'Nos produits'**
  String get ourProductsShort;

  /// No description provided for @competitorsShort.
  ///
  /// In fr, this message translates to:
  /// **'Concurrents'**
  String get competitorsShort;

  /// No description provided for @fromResaleVisit.
  ///
  /// In fr, this message translates to:
  /// **'D’après la revente constatée en visite (mesure « Vendu » des relevés).'**
  String get fromResaleVisit;

  /// No description provided for @noOrderDeliveredPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande livrée ou payée sur la période : une commande compte comme vente une fois livrée.'**
  String get noOrderDeliveredPeriod;

  /// No description provided for @competitorSalesHint.
  ///
  /// In fr, this message translates to:
  /// **'Les ventes des concurrents se suivent avec les relevés produits en visite.'**
  String get competitorSalesHint;

  /// No description provided for @noOwnResale.
  ///
  /// In fr, this message translates to:
  /// **'Aucune revente de nos produits relevée sur la période.'**
  String get noOwnResale;

  /// No description provided for @noCompetitorResale.
  ///
  /// In fr, this message translates to:
  /// **'Aucune revente de la concurrence relevée sur la période (mesure « Vendu » des relevés).'**
  String get noCompetitorResale;

  /// No description provided for @mostOrdered.
  ///
  /// In fr, this message translates to:
  /// **'Les plus commandés'**
  String get mostOrdered;

  /// No description provided for @mostSold.
  ///
  /// In fr, this message translates to:
  /// **'Les plus vendus'**
  String get mostSold;

  /// No description provided for @leastOrdered.
  ///
  /// In fr, this message translates to:
  /// **'Les moins commandés'**
  String get leastOrdered;

  /// No description provided for @leastSold.
  ///
  /// In fr, this message translates to:
  /// **'Les moins vendus'**
  String get leastSold;

  /// No description provided for @soldWord.
  ///
  /// In fr, this message translates to:
  /// **'Vendu'**
  String get soldWord;

  /// No description provided for @deliveredOrPaid.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} livrée ou payée} other{{count} livrées ou payées}}'**
  String deliveredOrPaid(int count);

  /// No description provided for @collectedWord.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé'**
  String get collectedWord;

  /// No description provided for @toCollectAmount.
  ///
  /// In fr, this message translates to:
  /// **'À encaisser : {amount}'**
  String toCollectAmount(String amount);

  /// No description provided for @toDeliverWord.
  ///
  /// In fr, this message translates to:
  /// **'À livrer'**
  String get toDeliverWord;

  /// No description provided for @cancelledWord.
  ///
  /// In fr, this message translates to:
  /// **'Annulées'**
  String get cancelledWord;

  /// No description provided for @stockoutRateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Taux de rupture'**
  String get stockoutRateLabel;

  /// No description provided for @percentValue.
  ///
  /// In fr, this message translates to:
  /// **'{rate} %'**
  String percentValue(String rate);

  /// No description provided for @outOfReadings.
  ///
  /// In fr, this message translates to:
  /// **'{a} sur {b} relevés'**
  String outOfReadings(String a, String b);

  /// No description provided for @visitsWithReading.
  ///
  /// In fr, this message translates to:
  /// **'{n} visites avec relevé'**
  String visitsWithReading(String n);

  /// No description provided for @resoldOurs.
  ///
  /// In fr, this message translates to:
  /// **'Revendu (nos produits)'**
  String get resoldOurs;

  /// No description provided for @competitionValue.
  ///
  /// In fr, this message translates to:
  /// **'Concurrence : {v}'**
  String competitionValue(String v);

  /// No description provided for @lossesWord.
  ///
  /// In fr, this message translates to:
  /// **'Pertes'**
  String get lossesWord;

  /// No description provided for @unitsOurs.
  ///
  /// In fr, this message translates to:
  /// **'unités (nos produits)'**
  String get unitsOurs;

  /// No description provided for @currentStockouts.
  ///
  /// In fr, this message translates to:
  /// **'Ruptures en cours'**
  String get currentStockouts;

  /// No description provided for @noCurrentStockout.
  ///
  /// In fr, this message translates to:
  /// **'Aucune rupture en cours sur la période.'**
  String get noCurrentStockout;

  /// No description provided for @seeStockouts.
  ///
  /// In fr, this message translates to:
  /// **'Voir les {count} ruptures'**
  String seeStockouts(int count);

  /// No description provided for @mostOftenOut.
  ///
  /// In fr, this message translates to:
  /// **'Produits les plus souvent en rupture'**
  String get mostOftenOut;

  /// No description provided for @rateRatio.
  ///
  /// In fr, this message translates to:
  /// **'{rate} % ({out}/{checked})'**
  String rateRatio(String rate, String out, String checked);

  /// No description provided for @priceVsCompetition.
  ///
  /// In fr, this message translates to:
  /// **'Prix face à la concurrence'**
  String get priceVsCompetition;

  /// No description provided for @usPrice.
  ///
  /// In fr, this message translates to:
  /// **'Nous : {v} FCFA'**
  String usPrice(String v);

  /// No description provided for @competitionPrice.
  ///
  /// In fr, this message translates to:
  /// **'Concurrence : {v} FCFA'**
  String competitionPrice(String v);

  /// No description provided for @samePrice.
  ///
  /// In fr, this message translates to:
  /// **'Même prix moyen'**
  String get samePrice;

  /// No description provided for @wePricier.
  ///
  /// In fr, this message translates to:
  /// **'Nous sommes {pct} % plus chers'**
  String wePricier(String pct);

  /// No description provided for @weCheaper.
  ///
  /// In fr, this message translates to:
  /// **'Nous sommes {pct} % moins chers'**
  String weCheaper(String pct);

  /// No description provided for @ourProduct.
  ///
  /// In fr, this message translates to:
  /// **'Notre produit'**
  String get ourProduct;

  /// No description provided for @noSaleDeliveredPaid.
  ///
  /// In fr, this message translates to:
  /// **'Aucune vente livrée ou payée'**
  String get noSaleDeliveredPaid;

  /// No description provided for @soldOfWhichCollected.
  ///
  /// In fr, this message translates to:
  /// **'{sold} vendus, dont {paid} encaissés'**
  String soldOfWhichCollected(String sold, String paid);

  /// No description provided for @noFormSent.
  ///
  /// In fr, this message translates to:
  /// **'Aucun formulaire envoyé'**
  String get noFormSent;

  /// No description provided for @noStockoutSpotted.
  ///
  /// In fr, this message translates to:
  /// **'Aucune rupture repérée'**
  String get noStockoutSpotted;

  /// No description provided for @stockoutsSpotted.
  ///
  /// In fr, this message translates to:
  /// **'{count,plural, one{{count} rupture repérée en rayon} other{{count} ruptures repérées en rayon}}'**
  String stockoutsSpotted(int count);

  /// No description provided for @inBriefDays.
  ///
  /// In fr, this message translates to:
  /// **'En bref, sur {days} jours'**
  String inBriefDays(int days);

  /// No description provided for @reportProduct.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un produit'**
  String get reportProduct;

  /// No description provided for @reportIntro.
  ///
  /// In fr, this message translates to:
  /// **'Un produit concurrent que vous voyez dans un commerce n’est pas au catalogue ? Signalez-le : l’administrateur l’ajoute, puis vous pourrez le relever pendant vos visites.'**
  String get reportIntro;

  /// No description provided for @nothingReportedYet.
  ///
  /// In fr, this message translates to:
  /// **'Vous n’avez encore rien signalé.'**
  String get nothingReportedYet;

  /// No description provided for @addedToCatalogue.
  ///
  /// In fr, this message translates to:
  /// **'Ajouté au catalogue'**
  String get addedToCatalogue;

  /// No description provided for @notRetained.
  ///
  /// In fr, this message translates to:
  /// **'Non retenu : {reason}'**
  String notRetained(String reason);

  /// No description provided for @awaitingAdmin.
  ///
  /// In fr, this message translates to:
  /// **'En attente de l’administrateur'**
  String get awaitingAdmin;

  /// No description provided for @notRetainedShort.
  ///
  /// In fr, this message translates to:
  /// **'Non retenu'**
  String get notRetainedShort;

  /// No description provided for @awaitingShort.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get awaitingShort;

  /// No description provided for @reportPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Signalement · {name}'**
  String reportPrefix(String name);

  /// No description provided for @reportSavedQueued.
  ///
  /// In fr, this message translates to:
  /// **'Signalement enregistré sur le téléphone : envoyé au retour du réseau.'**
  String get reportSavedQueued;

  /// No description provided for @thanksAdminReview.
  ///
  /// In fr, this message translates to:
  /// **'Merci ! L’administrateur va l’examiner.'**
  String get thanksAdminReview;

  /// No description provided for @alreadyInCatalogue.
  ///
  /// In fr, this message translates to:
  /// **'{label} est déjà au catalogue : inutile de le signaler. Relevez-le pendant vos visites (présence, stock, prix).'**
  String alreadyInCatalogue(String label);

  /// No description provided for @gotItWord.
  ///
  /// In fr, this message translates to:
  /// **'Compris'**
  String get gotItWord;

  /// No description provided for @describeCompetitor.
  ///
  /// In fr, this message translates to:
  /// **'Un produit concurrent absent du catalogue : décrivez-le, l’administrateur l’ajoutera.'**
  String get describeCompetitor;

  /// No description provided for @seenAtShop.
  ///
  /// In fr, this message translates to:
  /// **'Vu chez {name}. Décrivez-le, l’administrateur l’ajoutera au catalogue.'**
  String seenAtShop(String name);

  /// No description provided for @productNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nom du produit *'**
  String get productNameLabel;

  /// No description provided for @productNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Youzou Cola'**
  String get productNameHint;

  /// No description provided for @newFormatOf.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau format de {name}'**
  String newFormatOf(String name);

  /// No description provided for @notNewFormat.
  ///
  /// In fr, this message translates to:
  /// **'Ce n’est pas un nouveau format'**
  String get notNewFormat;

  /// No description provided for @formatLabel.
  ///
  /// In fr, this message translates to:
  /// **'Format'**
  String get formatLabel;

  /// No description provided for @brandLabel.
  ///
  /// In fr, this message translates to:
  /// **'Marque'**
  String get brandLabel;

  /// No description provided for @categoryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get categoryLabel;

  /// No description provided for @categoryHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : Boissons'**
  String get categoryHint;

  /// No description provided for @productPhoto.
  ///
  /// In fr, this message translates to:
  /// **'Photo du produit'**
  String get productPhoto;

  /// No description provided for @noteOptional.
  ///
  /// In fr, this message translates to:
  /// **'Remarque (facultatif)'**
  String get noteOptional;

  /// No description provided for @noteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : vendu 250 FCFA, très demandé'**
  String get noteHint;

  /// No description provided for @sendReport.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get sendReport;

  /// No description provided for @alreadyInCatalogueQ.
  ///
  /// In fr, this message translates to:
  /// **'Déjà au catalogue : est-ce l’un d’eux ?'**
  String get alreadyInCatalogueQ;

  /// No description provided for @otherFormat.
  ///
  /// In fr, this message translates to:
  /// **'Autre format'**
  String get otherFormat;

  /// No description provided for @noneMatchesNew.
  ///
  /// In fr, this message translates to:
  /// **'Aucun ne correspond ? Continuez : c’est un nouveau produit.'**
  String get noneMatchesNew;

  /// No description provided for @signInTitle.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Avec le numéro de téléphone et le mot de passe fournis par votre structure.'**
  String get signInSubtitle;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneNumberLabel;

  /// No description provided for @enterYourPhone.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre numéro de téléphone'**
  String get enterYourPhone;

  /// No description provided for @showPassword.
  ///
  /// In fr, this message translates to:
  /// **'Afficher le mot de passe'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In fr, this message translates to:
  /// **'Masquer le mot de passe'**
  String get hidePassword;

  /// No description provided for @enterYourPassword.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre mot de passe'**
  String get enterYourPassword;

  /// No description provided for @signInButton.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get signInButton;

  /// No description provided for @forgotPasswordNote.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ou pas encore de compte ? Votre structure crée et réinitialise les accès.'**
  String get forgotPasswordNote;

  /// No description provided for @appInstalledHome.
  ///
  /// In fr, this message translates to:
  /// **'PerformX est installée sur votre écran d’accueil.'**
  String get appInstalledHome;

  /// No description provided for @installPerformx.
  ///
  /// In fr, this message translates to:
  /// **'Installer PerformX'**
  String get installPerformx;

  /// No description provided for @installAppIntro.
  ///
  /// In fr, this message translates to:
  /// **'PerformX s’ouvrira depuis l’écran d’accueil, en plein écran, comme une app.'**
  String get installAppIntro;

  /// No description provided for @installIosStep1.
  ///
  /// In fr, this message translates to:
  /// **'Dans Safari, touchez Partager (le carré avec une flèche).'**
  String get installIosStep1;

  /// No description provided for @installIosStep2.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez « Sur l’écran d’accueil », puis « Ajouter ».'**
  String get installIosStep2;

  /// No description provided for @installAndroidStep1.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrez le menu du navigateur (⋮ ou ⋯).'**
  String get installAndroidStep1;

  /// No description provided for @installAndroidStep2.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez « Installer l’application » ou « Ajouter à l’écran d’accueil ».'**
  String get installAndroidStep2;

  /// No description provided for @installCardSub.
  ///
  /// In fr, this message translates to:
  /// **'Sur l’écran d’accueil, comme une app'**
  String get installCardSub;

  /// No description provided for @installLinkLabel.
  ///
  /// In fr, this message translates to:
  /// **'Installer l’app sur cet appareil'**
  String get installLinkLabel;

  /// No description provided for @onboardSkip.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get onboardSkip;

  /// No description provided for @onboardNext.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get onboardNext;

  /// No description provided for @onboardStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get onboardStart;

  /// No description provided for @onboardPageOf.
  ///
  /// In fr, this message translates to:
  /// **'Page {current} sur {total}'**
  String onboardPageOf(int current, int total);

  /// No description provided for @onboardLocationTitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre journée, en un geste'**
  String get onboardLocationTitle;

  /// No description provided for @onboardLocationBody.
  ///
  /// In fr, this message translates to:
  /// **'Démarrez votre journée dans votre zone : votre position est partagée avec votre équipe pendant le travail, jamais en dehors.'**
  String get onboardLocationBody;

  /// No description provided for @onboardMissionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos missions sur le terrain'**
  String get onboardMissionsTitle;

  /// No description provided for @onboardMissionsBody.
  ///
  /// In fr, this message translates to:
  /// **'Consultez vos objectifs, remplissez vos formulaires même sans réseau et suivez votre progression en direct.'**
  String get onboardMissionsBody;

  /// No description provided for @onboardTeamTitle.
  ///
  /// In fr, this message translates to:
  /// **'Toute l’équipe, en temps réel'**
  String get onboardTeamTitle;

  /// No description provided for @onboardTeamBody.
  ///
  /// In fr, this message translates to:
  /// **'Votre chef d’équipe vous accompagne : zones, alertes et messages arrivent aussitôt sur votre téléphone.'**
  String get onboardTeamBody;

  /// No description provided for @orderStatusTaken.
  ///
  /// In fr, this message translates to:
  /// **'Prise'**
  String get orderStatusTaken;

  /// No description provided for @orderStatusDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get orderStatusDelivered;

  /// No description provided for @orderStatusPaid.
  ///
  /// In fr, this message translates to:
  /// **'Payée'**
  String get orderStatusPaid;

  /// No description provided for @orderStatusCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Annulée'**
  String get orderStatusCancelled;

  /// No description provided for @orderNoun.
  ///
  /// In fr, this message translates to:
  /// **'Commande'**
  String get orderNoun;

  /// No description provided for @ordersWord.
  ///
  /// In fr, this message translates to:
  /// **'Commandes'**
  String get ordersWord;

  /// No description provided for @totalWord.
  ///
  /// In fr, this message translates to:
  /// **'Total'**
  String get totalWord;

  /// No description provided for @alreadyPaid.
  ///
  /// In fr, this message translates to:
  /// **'Déjà payé'**
  String get alreadyPaid;

  /// No description provided for @remainingToPay.
  ///
  /// In fr, this message translates to:
  /// **'Reste à payer'**
  String get remainingToPay;

  /// No description provided for @markDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Marquer livrée'**
  String get markDelivered;

  /// No description provided for @deliveredAndPaid.
  ///
  /// In fr, this message translates to:
  /// **'Livrée et payée'**
  String get deliveredAndPaid;

  /// No description provided for @markPaid.
  ///
  /// In fr, this message translates to:
  /// **'Marquer payée'**
  String get markPaid;

  /// No description provided for @cancelOrder.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la commande'**
  String get cancelOrder;

  /// No description provided for @shareReceiptLabel.
  ///
  /// In fr, this message translates to:
  /// **'Partager le reçu'**
  String get shareReceiptLabel;

  /// No description provided for @reorderLabel.
  ///
  /// In fr, this message translates to:
  /// **'Commander à nouveau'**
  String get reorderLabel;

  /// No description provided for @historyWord.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get historyWord;

  /// No description provided for @reasonHintOrder.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : le client a changé d’avis'**
  String get reasonHintOrder;

  /// No description provided for @theTruck.
  ///
  /// In fr, this message translates to:
  /// **'le camion'**
  String get theTruck;

  /// No description provided for @atLeastOneQty.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez la quantité d’au moins un produit.'**
  String get atLeastOneQty;

  /// No description provided for @validateOrderQ.
  ///
  /// In fr, this message translates to:
  /// **'Valider la commande ?'**
  String get validateOrderQ;

  /// No description provided for @validateWord.
  ///
  /// In fr, this message translates to:
  /// **'Valider'**
  String get validateWord;

  /// No description provided for @validateOrder.
  ///
  /// In fr, this message translates to:
  /// **'Valider la commande'**
  String get validateOrder;

  /// No description provided for @orderSavedQueued.
  ///
  /// In fr, this message translates to:
  /// **'Commande enregistrée sur le téléphone : elle sera envoyée au retour du réseau.'**
  String get orderSavedQueued;

  /// No description provided for @noPriceListDefined.
  ///
  /// In fr, this message translates to:
  /// **'Aucun type de client n’est défini : demandez à votre administrateur de fixer les prix.'**
  String get noPriceListDefined;

  /// No description provided for @orderNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : livrer avant midi'**
  String get orderNoteHint;

  /// No description provided for @thisOutlet.
  ///
  /// In fr, this message translates to:
  /// **'ce point de vente'**
  String get thisOutlet;

  /// No description provided for @noOrderYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de commande.'**
  String get noOrderYet;

  /// No description provided for @noOrderYetHint.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de commande : touchez « Commander » en haut de la fiche.'**
  String get noOrderYetHint;

  /// No description provided for @orderNowStatus.
  ///
  /// In fr, this message translates to:
  /// **'Commande {status}.'**
  String orderNowStatus(String status);

  /// No description provided for @cancelledReason.
  ///
  /// In fr, this message translates to:
  /// **'Annulée : {reason}'**
  String cancelledReason(String reason);

  /// No description provided for @directSaleFrom.
  ///
  /// In fr, this message translates to:
  /// **'Vente directe depuis {van} : livrée sur place.'**
  String directSaleFrom(String van);

  /// No description provided for @saleRef.
  ///
  /// In fr, this message translates to:
  /// **'Vente {reference}'**
  String saleRef(String reference);

  /// No description provided for @quotedComment.
  ///
  /// In fr, this message translates to:
  /// **'« {comment} »'**
  String quotedComment(String comment);

  /// No description provided for @ordersWithName.
  ///
  /// In fr, this message translates to:
  /// **'Commandes · {name}'**
  String ordersWithName(String name);

  /// No description provided for @orderSavedRef.
  ///
  /// In fr, this message translates to:
  /// **'Commande {reference} enregistrée.'**
  String orderSavedRef(String reference);

  /// No description provided for @noPriceForType.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit n’a de prix pour le type « {type} ». Demandez à votre administrateur de les fixer.'**
  String noPriceForType(String type);

  /// No description provided for @reorderIntro.
  ///
  /// In fr, this message translates to:
  /// **'Reprise de {reference} : vérifiez les quantités. Les prix sont ceux du jour.'**
  String reorderIntro(String reference);

  /// No description provided for @priceListPrompt.
  ///
  /// In fr, this message translates to:
  /// **'Tarif {type} · saisissez les quantités commandées.'**
  String priceListPrompt(String type);

  /// No description provided for @validateMoney.
  ///
  /// In fr, this message translates to:
  /// **'Valider · {amount}'**
  String validateMoney(String amount);

  /// No description provided for @toDeliverN.
  ///
  /// In fr, this message translates to:
  /// **'{open} à livrer'**
  String toDeliverN(int open);

  /// No description provided for @lastOnDate.
  ///
  /// In fr, this message translates to:
  /// **'dernière le {date}'**
  String lastOnDate(String date);

  /// No description provided for @seeAllOrders.
  ///
  /// In fr, this message translates to:
  /// **'Voir les {count} commandes'**
  String seeAllOrders(int count);

  /// No description provided for @orderConfirmMsg.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} produit pour {money} chez {outlet}.} other{{count} produits pour {money} chez {outlet}.}}'**
  String orderConfirmMsg(int count, String money, String outlet);

  /// No description provided for @orderGoneRemoved.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{Plus proposé à ce point de vente, retiré : {list}.} other{Plus proposés à ce point de vente, retirés : {list}.}}'**
  String orderGoneRemoved(int count, String list);

  /// No description provided for @ordersCountLabel.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} commande} other{{count} commandes}}'**
  String ordersCountLabel(int count);

  /// No description provided for @priceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Tarif {name}'**
  String priceLabel(String name);

  /// No description provided for @paymentCash.
  ///
  /// In fr, this message translates to:
  /// **'Espèces'**
  String get paymentCash;

  /// No description provided for @paymentMobileMoney.
  ///
  /// In fr, this message translates to:
  /// **'Mobile money'**
  String get paymentMobileMoney;

  /// No description provided for @paymentBank.
  ///
  /// In fr, this message translates to:
  /// **'Virement'**
  String get paymentBank;

  /// No description provided for @vanTabLoads.
  ///
  /// In fr, this message translates to:
  /// **'Approvisionnements'**
  String get vanTabLoads;

  /// No description provided for @vanTabTransfers.
  ///
  /// In fr, this message translates to:
  /// **'Dépannages'**
  String get vanTabTransfers;

  /// No description provided for @vanTabLosses.
  ///
  /// In fr, this message translates to:
  /// **'Casse ou perte'**
  String get vanTabLosses;

  /// No description provided for @vanTabUnloads.
  ///
  /// In fr, this message translates to:
  /// **'Retours au dépôt'**
  String get vanTabUnloads;

  /// No description provided for @scanColleagueCode.
  ///
  /// In fr, this message translates to:
  /// **'Scanner le code du collègue'**
  String get scanColleagueCode;

  /// No description provided for @aimAtCode.
  ///
  /// In fr, this message translates to:
  /// **'Visez le code affiché sur le téléphone du collègue.'**
  String get aimAtCode;

  /// No description provided for @saleNoun.
  ///
  /// In fr, this message translates to:
  /// **'Vente'**
  String get saleNoun;

  /// No description provided for @paymentNoun.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get paymentNoun;

  /// No description provided for @returnToDepot.
  ///
  /// In fr, this message translates to:
  /// **'Retour au dépôt'**
  String get returnToDepot;

  /// No description provided for @loadReceipt.
  ///
  /// In fr, this message translates to:
  /// **'Réception du chargement'**
  String get loadReceipt;

  /// No description provided for @receiptShareText.
  ///
  /// In fr, this message translates to:
  /// **'Reçu {reference} · {outlet}'**
  String receiptShareText(String reference, String outlet);

  /// No description provided for @notEnoughInVan.
  ///
  /// In fr, this message translates to:
  /// **'Pas assez de « {product} » dans le camion : {qty}.'**
  String notEnoughInVan(String product, String qty);

  /// No description provided for @paidOverTotal.
  ///
  /// In fr, this message translates to:
  /// **'Le montant payé dépasse le total.'**
  String get paidOverTotal;

  /// No description provided for @noCreditFullPay.
  ///
  /// In fr, this message translates to:
  /// **'Ce client n’a pas droit au crédit : la vente doit être payée en entier.'**
  String get noCreditFullPay;

  /// No description provided for @creditAtMost.
  ///
  /// In fr, this message translates to:
  /// **'Crédit possible pour ce client : {amount} au plus.'**
  String creditAtMost(String amount);

  /// No description provided for @giveOutOfZoneReason.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez le motif de cette vente hors zone.'**
  String get giveOutOfZoneReason;

  /// No description provided for @validateSaleQ.
  ///
  /// In fr, this message translates to:
  /// **'Valider la vente ?'**
  String get validateSaleQ;

  /// No description provided for @saleAtOutlet.
  ///
  /// In fr, this message translates to:
  /// **'{money} chez {outlet}.'**
  String saleAtOutlet(String money, String outlet);

  /// No description provided for @paidWithMethod.
  ///
  /// In fr, this message translates to:
  /// **'Payé : {money} ({method}).'**
  String paidWithMethod(String money, String method);

  /// No description provided for @onCreditSentence.
  ///
  /// In fr, this message translates to:
  /// **'À crédit : {amount}.'**
  String onCreditSentence(String amount);

  /// No description provided for @validateSale.
  ///
  /// In fr, this message translates to:
  /// **'Valider la vente'**
  String get validateSale;

  /// No description provided for @saleSavedQueued.
  ///
  /// In fr, this message translates to:
  /// **'Vente enregistrée sur le téléphone : elle sera envoyée au retour du réseau.'**
  String get saleSavedQueued;

  /// No description provided for @saleSavedRef.
  ///
  /// In fr, this message translates to:
  /// **'Vente {reference} enregistrée.'**
  String saleSavedRef(String reference);

  /// No description provided for @noVanAssigned.
  ///
  /// In fr, this message translates to:
  /// **'Aucun camion ne vous est affecté : vous ne pouvez pas vendre directement. Demandez à votre responsable.'**
  String get noVanAssigned;

  /// No description provided for @noPriceForTypeShort.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit n’a de prix pour le type « {type} ».'**
  String noPriceForTypeShort(String type);

  /// No description provided for @outOfSectorNoZone.
  ///
  /// In fr, this message translates to:
  /// **'Client hors de votre secteur : vente possible seulement sur place, avec un motif. Vos chefs sont prévenus.'**
  String get outOfSectorNoZone;

  /// No description provided for @outOfSectorZone.
  ///
  /// In fr, this message translates to:
  /// **'Client hors de votre secteur (zone {zone}) : vente possible seulement sur place, avec un motif. Vos chefs sont prévenus.'**
  String outOfSectorZone(String zone);

  /// No description provided for @outOfZoneReasonLabel.
  ///
  /// In fr, this message translates to:
  /// **'Motif de la vente hors zone *'**
  String get outOfZoneReasonLabel;

  /// No description provided for @outOfZoneReasonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : rupture urgente, son commercial est absent'**
  String get outOfZoneReasonHint;

  /// No description provided for @salePricePrompt.
  ///
  /// In fr, this message translates to:
  /// **'Tarif {type} · {van}. Saisissez les quantités vendues.'**
  String salePricePrompt(String type, String van);

  /// No description provided for @vanNoProductForClient.
  ///
  /// In fr, this message translates to:
  /// **'Votre camion ne contient aucun produit proposé à ce client.'**
  String get vanNoProductForClient;

  /// No description provided for @pricePerUnitVan.
  ///
  /// In fr, this message translates to:
  /// **'{price} / {unit} · camion : {qty}'**
  String pricePerUnitVan(String price, String unit, String qty);

  /// No description provided for @paymentTotal.
  ///
  /// In fr, this message translates to:
  /// **'Paiement · total {amount}'**
  String paymentTotal(String amount);

  /// No description provided for @paidNow.
  ///
  /// In fr, this message translates to:
  /// **'Payé maintenant'**
  String get paidNow;

  /// No description provided for @onCreditAmount.
  ///
  /// In fr, this message translates to:
  /// **'À crédit : {amount}'**
  String onCreditAmount(String amount);

  /// No description provided for @paidInFull.
  ///
  /// In fr, this message translates to:
  /// **'Payée en entier'**
  String get paidInFull;

  /// No description provided for @noCreditForClient.
  ///
  /// In fr, this message translates to:
  /// **'Ce client n’a pas droit au crédit.'**
  String get noCreditForClient;

  /// No description provided for @creditAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Crédit possible : {amount}'**
  String creditAvailable(String amount);

  /// No description provided for @alreadyOwes.
  ///
  /// In fr, this message translates to:
  /// **' · doit déjà {amount}'**
  String alreadyOwes(String amount);

  /// No description provided for @sellToClient.
  ///
  /// In fr, this message translates to:
  /// **'Vendre à un client'**
  String get sellToClient;

  /// No description provided for @clientName.
  ///
  /// In fr, this message translates to:
  /// **'Nom du client'**
  String get clientName;

  /// No description provided for @theClosest.
  ///
  /// In fr, this message translates to:
  /// **'Les plus proches'**
  String get theClosest;

  /// No description provided for @resultsWord.
  ///
  /// In fr, this message translates to:
  /// **'Résultats'**
  String get resultsWord;

  /// No description provided for @noClientNearby.
  ///
  /// In fr, this message translates to:
  /// **'Aucun de vos clients n’est proche. Cherchez-le par son nom.'**
  String get noClientNearby;

  /// No description provided for @noClientMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun de vos clients ne correspond.'**
  String get noClientMatch;

  /// No description provided for @outOfSectorSale.
  ///
  /// In fr, this message translates to:
  /// **'Client d’un autre secteur ? Vente hors zone'**
  String get outOfSectorSale;

  /// No description provided for @creditAndPayments.
  ///
  /// In fr, this message translates to:
  /// **'Crédit et paiements'**
  String get creditAndPayments;

  /// No description provided for @owesWord.
  ///
  /// In fr, this message translates to:
  /// **'Doit'**
  String get owesWord;

  /// No description provided for @creditPossible.
  ///
  /// In fr, this message translates to:
  /// **'Crédit possible'**
  String get creditPossible;

  /// No description provided for @noCredit.
  ///
  /// In fr, this message translates to:
  /// **'Pas de crédit'**
  String get noCredit;

  /// No description provided for @creditLimitLabel.
  ///
  /// In fr, this message translates to:
  /// **'Plafond : {amount}'**
  String creditLimitLabel(String amount);

  /// No description provided for @collectPayment.
  ///
  /// In fr, this message translates to:
  /// **'Encaisser un paiement'**
  String get collectPayment;

  /// No description provided for @enterAmountReceived.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez le montant reçu.'**
  String get enterAmountReceived;

  /// No description provided for @clientOwesOnly.
  ///
  /// In fr, this message translates to:
  /// **'Le client ne doit que {amount} : vérifiez le montant.'**
  String clientOwesOnly(String amount);

  /// No description provided for @paymentSavedQueued.
  ///
  /// In fr, this message translates to:
  /// **'Paiement enregistré sur le téléphone : envoyé au retour du réseau.'**
  String get paymentSavedQueued;

  /// No description provided for @paymentSavedAmount.
  ///
  /// In fr, this message translates to:
  /// **'Paiement de {amount} enregistré.'**
  String paymentSavedAmount(String amount);

  /// No description provided for @paymentOf.
  ///
  /// In fr, this message translates to:
  /// **'Paiement de {name}'**
  String paymentOf(String name);

  /// No description provided for @owesSettleOldest.
  ///
  /// In fr, this message translates to:
  /// **'Doit {amount} : le paiement règle ses ventes, les plus anciennes d’abord.'**
  String owesSettleOldest(String amount);

  /// No description provided for @amountReceived.
  ///
  /// In fr, this message translates to:
  /// **'Montant reçu'**
  String get amountReceived;

  /// No description provided for @savePayment.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer le paiement'**
  String get savePayment;

  /// No description provided for @myVanTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon camion'**
  String get myVanTitle;

  /// No description provided for @noVanHome.
  ///
  /// In fr, this message translates to:
  /// **'Aucun camion ne vous est affecté. Demandez à votre responsable de vous en confier un.'**
  String get noVanHome;

  /// No description provided for @theDepot.
  ///
  /// In fr, this message translates to:
  /// **'le dépôt'**
  String get theDepot;

  /// No description provided for @outOfZoneSale.
  ///
  /// In fr, this message translates to:
  /// **'Vente hors zone'**
  String get outOfZoneSale;

  /// No description provided for @vanHistorySub.
  ///
  /// In fr, this message translates to:
  /// **'Ventes, approvisionnements, dépannages, casse, retours'**
  String get vanHistorySub;

  /// No description provided for @otherActions.
  ///
  /// In fr, this message translates to:
  /// **'Autres actions'**
  String get otherActions;

  /// No description provided for @requestTransfer.
  ///
  /// In fr, this message translates to:
  /// **'Demander un dépannage'**
  String get requestTransfer;

  /// No description provided for @loadToConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Chargement à confirmer'**
  String get loadToConfirm;

  /// No description provided for @checkAndConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier et confirmer'**
  String get checkAndConfirm;

  /// No description provided for @onCredit.
  ///
  /// In fr, this message translates to:
  /// **'À crédit'**
  String get onCredit;

  /// No description provided for @handInCashHint.
  ///
  /// In fr, this message translates to:
  /// **'Remettez l’argent liquide à votre responsable en fin de journée.'**
  String get handInCashHint;

  /// No description provided for @inTheTruck.
  ///
  /// In fr, this message translates to:
  /// **'Dans le camion'**
  String get inTheTruck;

  /// No description provided for @truckEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Le camion est vide. Votre responsable prépare votre chargement depuis le dépôt.'**
  String get truckEmpty;

  /// No description provided for @allSold.
  ///
  /// In fr, this message translates to:
  /// **'Tout est vendu : bravo ! Votre responsable peut recharger le camion.'**
  String get allSold;

  /// No description provided for @noProductMatch.
  ///
  /// In fr, this message translates to:
  /// **'Aucun produit ne correspond.'**
  String get noProductMatch;

  /// No description provided for @soldOverStock.
  ///
  /// In fr, this message translates to:
  /// **'En rouge : vendu plus que le stock connu. Votre responsable vérifiera.'**
  String get soldOverStock;

  /// No description provided for @soonEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Bientôt vide'**
  String get soonEmpty;

  /// No description provided for @soldOutWord.
  ///
  /// In fr, this message translates to:
  /// **'Épuisé'**
  String get soldOutWord;

  /// No description provided for @allSoldToday.
  ///
  /// In fr, this message translates to:
  /// **'Tout vendu aujourd’hui'**
  String get allSoldToday;

  /// No description provided for @dayRemaining.
  ///
  /// In fr, this message translates to:
  /// **'Reste de la journée'**
  String get dayRemaining;

  /// No description provided for @confirmReceiptQ.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la réception ?'**
  String get confirmReceiptQ;

  /// No description provided for @confirmWord.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get confirmWord;

  /// No description provided for @receiptSavedQueued.
  ///
  /// In fr, this message translates to:
  /// **'Réception enregistrée : elle sera envoyée au retour du réseau.'**
  String get receiptSavedQueued;

  /// No description provided for @loadReceived.
  ///
  /// In fr, this message translates to:
  /// **'Chargement reçu : votre stock est à jour.'**
  String get loadReceived;

  /// No description provided for @loadAlreadyDone.
  ///
  /// In fr, this message translates to:
  /// **'Ce chargement est déjà traité.'**
  String get loadAlreadyDone;

  /// No description provided for @loadNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : 2 bouteilles cassées'**
  String get loadNoteHint;

  /// No description provided for @confirmReceipt.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la réception'**
  String get confirmReceipt;

  /// No description provided for @giveLossReason.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez le motif : casse, vol, produit périmé…'**
  String get giveLossReason;

  /// No description provided for @declareOverStock.
  ///
  /// In fr, this message translates to:
  /// **'Vous déclarez plus que le stock du camion : vérifiez.'**
  String get declareOverStock;

  /// No description provided for @declareBreakageQ.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer la casse ?'**
  String get declareBreakageQ;

  /// No description provided for @declareReturnQ.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer le retour ?'**
  String get declareReturnQ;

  /// No description provided for @managerConfirmsDepot.
  ///
  /// In fr, this message translates to:
  /// **'Votre responsable confirmera à l’arrivée au dépôt.'**
  String get managerConfirmsDepot;

  /// No description provided for @breakageDeclared.
  ///
  /// In fr, this message translates to:
  /// **'Casse déclarée : votre stock est à jour.'**
  String get breakageDeclared;

  /// No description provided for @returnDeclared.
  ///
  /// In fr, this message translates to:
  /// **'Retour déclaré : en attente de confirmation au dépôt.'**
  String get returnDeclared;

  /// No description provided for @lossIntro.
  ///
  /// In fr, this message translates to:
  /// **'Produits cassés, perdus, volés ou périmés : ils sortent de votre stock.'**
  String get lossIntro;

  /// No description provided for @unloadIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous rapportez au dépôt. Tout le stock restant est proposé : retirez ce que vous gardez.'**
  String get unloadIntro;

  /// No description provided for @depotWord.
  ///
  /// In fr, this message translates to:
  /// **'Dépôt'**
  String get depotWord;

  /// No description provided for @lossNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : casier tombé du camion'**
  String get lossNoteHint;

  /// No description provided for @unloadNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : invendus du jour'**
  String get unloadNoteHint;

  /// No description provided for @declareBreakage.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer la casse'**
  String get declareBreakage;

  /// No description provided for @declareReturn.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer le retour'**
  String get declareReturn;

  /// No description provided for @declareWord.
  ///
  /// In fr, this message translates to:
  /// **'Déclarer'**
  String get declareWord;

  /// No description provided for @returnPending.
  ///
  /// In fr, this message translates to:
  /// **'Retour vers {depot} déclaré à {time} : en attente de confirmation par votre responsable.'**
  String returnPending(String depot, String time);

  /// No description provided for @toHandIn.
  ///
  /// In fr, this message translates to:
  /// **'À remettre : {amount}'**
  String toHandIn(String amount);

  /// No description provided for @remainingOf.
  ///
  /// In fr, this message translates to:
  /// **'reste {remaining} sur {total}'**
  String remainingOf(String remaining, String total);

  /// No description provided for @fromAtTime.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {from} · {time}'**
  String fromAtTime(String from, String time);

  /// No description provided for @productQty.
  ///
  /// In fr, this message translates to:
  /// **'{product} : {qty}'**
  String productQty(String product, String qty);

  /// No description provided for @countArrived.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {from}. Comptez ce qui est arrivé ; corrigez une quantité s’il manque quelque chose.'**
  String countArrived(String from);

  /// No description provided for @sentQty.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé : {qty}'**
  String sentQty(String qty);

  /// No description provided for @inTruckQty.
  ///
  /// In fr, this message translates to:
  /// **'Dans le camion : {qty}'**
  String inTruckQty(String qty);

  /// No description provided for @soldOutToday.
  ///
  /// In fr, this message translates to:
  /// **'Épuisés aujourd’hui ({count})'**
  String soldOutToday(int count);

  /// No description provided for @queuedOps.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} opération en attente d’envoi : le stock affiché en tient déjà compte.} other{{count} opérations en attente d’envoi : le stock affiché en tient déjà compte.}}'**
  String queuedOps(int count);

  /// No description provided for @todaySales.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{Aujourd’hui · {count} vente} other{Aujourd’hui · {count} ventes}}'**
  String todaySales(int count);

  /// No description provided for @allArrived.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{Tout est arrivé : {count} produit entre dans votre camion.} other{Tout est arrivé : {count} produits entrent dans votre camion.}}'**
  String allArrived(int count);

  /// No description provided for @gapsReported.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} écart signalé à votre responsable.} other{{count} écarts signalés à votre responsable.}}'**
  String gapsReported(int count);

  /// No description provided for @productsLeaveVan.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} produit sort de votre camion.} other{{count} produits sortent de votre camion.}}'**
  String productsLeaveVan(int count);

  /// No description provided for @transferStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouverte'**
  String get transferStatusOpen;

  /// No description provided for @transferStatusCovered.
  ///
  /// In fr, this message translates to:
  /// **'Couverte'**
  String get transferStatusCovered;

  /// No description provided for @transferStatusDone.
  ///
  /// In fr, this message translates to:
  /// **'Terminée'**
  String get transferStatusDone;

  /// No description provided for @transferStatusClosed.
  ///
  /// In fr, this message translates to:
  /// **'Close'**
  String get transferStatusClosed;

  /// No description provided for @transferStatusExpired.
  ///
  /// In fr, this message translates to:
  /// **'Expirée'**
  String get transferStatusExpired;

  /// No description provided for @transfersInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Dépannages en cours'**
  String get transfersInProgress;

  /// No description provided for @showMyCode.
  ///
  /// In fr, this message translates to:
  /// **'Montrer mon code'**
  String get showMyCode;

  /// No description provided for @closeRequestQ.
  ///
  /// In fr, this message translates to:
  /// **'Clore la demande ?'**
  String get closeRequestQ;

  /// No description provided for @closeRequestMsg.
  ///
  /// In fr, this message translates to:
  /// **'Vos collègues ne viendront plus. Ce qui a déjà été remis reste dans votre camion.'**
  String get closeRequestMsg;

  /// No description provided for @iHaveWhatINeed.
  ///
  /// In fr, this message translates to:
  /// **'J’ai ce qu’il me faut'**
  String get iHaveWhatINeed;

  /// No description provided for @requestClosed.
  ///
  /// In fr, this message translates to:
  /// **'Demande close.'**
  String get requestClosed;

  /// No description provided for @handoverScanCode.
  ///
  /// In fr, this message translates to:
  /// **'Remettre (scanner son code)'**
  String get handoverScanCode;

  /// No description provided for @abandonPartQ.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner votre part ?'**
  String get abandonPartQ;

  /// No description provided for @abandonPartMsg.
  ///
  /// In fr, this message translates to:
  /// **'Elle sera de nouveau proposée aux autres collègues.'**
  String get abandonPartMsg;

  /// No description provided for @abandonWord.
  ///
  /// In fr, this message translates to:
  /// **'Abandonner'**
  String get abandonWord;

  /// No description provided for @partAbandoned.
  ///
  /// In fr, this message translates to:
  /// **'Part abandonnée.'**
  String get partAbandoned;

  /// No description provided for @cantGoAnymore.
  ///
  /// In fr, this message translates to:
  /// **'Je ne peux plus y aller'**
  String get cantGoAnymore;

  /// No description provided for @otherTeamApprove.
  ///
  /// In fr, this message translates to:
  /// **'Autre équipe : votre chef validera.'**
  String get otherTeamApprove;

  /// No description provided for @takePart.
  ///
  /// In fr, this message translates to:
  /// **'Prendre une part'**
  String get takePart;

  /// No description provided for @myTransferCode.
  ///
  /// In fr, this message translates to:
  /// **'Mon code de dépannage'**
  String get myTransferCode;

  /// No description provided for @transferCodeHint.
  ///
  /// In fr, this message translates to:
  /// **'Faites-le scanner par le collègue qui vous remet les produits : votre stock se met à jour.'**
  String get transferCodeHint;

  /// No description provided for @transferCodeQrLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code QR de votre demande de dépannage'**
  String get transferCodeQrLabel;

  /// No description provided for @requestSentNearby.
  ///
  /// In fr, this message translates to:
  /// **'Demande envoyée à vos collègues proches. Montrez votre code à ceux qui viennent.'**
  String get requestSentNearby;

  /// No description provided for @requestIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ce qu’il vous faut : vos collègues proches qui l’ont sont prévenus, et chacun peut vous en apporter une partie.'**
  String get requestIntro;

  /// No description provided for @transferNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. : rupture chez la Supérette'**
  String get transferNoteHint;

  /// No description provided for @sendRequest.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer la demande'**
  String get sendRequest;

  /// No description provided for @sayWhatYouBring.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez ce que vous pouvez apporter.'**
  String get sayWhatYouBring;

  /// No description provided for @proposalSentApproval.
  ///
  /// In fr, this message translates to:
  /// **'Proposition envoyée : votre chef doit la valider avant la remise.'**
  String get proposalSentApproval;

  /// No description provided for @takeIntro.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous pouvez apporter. Le reste reste proposé aux autres collègues.'**
  String get takeIntro;

  /// No description provided for @takeThisPart.
  ///
  /// In fr, this message translates to:
  /// **'Prendre cette part'**
  String get takeThisPart;

  /// No description provided for @sayWhatYouHandover.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez ce que vous remettez.'**
  String get sayWhatYouHandover;

  /// No description provided for @notTransferCode.
  ///
  /// In fr, this message translates to:
  /// **'Ce code n’est pas un code de dépannage PerformX. Scannez le code affiché par votre collègue.'**
  String get notTransferCode;

  /// No description provided for @scanAndHandover.
  ///
  /// In fr, this message translates to:
  /// **'Scanner le code et remettre'**
  String get scanAndHandover;

  /// No description provided for @positionNotFoundSearch.
  ///
  /// In fr, this message translates to:
  /// **'Position introuvable : activez la localisation, ou cherchez le client par son nom.'**
  String get positionNotFoundSearch;

  /// No description provided for @outOfZoneSearchIntro.
  ///
  /// In fr, this message translates to:
  /// **'Un client hors de votre secteur a besoin d’un produit en urgence ? Trouvez-le, rendez-vous chez lui et vendez sur place, en indiquant le motif. Vos chefs sont prévenus.'**
  String get outOfZoneSearchIntro;

  /// No description provided for @clientsAroundMe.
  ///
  /// In fr, this message translates to:
  /// **'Clients autour de moi'**
  String get clientsAroundMe;

  /// No description provided for @noClientFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun client trouvé.'**
  String get noClientFound;

  /// No description provided for @inYourArea.
  ///
  /// In fr, this message translates to:
  /// **'dans votre secteur'**
  String get inYourArea;

  /// No description provided for @awaitingBossApproval.
  ///
  /// In fr, this message translates to:
  /// **' · en attente de l’accord de votre chef'**
  String get awaitingBossApproval;

  /// No description provided for @myRequestStatus.
  ///
  /// In fr, this message translates to:
  /// **'Ma demande · {status}'**
  String myRequestStatus(String status);

  /// No description provided for @lineReceivedOf.
  ///
  /// In fr, this message translates to:
  /// **'{name} : {given} reçu sur {requested}'**
  String lineReceivedOf(String name, String given, String requested);

  /// No description provided for @stillSought.
  ///
  /// In fr, this message translates to:
  /// **' · {remaining} encore cherché'**
  String stillSought(String remaining);

  /// No description provided for @otherTeamProposes.
  ///
  /// In fr, this message translates to:
  /// **'{name} (autre équipe) propose {summary} : en attente de son chef.'**
  String otherTeamProposes(String name, String summary);

  /// No description provided for @arrivesWith.
  ///
  /// In fr, this message translates to:
  /// **'{name} arrive avec {summary}.'**
  String arrivesWith(String name, String summary);

  /// No description provided for @helpColleague.
  ///
  /// In fr, this message translates to:
  /// **'Dépanner {name}'**
  String helpColleague(String name);

  /// No description provided for @reservedUntilSuffix.
  ///
  /// In fr, this message translates to:
  /// **' · réservé jusqu’à {time}'**
  String reservedUntilSuffix(String time);

  /// No description provided for @atDistanceParen.
  ///
  /// In fr, this message translates to:
  /// **' (à {distance})'**
  String atDistanceParen(String distance);

  /// No description provided for @needsColon.
  ///
  /// In fr, this message translates to:
  /// **'{who} a besoin de :'**
  String needsColon(String who);

  /// No description provided for @qtyTimesHave.
  ///
  /// In fr, this message translates to:
  /// **'{qty} × {name} · vous en avez {have}'**
  String qtyTimesHave(String qty, String name, String have);

  /// No description provided for @partReserved.
  ///
  /// In fr, this message translates to:
  /// **'Part réservée pour 1 h. Allez remettre les produits et scannez le code de {name}.'**
  String partReserved(String name);

  /// No description provided for @inYourTruck.
  ///
  /// In fr, this message translates to:
  /// **'Dans votre camion : {qty}'**
  String inYourTruck(String qty);

  /// No description provided for @missingHave.
  ///
  /// In fr, this message translates to:
  /// **'Il manque {remaining} · vous en avez {have}'**
  String missingHave(String remaining, String have);

  /// No description provided for @handedOverTo.
  ///
  /// In fr, this message translates to:
  /// **'Remis à {name} : votre stock et le sien sont à jour.'**
  String handedOverTo(String name);

  /// No description provided for @handoverTo.
  ///
  /// In fr, this message translates to:
  /// **'Remettre à {name}'**
  String handoverTo(String name);

  /// No description provided for @handoverIntro.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez ce que vous remettez (au plus votre part), puis scannez le code affiché sur le téléphone de {name}.'**
  String handoverIntro(String name);

  /// No description provided for @yourPart.
  ///
  /// In fr, this message translates to:
  /// **'Votre part : {qty}'**
  String yourPart(String qty);

  /// No description provided for @zonePrefix.
  ///
  /// In fr, this message translates to:
  /// **'Zone {zone}'**
  String zonePrefix(String zone);

  /// No description provided for @noteFieldLabel.
  ///
  /// In fr, this message translates to:
  /// **'Note (facultatif)'**
  String get noteFieldLabel;

  /// No description provided for @vanHistoryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Historique du camion'**
  String get vanHistoryTitle;

  /// No description provided for @allProducts.
  ///
  /// In fr, this message translates to:
  /// **'Tous les produits'**
  String get allProducts;

  /// No description provided for @allClients.
  ///
  /// In fr, this message translates to:
  /// **'Tous les clients'**
  String get allClients;

  /// No description provided for @allPayments.
  ///
  /// In fr, this message translates to:
  /// **'Tous les paiements'**
  String get allPayments;

  /// No description provided for @paidPlural.
  ///
  /// In fr, this message translates to:
  /// **'Payées'**
  String get paidPlural;

  /// No description provided for @toConfirm.
  ///
  /// In fr, this message translates to:
  /// **'À confirmer'**
  String get toConfirm;

  /// No description provided for @confirmedPlural.
  ///
  /// In fr, this message translates to:
  /// **'Confirmés'**
  String get confirmedPlural;

  /// No description provided for @cancelledMascPlural.
  ///
  /// In fr, this message translates to:
  /// **'Annulés'**
  String get cancelledMascPlural;

  /// No description provided for @pendingWord.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get pendingWord;

  /// No description provided for @validatedPlural.
  ///
  /// In fr, this message translates to:
  /// **'Validés'**
  String get validatedPlural;

  /// No description provided for @directionWord.
  ///
  /// In fr, this message translates to:
  /// **'Sens'**
  String get directionWord;

  /// No description provided for @receivedAndGiven.
  ///
  /// In fr, this message translates to:
  /// **'Reçus et donnés'**
  String get receivedAndGiven;

  /// No description provided for @receivedMine.
  ///
  /// In fr, this message translates to:
  /// **'Reçus (mes demandes)'**
  String get receivedMine;

  /// No description provided for @givenToColleagues.
  ///
  /// In fr, this message translates to:
  /// **'Donnés (aux collègues)'**
  String get givenToColleagues;

  /// No description provided for @stateWord.
  ///
  /// In fr, this message translates to:
  /// **'État'**
  String get stateWord;

  /// No description provided for @allStates.
  ///
  /// In fr, this message translates to:
  /// **'Tous les états'**
  String get allStates;

  /// No description provided for @inProgressWord.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get inProgressWord;

  /// No description provided for @finishedPlural.
  ///
  /// In fr, this message translates to:
  /// **'Terminés'**
  String get finishedPlural;

  /// No description provided for @periodWord.
  ///
  /// In fr, this message translates to:
  /// **'Période'**
  String get periodWord;

  /// No description provided for @chooseDates.
  ///
  /// In fr, this message translates to:
  /// **'Choisir les dates…'**
  String get chooseDates;

  /// No description provided for @clientWord.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get clientWord;

  /// No description provided for @soldInPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Vendu sur la période'**
  String get soldInPeriod;

  /// No description provided for @receivedInPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Reçu sur la période'**
  String get receivedInPeriod;

  /// No description provided for @leftTheTruck.
  ///
  /// In fr, this message translates to:
  /// **'Sorti du camion'**
  String get leftTheTruck;

  /// No description provided for @returnedToDepot.
  ///
  /// In fr, this message translates to:
  /// **'Rendu au dépôt'**
  String get returnedToDepot;

  /// No description provided for @transfersInPeriod.
  ///
  /// In fr, this message translates to:
  /// **'Dépannages de la période'**
  String get transfersInPeriod;

  /// No description provided for @fewerProducts.
  ///
  /// In fr, this message translates to:
  /// **'Moins de produits'**
  String get fewerProducts;

  /// No description provided for @receivedWithGap.
  ///
  /// In fr, this message translates to:
  /// **'Reçu avec écart'**
  String get receivedWithGap;

  /// No description provided for @receivedWord.
  ///
  /// In fr, this message translates to:
  /// **'Reçu'**
  String get receivedWord;

  /// No description provided for @awaitingManager.
  ///
  /// In fr, this message translates to:
  /// **'En attente du responsable'**
  String get awaitingManager;

  /// No description provided for @validatedWord.
  ///
  /// In fr, this message translates to:
  /// **'Validé'**
  String get validatedWord;

  /// No description provided for @cancelledMascWord.
  ///
  /// In fr, this message translates to:
  /// **'Annulé'**
  String get cancelledMascWord;

  /// No description provided for @myTransferRequest.
  ///
  /// In fr, this message translates to:
  /// **'Ma demande de dépannage'**
  String get myTransferRequest;

  /// No description provided for @waitingToSend.
  ///
  /// In fr, this message translates to:
  /// **'En attente d’envoi'**
  String get waitingToSend;

  /// No description provided for @sentThenCounted.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé dès le retour du réseau, puis compté dans les totaux.'**
  String get sentThenCounted;

  /// No description provided for @requestedHeader.
  ///
  /// In fr, this message translates to:
  /// **'Demandé'**
  String get requestedHeader;

  /// No description provided for @colleaguesHeader.
  ///
  /// In fr, this message translates to:
  /// **'Collègues'**
  String get colleaguesHeader;

  /// No description provided for @noSales.
  ///
  /// In fr, this message translates to:
  /// **'Aucune vente'**
  String get noSales;

  /// No description provided for @noLoads.
  ///
  /// In fr, this message translates to:
  /// **'Aucun approvisionnement'**
  String get noLoads;

  /// No description provided for @noTransfers.
  ///
  /// In fr, this message translates to:
  /// **'Aucun dépannage'**
  String get noTransfers;

  /// No description provided for @noLossesEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune casse ni perte'**
  String get noLossesEmpty;

  /// No description provided for @noUnloads.
  ///
  /// In fr, this message translates to:
  /// **'Aucun retour au dépôt'**
  String get noUnloads;

  /// No description provided for @salesPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} vente} other{{count} ventes}}'**
  String salesPlural(int count);

  /// No description provided for @cancelledFemPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} annulée} other{{count} annulées}}'**
  String cancelledFemPlural(int count);

  /// No description provided for @loadsPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} chargement} other{{count} chargements}}'**
  String loadsPlural(int count);

  /// No description provided for @declarationsPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} déclaration} other{{count} déclarations}}'**
  String declarationsPlural(int count);

  /// No description provided for @returnsPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} retour} other{{count} retours}}'**
  String returnsPlural(int count);

  /// No description provided for @requestsPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} demande} other{{count} demandes}}'**
  String requestsPlural(int count);

  /// No description provided for @colleaguesHelpedPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} collègue aidé} other{{count} collègues aidés}}'**
  String colleaguesHelpedPlural(int count);

  /// No description provided for @seeMoreCount.
  ///
  /// In fr, this message translates to:
  /// **'Voir plus ({count} de plus)'**
  String seeMoreCount(int count);

  /// No description provided for @collectedAmount.
  ///
  /// In fr, this message translates to:
  /// **'Encaissé {amount}'**
  String collectedAmount(String amount);

  /// No description provided for @onCreditAmountNoColon.
  ///
  /// In fr, this message translates to:
  /// **'À crédit {amount}'**
  String onCreditAmountNoColon(String amount);

  /// No description provided for @receivedQty.
  ///
  /// In fr, this message translates to:
  /// **'Reçu {qty}'**
  String receivedQty(String qty);

  /// No description provided for @givenQty.
  ///
  /// In fr, this message translates to:
  /// **'Donné {qty}'**
  String givenQty(String qty);

  /// No description provided for @onCreditRemaining.
  ///
  /// In fr, this message translates to:
  /// **'À crédit : reste {amount}'**
  String onCreditRemaining(String amount);

  /// No description provided for @reasonColon.
  ///
  /// In fr, this message translates to:
  /// **'Motif : {reason}'**
  String reasonColon(String reason);

  /// No description provided for @loadFrom.
  ///
  /// In fr, this message translates to:
  /// **'Chargement depuis {from}'**
  String loadFrom(String from);

  /// No description provided for @returnTo.
  ///
  /// In fr, this message translates to:
  /// **'Retour vers {to}'**
  String returnTo(String to);

  /// No description provided for @transferFrom.
  ///
  /// In fr, this message translates to:
  /// **'Dépannage de {name}'**
  String transferFrom(String name);

  /// No description provided for @mySharePrefix.
  ///
  /// In fr, this message translates to:
  /// **'Ma part : {summary}'**
  String mySharePrefix(String summary);

  /// No description provided for @receivedFrom.
  ///
  /// In fr, this message translates to:
  /// **'Reçu de {names}'**
  String receivedFrom(String names);

  /// No description provided for @emptyFiltered.
  ///
  /// In fr, this message translates to:
  /// **'{what} avec ces filtres sur la période.'**
  String emptyFiltered(String what);

  /// No description provided for @emptyPeriod.
  ///
  /// In fr, this message translates to:
  /// **'{what} sur la période.'**
  String emptyPeriod(String what);

  /// No description provided for @announcedReceived.
  ///
  /// In fr, this message translates to:
  /// **'Annoncé {announced} · reçu {received}'**
  String announcedReceived(String announced, String received);

  /// No description provided for @noteColon.
  ///
  /// In fr, this message translates to:
  /// **'Note : {note}'**
  String noteColon(String note);

  /// No description provided for @confirmedOn.
  ///
  /// In fr, this message translates to:
  /// **'Confirmé le {date} à {time}'**
  String confirmedOn(String date, String time);

  /// No description provided for @validatedByOn.
  ///
  /// In fr, this message translates to:
  /// **'Validé par {name} le {date}'**
  String validatedByOn(String name, String date);

  /// No description provided for @requestedHandedOver.
  ///
  /// In fr, this message translates to:
  /// **'Demandé {requested} · remis {given}'**
  String requestedHandedOver(String requested, String given);

  /// No description provided for @noZoneWord.
  ///
  /// In fr, this message translates to:
  /// **'Sans zone'**
  String get noZoneWord;

  /// No description provided for @outsideHisZone.
  ///
  /// In fr, this message translates to:
  /// **'Hors de sa zone'**
  String get outsideHisZone;

  /// No description provided for @outsideZoneMin.
  ///
  /// In fr, this message translates to:
  /// **'Hors zone · {minutes} min'**
  String outsideZoneMin(int minutes);

  /// No description provided for @outsideZoneHm.
  ///
  /// In fr, this message translates to:
  /// **'Hors zone · {hours} h {minutes}'**
  String outsideZoneHm(int hours, String minutes);

  /// No description provided for @mapStyleStandard.
  ///
  /// In fr, this message translates to:
  /// **'Standard'**
  String get mapStyleStandard;

  /// No description provided for @mapStyleSobre.
  ///
  /// In fr, this message translates to:
  /// **'Sobre'**
  String get mapStyleSobre;

  /// No description provided for @mapStyleSombre.
  ///
  /// In fr, this message translates to:
  /// **'Sombre'**
  String get mapStyleSombre;

  /// No description provided for @mapStyleHumanitaire.
  ///
  /// In fr, this message translates to:
  /// **'Humanitaire'**
  String get mapStyleHumanitaire;

  /// No description provided for @styleWord.
  ///
  /// In fr, this message translates to:
  /// **'Style'**
  String get styleWord;

  /// No description provided for @showHeader.
  ///
  /// In fr, this message translates to:
  /// **'Afficher'**
  String get showHeader;

  /// No description provided for @zonesWord.
  ///
  /// In fr, this message translates to:
  /// **'Zones'**
  String get zonesWord;

  /// No description provided for @zonesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Contours et noms des zones'**
  String get zonesSubtitle;

  /// No description provided for @agentNames.
  ///
  /// In fr, this message translates to:
  /// **'Noms des agents'**
  String get agentNames;

  /// No description provided for @underEachPin.
  ///
  /// In fr, this message translates to:
  /// **'Sous chaque pastille'**
  String get underEachPin;

  /// No description provided for @alertsOnlyWord.
  ///
  /// In fr, this message translates to:
  /// **'Alertes seulement'**
  String get alertsOnlyWord;

  /// No description provided for @alertsOnlySub.
  ///
  /// In fr, this message translates to:
  /// **'Hors zone, signal perdu, position simulée'**
  String get alertsOnlySub;

  /// No description provided for @styleOf.
  ///
  /// In fr, this message translates to:
  /// **'Style {name}'**
  String styleOf(String name);

  /// No description provided for @alertsWord.
  ///
  /// In fr, this message translates to:
  /// **'Alertes'**
  String get alertsWord;

  /// No description provided for @dayReport.
  ///
  /// In fr, this message translates to:
  /// **'Bilan du jour'**
  String get dayReport;

  /// No description provided for @messageToTeam.
  ///
  /// In fr, this message translates to:
  /// **'Message à l’équipe'**
  String get messageToTeam;

  /// No description provided for @zoneRequestsSemanticsNone.
  ///
  /// In fr, this message translates to:
  /// **'Demandes de zone : aucune en attente'**
  String get zoneRequestsSemanticsNone;

  /// No description provided for @zoneRequestsSemantics.
  ///
  /// In fr, this message translates to:
  /// **'Demandes de zone : {count} à valider'**
  String zoneRequestsSemantics(int count);

  /// No description provided for @zoneRequests.
  ///
  /// In fr, this message translates to:
  /// **'Demandes de zone'**
  String get zoneRequests;

  /// No description provided for @noRequestWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Aucune demande en attente'**
  String get noRequestWaiting;

  /// No description provided for @toApproveCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} à valider'**
  String toApproveCount(int count);

  /// No description provided for @toWatch.
  ///
  /// In fr, this message translates to:
  /// **'À surveiller'**
  String get toWatch;

  /// No description provided for @allAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les alertes'**
  String get allAlerts;

  /// No description provided for @notOnDutyYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore en journée'**
  String get notOnDutyYet;

  /// No description provided for @noAgentYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun agent dans votre équipe pour le moment.'**
  String get noAgentYet;

  /// No description provided for @signalLost.
  ///
  /// In fr, this message translates to:
  /// **'Signal perdu'**
  String get signalLost;

  /// No description provided for @simulatedPosition.
  ///
  /// In fr, this message translates to:
  /// **'Position simulée'**
  String get simulatedPosition;

  /// No description provided for @noPosition.
  ///
  /// In fr, this message translates to:
  /// **'aucune position'**
  String get noPosition;

  /// No description provided for @callName.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name}'**
  String callName(String name);

  /// No description provided for @agentAssignedTo.
  ///
  /// In fr, this message translates to:
  /// **'{name} est affecté(e) à {zone}. L’agent a été prévenu.'**
  String agentAssignedTo(String name, String zone);

  /// No description provided for @onDutySince.
  ///
  /// In fr, this message translates to:
  /// **'En journée depuis {time}'**
  String onDutySince(String time);

  /// No description provided for @signalLostMsg.
  ///
  /// In fr, this message translates to:
  /// **'Aucune position récente : GPS coupé, application fermée ou réseau absent.'**
  String get signalLostMsg;

  /// No description provided for @simulatedPositionMsg.
  ///
  /// In fr, this message translates to:
  /// **'Le téléphone signale une position simulée (application de faux GPS).'**
  String get simulatedPositionMsg;

  /// No description provided for @outsideZoneMsg.
  ///
  /// In fr, this message translates to:
  /// **'La dernière position est en dehors de sa zone.'**
  String get outsideZoneMsg;

  /// No description provided for @lastPosition.
  ///
  /// In fr, this message translates to:
  /// **'Dernière position'**
  String get lastPosition;

  /// No description provided for @batteryWord.
  ///
  /// In fr, this message translates to:
  /// **'Batterie'**
  String get batteryWord;

  /// No description provided for @seeOnMap.
  ///
  /// In fr, this message translates to:
  /// **'Voir sur la carte'**
  String get seeOnMap;

  /// No description provided for @changeZone.
  ///
  /// In fr, this message translates to:
  /// **'Changer de zone'**
  String get changeZone;

  /// No description provided for @newZone.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle zone'**
  String get newZone;

  /// No description provided for @fullWord.
  ///
  /// In fr, this message translates to:
  /// **'Complète'**
  String get fullWord;

  /// No description provided for @unlimitedWord.
  ///
  /// In fr, this message translates to:
  /// **'Illimitée'**
  String get unlimitedWord;

  /// No description provided for @placesLeftPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} place} other{{count} places}}'**
  String placesLeftPlural(int count);

  /// No description provided for @onDutyCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} en journée'**
  String onDutyCount(int count);

  /// No description provided for @alertsPlural.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} alerte} other{{count} alertes}}'**
  String alertsPlural(int count);

  /// No description provided for @seeWholeTeam.
  ///
  /// In fr, this message translates to:
  /// **'Voir toute l’équipe'**
  String get seeWholeTeam;

  /// No description provided for @mapStyleOptions.
  ///
  /// In fr, this message translates to:
  /// **'Style et options de la carte'**
  String get mapStyleOptions;

  /// No description provided for @agentsOnDuty.
  ///
  /// In fr, this message translates to:
  /// **'Agents en journée'**
  String get agentsOnDuty;

  /// No description provided for @noAlertAllGood.
  ///
  /// In fr, this message translates to:
  /// **'Aucune alerte : tout va bien.'**
  String get noAlertAllGood;

  /// No description provided for @noAgentOnDuty.
  ///
  /// In fr, this message translates to:
  /// **'Aucun agent en journée pour le moment.'**
  String get noAgentOnDuty;

  /// No description provided for @closeWord.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get closeWord;

  /// No description provided for @hideRoute.
  ///
  /// In fr, this message translates to:
  /// **'Masquer le trajet'**
  String get hideRoute;

  /// No description provided for @dayRoute.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire du jour'**
  String get dayRoute;

  /// No description provided for @startWord.
  ///
  /// In fr, this message translates to:
  /// **'Début'**
  String get startWord;

  /// No description provided for @noneWord.
  ///
  /// In fr, this message translates to:
  /// **'Aucune'**
  String get noneWord;

  /// No description provided for @distanceTravelled.
  ///
  /// In fr, this message translates to:
  /// **'Distance parcourue'**
  String get distanceTravelled;

  /// No description provided for @pointsRecorded.
  ///
  /// In fr, this message translates to:
  /// **'Points enregistrés'**
  String get pointsRecorded;

  /// No description provided for @agentWithAlert.
  ///
  /// In fr, this message translates to:
  /// **'{name}, {alert}'**
  String agentWithAlert(String name, String alert);

  /// No description provided for @zoomIn.
  ///
  /// In fr, this message translates to:
  /// **'Zoomer'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In fr, this message translates to:
  /// **'Dézoomer'**
  String get zoomOut;

  /// No description provided for @immobileWord.
  ///
  /// In fr, this message translates to:
  /// **'Immobile'**
  String get immobileWord;

  /// No description provided for @lowBattery.
  ///
  /// In fr, this message translates to:
  /// **'Batterie faible'**
  String get lowBattery;

  /// No description provided for @dayNotStartedAlert.
  ///
  /// In fr, this message translates to:
  /// **'Journée pas démarrée'**
  String get dayNotStartedAlert;

  /// No description provided for @securityAlert.
  ///
  /// In fr, this message translates to:
  /// **'Alerte sécurité'**
  String get securityAlert;

  /// No description provided for @alertWord.
  ///
  /// In fr, this message translates to:
  /// **'Alerte'**
  String get alertWord;

  /// No description provided for @batteryPercent.
  ///
  /// In fr, this message translates to:
  /// **'Batterie {percent} %'**
  String batteryPercent(String percent);

  /// No description provided for @outsideZoneDist.
  ///
  /// In fr, this message translates to:
  /// **'Hors zone · {dist}'**
  String outsideZoneDist(String dist);

  /// No description provided for @notStartedShort.
  ///
  /// In fr, this message translates to:
  /// **'Pas démarrée'**
  String get notStartedShort;

  /// No description provided for @noPositionReceived.
  ///
  /// In fr, this message translates to:
  /// **'Aucune position reçue'**
  String get noPositionReceived;

  /// No description provided for @lastPositionAtTime.
  ///
  /// In fr, this message translates to:
  /// **'Dernière position à {time}'**
  String lastPositionAtTime(String time);

  /// No description provided for @webLeftSuffix.
  ///
  /// In fr, this message translates to:
  /// **' · version web quittée ou écran éteint'**
  String get webLeftSuffix;

  /// No description provided for @withinRadiusSince.
  ///
  /// In fr, this message translates to:
  /// **'Dans un rayon de {radius} m depuis {time}'**
  String withinRadiusSince(String radius, String time);

  /// No description provided for @batteryAt.
  ///
  /// In fr, this message translates to:
  /// **'Batterie à {percent} %'**
  String batteryAt(String percent);

  /// No description provided for @impossibleMove.
  ///
  /// In fr, this message translates to:
  /// **'Déplacement impossible : {km} km en {seconds} s'**
  String impossibleMove(String km, String seconds);

  /// No description provided for @fakeGpsApp.
  ///
  /// In fr, this message translates to:
  /// **'Application de fausse position GPS'**
  String get fakeGpsApp;

  /// No description provided for @outsideZoneUpTo.
  ///
  /// In fr, this message translates to:
  /// **'Hors de {zone}, jusqu’à {dist}'**
  String outsideZoneUpTo(String zone, String dist);

  /// No description provided for @hisZoneWord.
  ///
  /// In fr, this message translates to:
  /// **'sa zone'**
  String get hisZoneWord;

  /// No description provided for @expectedStartAt.
  ///
  /// In fr, this message translates to:
  /// **'Début attendu à {time}'**
  String expectedStartAt(String time);

  /// No description provided for @helpRequest.
  ///
  /// In fr, this message translates to:
  /// **'Demande d’aide'**
  String get helpRequest;

  /// No description provided for @positionUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'position indisponible'**
  String get positionUnavailable;

  /// No description provided for @cancelledByAgent.
  ///
  /// In fr, this message translates to:
  /// **'annulée par l’agent'**
  String get cancelledByAgent;

  /// No description provided for @closedQuote.
  ///
  /// In fr, this message translates to:
  /// **'close : « {note} »'**
  String closedQuote(String note);

  /// No description provided for @reclosedWord.
  ///
  /// In fr, this message translates to:
  /// **'Refermées'**
  String get reclosedWord;

  /// No description provided for @agentsToWatch.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} agent à surveiller} other{{count} agents à surveiller}}'**
  String agentsToWatch(int count);

  /// No description provided for @takenCareSuffix.
  ///
  /// In fr, this message translates to:
  /// **' · {count} pris en charge'**
  String takenCareSuffix(int count);

  /// No description provided for @lastSevenDays.
  ///
  /// In fr, this message translates to:
  /// **'Les 7 derniers jours'**
  String get lastSevenDays;

  /// No description provided for @noOpenAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune alerte en cours'**
  String get noOpenAlerts;

  /// No description provided for @noClosedAlerts.
  ///
  /// In fr, this message translates to:
  /// **'Aucune alerte refermée'**
  String get noClosedAlerts;

  /// No description provided for @allGoodField.
  ///
  /// In fr, this message translates to:
  /// **'Tout va bien sur le terrain.'**
  String get allGoodField;

  /// No description provided for @nothingSevenDays.
  ///
  /// In fr, this message translates to:
  /// **'Rien sur les 7 derniers jours.'**
  String get nothingSevenDays;

  /// No description provided for @sinceDuration.
  ///
  /// In fr, this message translates to:
  /// **'Depuis {d}'**
  String sinceDuration(String d);

  /// No description provided for @agentAlertsSemantics.
  ///
  /// In fr, this message translates to:
  /// **'{name} : {chips}. Ouvrir le détail'**
  String agentAlertsSemantics(String name, String chips);

  /// No description provided for @handlingBy.
  ///
  /// In fr, this message translates to:
  /// **'{name} s’en occupe · {time}'**
  String handlingBy(String name, String time);

  /// No description provided for @alertsTakenCare.
  ///
  /// In fr, this message translates to:
  /// **'Alertes prises en charge'**
  String get alertsTakenCare;

  /// No description provided for @alertClosedInformed.
  ///
  /// In fr, this message translates to:
  /// **'Alerte close : l’agent est informé'**
  String get alertClosedInformed;

  /// No description provided for @handlingSince.
  ///
  /// In fr, this message translates to:
  /// **'{name} s’en occupe depuis {time}'**
  String handlingSince(String name, String time);

  /// No description provided for @noteQuoteSuffix.
  ///
  /// In fr, this message translates to:
  /// **' : « {note} »'**
  String noteQuoteSuffix(String note);

  /// No description provided for @whatYouDidOptional.
  ///
  /// In fr, this message translates to:
  /// **'Ce que vous avez fait (facultatif)'**
  String get whatYouDidOptional;

  /// No description provided for @ackNoteHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Appelé : en rendez-vous client'**
  String get ackNoteHint;

  /// No description provided for @iHandleIt.
  ///
  /// In fr, this message translates to:
  /// **'Je m’en occupe'**
  String get iHandleIt;

  /// No description provided for @seePosition.
  ///
  /// In fr, this message translates to:
  /// **'Voir la position'**
  String get seePosition;

  /// No description provided for @closeAlertSafe.
  ///
  /// In fr, this message translates to:
  /// **'Clore l’alerte (agent en sécurité)'**
  String get closeAlertSafe;

  /// No description provided for @prevDay.
  ///
  /// In fr, this message translates to:
  /// **'Jour précédent'**
  String get prevDay;

  /// No description provided for @nextDay.
  ///
  /// In fr, this message translates to:
  /// **'Jour suivant'**
  String get nextDay;

  /// No description provided for @notStartedYet.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore démarré'**
  String get notStartedYet;

  /// No description provided for @absentsWord.
  ///
  /// In fr, this message translates to:
  /// **'Absents'**
  String get absentsWord;

  /// No description provided for @daysWord.
  ///
  /// In fr, this message translates to:
  /// **'Journées'**
  String get daysWord;

  /// No description provided for @noAgentInTeam.
  ///
  /// In fr, this message translates to:
  /// **'Aucun agent dans votre équipe.'**
  String get noAgentInTeam;

  /// No description provided for @agentsOnOrLeft.
  ///
  /// In fr, this message translates to:
  /// **'agents en journée ou partis'**
  String get agentsOnOrLeft;

  /// No description provided for @agentsWorked.
  ///
  /// In fr, this message translates to:
  /// **'agents ont travaillé'**
  String get agentsWorked;

  /// No description provided for @timeWorked.
  ///
  /// In fr, this message translates to:
  /// **'Temps travaillé'**
  String get timeWorked;

  /// No description provided for @formsWord.
  ///
  /// In fr, this message translates to:
  /// **'Formulaires'**
  String get formsWord;

  /// No description provided for @formsRejectedLabel.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{Formulaires · {count} rejeté} other{Formulaires · {count} rejetés}}'**
  String formsRejectedLabel(int count);

  /// No description provided for @zoneExits.
  ///
  /// In fr, this message translates to:
  /// **'Sorties de zone'**
  String get zoneExits;

  /// No description provided for @lateCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} en retard'**
  String lateCount(int count);

  /// No description provided for @daysNotClosed.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} journée non clôturée} other{{count} journées non clôturées}}'**
  String daysNotClosed(int count);

  /// No description provided for @noDay.
  ///
  /// In fr, this message translates to:
  /// **'Pas de journée'**
  String get noDay;

  /// No description provided for @inProgressLower.
  ///
  /// In fr, this message translates to:
  /// **'en cours'**
  String get inProgressLower;

  /// No description provided for @formsCountShort.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} formulaire} other{{count} formulaires}}'**
  String formsCountShort(int count);

  /// No description provided for @lateWord.
  ///
  /// In fr, this message translates to:
  /// **'En retard'**
  String get lateWord;

  /// No description provided for @notClosedWord.
  ///
  /// In fr, this message translates to:
  /// **'Non clôturée'**
  String get notClosedWord;

  /// No description provided for @zoneExitsCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} sortie de zone} other{{count} sorties de zone}}'**
  String zoneExitsCount(int count);

  /// No description provided for @hoursPercent.
  ///
  /// In fr, this message translates to:
  /// **'{hours} · {percent} %'**
  String hoursPercent(String hours, int percent);

  /// No description provided for @whatsappName.
  ///
  /// In fr, this message translates to:
  /// **'WhatsApp {name}'**
  String whatsappName(String name);

  /// No description provided for @messageSentTo.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{Message envoyé à {count} agent} other{Message envoyé à {count} agents}}'**
  String messageSentTo(int count);

  /// No description provided for @eachAgentNotified.
  ///
  /// In fr, this message translates to:
  /// **'Chaque agent le reçoit en notification dans l’application.'**
  String get eachAgentNotified;

  /// No description provided for @messageWord.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get messageWord;

  /// No description provided for @messageHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Réunion à 17 h au bureau du Plateau.'**
  String get messageHint;

  /// No description provided for @wholeTeamCount.
  ///
  /// In fr, this message translates to:
  /// **'Toute l’équipe ({count})'**
  String wholeTeamCount(int count);

  /// No description provided for @chooseWord.
  ///
  /// In fr, this message translates to:
  /// **'Choisir'**
  String get chooseWord;

  /// No description provided for @sendWord.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer'**
  String get sendWord;

  /// No description provided for @requestsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Demandes'**
  String get requestsTitle;

  /// No description provided for @zoneChoicesToApprove.
  ///
  /// In fr, this message translates to:
  /// **'{count} choix de zone à valider'**
  String zoneChoicesToApprove(int count);

  /// No description provided for @allUpToDate.
  ///
  /// In fr, this message translates to:
  /// **'Tout est à jour.\nLes demandes de vos agents apparaîtront ici.'**
  String get allUpToDate;

  /// No description provided for @zoneApprovedFor.
  ///
  /// In fr, this message translates to:
  /// **'Zone {zone} validée pour {agent}'**
  String zoneApprovedFor(String zone, String agent);

  /// No description provided for @requestRefused.
  ///
  /// In fr, this message translates to:
  /// **'Demande refusée'**
  String get requestRefused;

  /// No description provided for @expiredWord.
  ///
  /// In fr, this message translates to:
  /// **'Expire'**
  String get expiredWord;

  /// No description provided for @expiresInMin.
  ///
  /// In fr, this message translates to:
  /// **'Expire dans {minutes} min'**
  String expiresInMin(int minutes);

  /// No description provided for @changeToward.
  ///
  /// In fr, this message translates to:
  /// **'Changement vers'**
  String get changeToward;

  /// No description provided for @refuseWord.
  ///
  /// In fr, this message translates to:
  /// **'Refuser'**
  String get refuseWord;

  /// No description provided for @refuseRequest.
  ///
  /// In fr, this message translates to:
  /// **'Refuser la demande'**
  String get refuseRequest;

  /// No description provided for @agentWillChooseOther.
  ///
  /// In fr, this message translates to:
  /// **'{name} sera prévenu et choisira une autre zone.'**
  String agentWillChooseOther(String name);

  /// No description provided for @reasonOptional.
  ///
  /// In fr, this message translates to:
  /// **'Motif (facultatif)'**
  String get reasonOptional;

  /// No description provided for @dayXofY.
  ///
  /// In fr, this message translates to:
  /// **'Jour {day} sur {total}'**
  String dayXofY(int day, int total);

  /// No description provided for @noGainYet.
  ///
  /// In fr, this message translates to:
  /// **'Aucun gain pour l’instant'**
  String get noGainYet;

  /// No description provided for @estimateCaption.
  ///
  /// In fr, this message translates to:
  /// **'Estimation · {period}'**
  String estimateCaption(String period);

  /// No description provided for @calculatedLive.
  ///
  /// In fr, this message translates to:
  /// **'Calculée en direct à partir de votre activité'**
  String get calculatedLive;

  /// No description provided for @noPayGridYou.
  ///
  /// In fr, this message translates to:
  /// **'Aucune grille de rémunération ne vous est encore attribuée. Rapprochez-vous de votre responsable.'**
  String get noPayGridYou;

  /// No description provided for @periodDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail de la période'**
  String get periodDetail;

  /// No description provided for @estimatedTotal.
  ///
  /// In fr, this message translates to:
  /// **'Total estimé'**
  String get estimatedTotal;

  /// No description provided for @finalAmountNote.
  ///
  /// In fr, this message translates to:
  /// **'Le montant définitif est fixé quand votre structure valide la paie, ajustements compris.'**
  String get finalAmountNote;

  /// No description provided for @validatedPays.
  ///
  /// In fr, this message translates to:
  /// **'Paies validées'**
  String get validatedPays;

  /// No description provided for @paidOutsideApp.
  ///
  /// In fr, this message translates to:
  /// **'Votre structure vous paie en dehors de l’application (Mobile Money, banque).'**
  String get paidOutsideApp;

  /// No description provided for @noValidatedPay.
  ///
  /// In fr, this message translates to:
  /// **'Aucune paie validée pour l’instant'**
  String get noValidatedPay;

  /// No description provided for @paidOn.
  ///
  /// In fr, this message translates to:
  /// **'Payée le {date}'**
  String paidOn(String date);

  /// No description provided for @validatedAwaitingPayment.
  ///
  /// In fr, this message translates to:
  /// **'Validée, en attente de paiement'**
  String get validatedAwaitingPayment;

  /// No description provided for @payOf.
  ///
  /// In fr, this message translates to:
  /// **'Paie de {period}'**
  String payOf(String period);

  /// No description provided for @toPayWord.
  ///
  /// In fr, this message translates to:
  /// **'À payer'**
  String get toPayWord;

  /// No description provided for @calculatedGains.
  ///
  /// In fr, this message translates to:
  /// **'Gains calculés'**
  String get calculatedGains;

  /// No description provided for @subtotal.
  ///
  /// In fr, this message translates to:
  /// **'Sous-total'**
  String get subtotal;

  /// No description provided for @adjustments.
  ///
  /// In fr, this message translates to:
  /// **'Ajustements'**
  String get adjustments;

  /// No description provided for @netToPay.
  ///
  /// In fr, this message translates to:
  /// **'Net à payer'**
  String get netToPay;

  /// No description provided for @referenceWord.
  ///
  /// In fr, this message translates to:
  /// **'Référence'**
  String get referenceWord;

  /// No description provided for @teamCaption.
  ///
  /// In fr, this message translates to:
  /// **'Équipe · {period}'**
  String teamCaption(String period);

  /// No description provided for @agentsLiveEstimate.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} agent · estimation en direct} other{{count} agents · estimation en direct}}'**
  String agentsLiveEstimate(int count);

  /// No description provided for @agentsNoGrid.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} agent n’a pas de grille de rémunération : signalez-le à l’administrateur.} other{{count} agents n’ont pas de grille de rémunération : signalez-le à l’administrateur.}}'**
  String agentsNoGrid(int count);

  /// No description provided for @agentsWord.
  ///
  /// In fr, this message translates to:
  /// **'Agents'**
  String get agentsWord;

  /// No description provided for @currentPeriodEstimate.
  ///
  /// In fr, this message translates to:
  /// **'Estimation de la période en cours, mise à jour en direct.'**
  String get currentPeriodEstimate;

  /// No description provided for @noAgentInTeamShort.
  ///
  /// In fr, this message translates to:
  /// **'Aucun agent dans votre équipe'**
  String get noAgentInTeamShort;

  /// No description provided for @noGridWord.
  ///
  /// In fr, this message translates to:
  /// **'Sans grille'**
  String get noGridWord;

  /// No description provided for @estimatedDetail.
  ///
  /// In fr, this message translates to:
  /// **'Détail estimé'**
  String get estimatedDetail;

  /// No description provided for @payToApprove.
  ///
  /// In fr, this message translates to:
  /// **'Paie de {run} · à valider'**
  String payToApprove(String run);

  /// No description provided for @proposeBeforeValidation.
  ///
  /// In fr, this message translates to:
  /// **'Proposez une prime ou une retenue avant la validation : l’administrateur décide, l’agent est prévenu.'**
  String get proposeBeforeValidation;

  /// No description provided for @proposalsPending.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, one{{count} proposition en attente} other{{count} propositions en attente}}'**
  String proposalsPending(int count);

  /// No description provided for @adjustedWord.
  ///
  /// In fr, this message translates to:
  /// **'ajusté'**
  String get adjustedWord;

  /// No description provided for @proposeWord.
  ///
  /// In fr, this message translates to:
  /// **'Proposer'**
  String get proposeWord;

  /// No description provided for @proposalSentAdmin.
  ///
  /// In fr, this message translates to:
  /// **'Proposition envoyée à l’administrateur'**
  String get proposalSentAdmin;

  /// No description provided for @bonusWord.
  ///
  /// In fr, this message translates to:
  /// **'Prime'**
  String get bonusWord;

  /// No description provided for @deductionWord.
  ///
  /// In fr, this message translates to:
  /// **'Retenue'**
  String get deductionWord;

  /// No description provided for @amountWord.
  ///
  /// In fr, this message translates to:
  /// **'Montant'**
  String get amountWord;

  /// No description provided for @reasonSeenByAgent.
  ///
  /// In fr, this message translates to:
  /// **'Motif (vu par l’agent)'**
  String get reasonSeenByAgent;

  /// No description provided for @adjustmentReasonHint.
  ///
  /// In fr, this message translates to:
  /// **'Ex. Meilleur résultat de l’équipe'**
  String get adjustmentReasonHint;

  /// No description provided for @proposeBonus.
  ///
  /// In fr, this message translates to:
  /// **'Proposer la prime'**
  String get proposeBonus;

  /// No description provided for @proposeDeduction.
  ///
  /// In fr, this message translates to:
  /// **'Proposer la retenue'**
  String get proposeDeduction;

  /// No description provided for @alreadyProposed.
  ///
  /// In fr, this message translates to:
  /// **'Déjà proposé'**
  String get alreadyProposed;

  /// No description provided for @approvedWord.
  ///
  /// In fr, this message translates to:
  /// **'Approuvé'**
  String get approvedWord;

  /// No description provided for @refusedWord.
  ///
  /// In fr, this message translates to:
  /// **'Refusé'**
  String get refusedWord;

  /// No description provided for @faceIdFingerprint.
  ///
  /// In fr, this message translates to:
  /// **'Face ID / empreinte'**
  String get faceIdFingerprint;

  /// No description provided for @verificationCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Vérification annulée ou refusée.'**
  String get verificationCancelled;

  /// No description provided for @appLocked.
  ///
  /// In fr, this message translates to:
  /// **'Application verrouillée'**
  String get appLocked;

  /// No description provided for @unlockWith.
  ///
  /// In fr, this message translates to:
  /// **'Déverrouiller avec {method}'**
  String unlockWith(String method);

  /// No description provided for @fingerprintWord.
  ///
  /// In fr, this message translates to:
  /// **'empreinte'**
  String get fingerprintWord;

  /// No description provided for @verificationFailed.
  ///
  /// In fr, this message translates to:
  /// **'Vérification non aboutie : le déverrouillage n’est pas activé.'**
  String get verificationFailed;

  /// No description provided for @securityWord.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get securityWord;

  /// No description provided for @biometricFooter.
  ///
  /// In fr, this message translates to:
  /// **'L’app demande {method} à son ouverture et après 2 minutes en arrière-plan. Le code du téléphone reste possible en secours.'**
  String biometricFooter(String method);

  /// No description provided for @triggerSafetyAlertQ.
  ///
  /// In fr, this message translates to:
  /// **'Déclencher une alerte sécurité ?'**
  String get triggerSafetyAlertQ;

  /// No description provided for @chiefNotifiedImmediately.
  ///
  /// In fr, this message translates to:
  /// **'Votre chef et votre structure seront prévenus immédiatement, avec votre position.'**
  String get chiefNotifiedImmediately;

  /// No description provided for @alertVerb.
  ///
  /// In fr, this message translates to:
  /// **'Alerter'**
  String get alertVerb;

  /// No description provided for @safetyAlertInProgressOpen.
  ///
  /// In fr, this message translates to:
  /// **'Alerte sécurité en cours. Ouvrir'**
  String get safetyAlertInProgressOpen;

  /// No description provided for @alertWaitingNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Alerte en attente du réseau'**
  String get alertWaitingNetwork;

  /// No description provided for @safetyAlertInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Alerte sécurité en cours'**
  String get safetyAlertInProgress;

  /// No description provided for @notifiesChiefOrg.
  ///
  /// In fr, this message translates to:
  /// **'Prévient votre chef et votre structure'**
  String get notifiesChiefOrg;

  /// No description provided for @holdMore.
  ///
  /// In fr, this message translates to:
  /// **'Maintenez encore…'**
  String get holdMore;

  /// No description provided for @inDangerHold.
  ///
  /// In fr, this message translates to:
  /// **'En danger ? Maintenez 2 secondes pour prévenir votre chef et votre structure.'**
  String get inDangerHold;

  /// No description provided for @sendingAlert.
  ///
  /// In fr, this message translates to:
  /// **'Envoi de l’alerte…'**
  String get sendingAlert;

  /// No description provided for @noNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Pas de réseau'**
  String get noNetwork;

  /// No description provided for @alertSent.
  ///
  /// In fr, this message translates to:
  /// **'Alerte envoyée'**
  String get alertSent;

  /// No description provided for @noAlertInProgress.
  ///
  /// In fr, this message translates to:
  /// **'Aucune alerte en cours'**
  String get noAlertInProgress;

  /// No description provided for @alertWillSendOnNetwork.
  ///
  /// In fr, this message translates to:
  /// **'L’alerte partira dès le retour du réseau. Appelez directement si vous le pouvez.'**
  String get alertWillSendOnNetwork;

  /// No description provided for @chiefNotified.
  ///
  /// In fr, this message translates to:
  /// **'Votre chef et votre structure sont prévenus.'**
  String get chiefNotified;

  /// No description provided for @positionAttached.
  ///
  /// In fr, this message translates to:
  /// **'Votre position est jointe à l’alerte.'**
  String get positionAttached;

  /// No description provided for @alertClosedOrCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Votre alerte a été close ou annulée.'**
  String get alertClosedOrCancelled;

  /// No description provided for @handlingByName.
  ///
  /// In fr, this message translates to:
  /// **'{name} s’en occupe'**
  String handlingByName(String name);

  /// No description provided for @sentAt.
  ///
  /// In fr, this message translates to:
  /// **'Envoyée à {time}'**
  String sentAt(String time);

  /// No description provided for @positionSent.
  ///
  /// In fr, this message translates to:
  /// **'Position transmise'**
  String get positionSent;

  /// No description provided for @positionUnavailableCap.
  ///
  /// In fr, this message translates to:
  /// **'Position indisponible'**
  String get positionUnavailableCap;

  /// No description provided for @accuracyMeters.
  ///
  /// In fr, this message translates to:
  /// **'À {meters} m près'**
  String accuracyMeters(int meters);

  /// No description provided for @callLeadName.
  ///
  /// In fr, this message translates to:
  /// **'Appeler {name} (mon chef)'**
  String callLeadName(String name);

  /// No description provided for @sendMyPosition.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer ma position actuelle'**
  String get sendMyPosition;

  /// No description provided for @positionSentMsg.
  ///
  /// In fr, this message translates to:
  /// **'Position envoyée'**
  String get positionSentMsg;

  /// No description provided for @cancelAlertQ.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l’alerte ?'**
  String get cancelAlertQ;

  /// No description provided for @falseAlarmInfo.
  ///
  /// In fr, this message translates to:
  /// **'Votre chef et votre structure seront informés qu’il s’agit d’une fausse alerte.'**
  String get falseAlarmInfo;

  /// No description provided for @cancelAlert.
  ///
  /// In fr, this message translates to:
  /// **'Annuler l’alerte'**
  String get cancelAlert;

  /// No description provided for @alertCancelled.
  ///
  /// In fr, this message translates to:
  /// **'Alerte annulée'**
  String get alertCancelled;

  /// No description provided for @falseAlarmCancel.
  ///
  /// In fr, this message translates to:
  /// **'Fausse alerte ? Annuler l’alerte'**
  String get falseAlarmCancel;

  /// No description provided for @backWord.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get backWord;

  /// No description provided for @goodResume.
  ///
  /// In fr, this message translates to:
  /// **'Bonne reprise !'**
  String get goodResume;

  /// No description provided for @pinchToZoom.
  ///
  /// In fr, this message translates to:
  /// **'Écartez deux doigts pour zoomer'**
  String get pinchToZoom;

  /// No description provided for @placeWord.
  ///
  /// In fr, this message translates to:
  /// **'Quartier, ville'**
  String get placeWord;

  /// No description provided for @approxDistrictHint.
  ///
  /// In fr, this message translates to:
  /// **'Position approximative : le centre du quartier. Une fois devant le commerce, touchez « Localiser » pour enregistrer sa vraie position.'**
  String get approxDistrictHint;

  /// No description provided for @approxCityHint.
  ///
  /// In fr, this message translates to:
  /// **'Position approximative : le centre de la ville (quartier introuvable sur la carte). Une fois devant le commerce, touchez « Localiser ».'**
  String get approxCityHint;

  /// No description provided for @directionsToDistrict.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire vers le quartier'**
  String get directionsToDistrict;

  /// No description provided for @directionsToCity.
  ///
  /// In fr, this message translates to:
  /// **'Itinéraire vers le centre-ville'**
  String get directionsToCity;

  /// No description provided for @approxGroup.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 point de vente à localiser} other{{count} points de vente à localiser}}'**
  String approxGroup(int count);

  /// No description provided for @cityWord.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get cityWord;

  /// No description provided for @districtWord.
  ///
  /// In fr, this message translates to:
  /// **'Quartier'**
  String get districtWord;

  /// No description provided for @purchaseNeedsQuantity.
  ///
  /// In fr, this message translates to:
  /// **'« {result} » indique « {option} » : saisissez au moins une quantité dans « {purchases} ».'**
  String purchaseNeedsQuantity(String result, String option, String purchases);

  /// No description provided for @purchaseNotBought.
  ///
  /// In fr, this message translates to:
  /// **'« {result} » indique « {option} » : laissez les quantités de « {purchases} » à 0, ou choisissez « {bought} ».'**
  String purchaseNotBought(
    String result,
    String option,
    String purchases,
    String bought,
  );
}

class _LDelegate extends LocalizationsDelegate<L> {
  const _LDelegate();

  @override
  Future<L> load(Locale locale) {
    return SynchronousFuture<L>(lookupL(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_LDelegate old) => false;
}

L lookupL(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return LEn();
    case 'fr':
      return LFr();
  }

  throw FlutterError(
    'L.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
