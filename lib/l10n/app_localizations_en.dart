// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LEn extends L {
  LEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'French or English';

  @override
  String get languageFrench => 'French';

  @override
  String get languageEnglish => 'English';

  @override
  String get appearance => 'Appearance';

  @override
  String get navDay => 'Day';

  @override
  String get navMissions => 'Missions';

  @override
  String get navOutlets => 'Points of sale';

  @override
  String get navVan => 'Van';

  @override
  String get navProfile => 'Profile';

  @override
  String get navTeam => 'Team';

  @override
  String get navMap => 'Map';

  @override
  String get navRequests => 'Requests';

  @override
  String get retry => 'Try again';

  @override
  String get logout => 'Sign out';

  @override
  String get offlineSaved => 'Offline · Data saved on your phone';

  @override
  String offlineSince(String when) {
    return 'Offline · Data from your last connection ($when)';
  }

  @override
  String whenYesterday(String time) {
    return 'yesterday at $time';
  }

  @override
  String whenDate(String date, String time) {
    return 'on $date at $time';
  }

  @override
  String get suspendedTitle => 'Access suspended';

  @override
  String suspendedBody(String org) {
    return '$org’s subscription is suspended. Your location is no longer shared. Contact your manager.';
  }

  @override
  String get pendingTitle => 'Account pending';

  @override
  String get pendingTitleRejected => 'Registration not accepted';

  @override
  String pendingBody(String org) {
    return '$org’s registration is being reviewed by the publisher. You’ll get access as soon as it’s approved.';
  }

  @override
  String pendingBodyRejected(String org) {
    return '$org’s registration was not accepted by the publisher.';
  }

  @override
  String get logoutConfirmTitle => 'Sign out?';

  @override
  String logoutPendingWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Warning: $count items haven’t been sent yet and will be lost. Reconnect to the network before signing out.',
      one:
          'Warning: one item hasn’t been sent yet and will be lost. Reconnect to the network before signing out.',
    );
    return '$_temp0';
  }

  @override
  String get logoutNormal =>
      'You’ll need to enter your number and password again.';

  @override
  String get photoTitle => 'Profile photo';

  @override
  String get photoTake => 'Take a photo';

  @override
  String get photoGallery => 'Choose from gallery';

  @override
  String get photoRemove => 'Remove photo';

  @override
  String get photoRemoved => 'Photo removed';

  @override
  String get photoUpdated => 'Photo updated';

  @override
  String get photoDenied =>
      'Access to the camera or photos was denied. Allow it in your phone settings.';

  @override
  String get changePhoto => 'Change profile photo';

  @override
  String get roleTeamLead => 'Team lead';

  @override
  String get roleAgent => 'Field agent';

  @override
  String get myActivity => 'My activity';

  @override
  String get myWeek => 'My week';

  @override
  String get myWeekSub => 'Hours, goal and forms';

  @override
  String get myStats => 'My statistics';

  @override
  String get myStatsSub => 'My forms, sales, stockouts and prices';

  @override
  String get myEarnings => 'My earnings';

  @override
  String get teamEarnings => 'Team earnings';

  @override
  String get security => 'Safety';

  @override
  String get settingsHeader => 'Settings';

  @override
  String get myAccount => 'My account';

  @override
  String get myAccountSub => 'Details, password, lock';

  @override
  String get notifications => 'Notifications';

  @override
  String get help => 'Help';

  @override
  String helpSub(String org) {
    return 'Discover the app, contact $org';
  }

  @override
  String get themeAuto => 'Automatic';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get myTeam => 'My team';

  @override
  String get teamNoLead => 'No lead assigned';

  @override
  String teamLead(String name) {
    return 'Lead: $name';
  }

  @override
  String get myInfo => 'My details';

  @override
  String get phoneFooter =>
      'Your number is used to sign in: only your organization can change it.';

  @override
  String get personalInfo => 'Personal details';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get passwordLabel => 'Password';

  @override
  String get privacy => 'Privacy';

  @override
  String get pauseIncluded => ', breaks included';

  @override
  String get pauseExcluded => ', excluding breaks';

  @override
  String privacyFooter(String org, String pause) {
    return 'Your location is shared with $org only during your workday$pause. Tracking stops as soon as you end the day.';
  }

  @override
  String get locationSharing => 'Location sharing';

  @override
  String get onDuty => 'On duty';

  @override
  String get discoverApp => 'Discover the app';

  @override
  String get discoverAppSub => 'The main screens in a few pages';

  @override
  String get myOrg => 'My organization';

  @override
  String get callOrg => 'Call the organization';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get fieldRequired => 'Required field';

  @override
  String get accountInfoTitle => 'Information';

  @override
  String get identity => 'Identity';

  @override
  String get accountNameFooter =>
      'Your name is shown to your manager and your organization.';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get contactHeader => 'Contact';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailInvalid => 'Invalid email';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get passwordChanged =>
      'Password changed. Your other devices have been signed out.';

  @override
  String get currentPasswordWrong => 'Current password is incorrect';

  @override
  String get currentPasswordHeader => 'Current password';

  @override
  String get currentLabel => 'Current';

  @override
  String get enterCurrentPassword => 'Enter your current password';

  @override
  String get newPasswordHeader => 'New password';

  @override
  String get newLabel => 'New';

  @override
  String passwordMinChars(int count) {
    return '$count characters minimum';
  }

  @override
  String get passwordChooseDifferent => 'Choose a different password';

  @override
  String get confirmLabel => 'Confirm';

  @override
  String get passwordMismatch => 'The two entries do not match';

  @override
  String get ruleDifferent => 'Different from current password';

  @override
  String get ruleMatch => 'The two entries match';

  @override
  String get passwordLogoutNote =>
      'Your other devices will be signed out. You stay signed in on this one.';

  @override
  String get teamWarnNoGroup =>
      'You are not attached to any group: your zones and your group\'s missions will appear as soon as your organization adds you.';

  @override
  String get teamWarnGroupNoZone =>
      'Your group has no zone yet. Contact your team lead.';

  @override
  String get teamWarnNoZone =>
      'No zone is open to you yet. Contact your team lead.';

  @override
  String callContact(String name) {
    return 'Call $name';
  }

  @override
  String whatsappContact(String name) {
    return 'WhatsApp $name';
  }

  @override
  String get loadingShort => 'Loading…';

  @override
  String get teamOffline => 'Team unavailable offline';

  @override
  String get groupLabel => 'Group';

  @override
  String get noneMasc => 'None';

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
  String get notAssigned => 'Not assigned';

  @override
  String get myZones => 'My zones';

  @override
  String get myZone => 'My zone';

  @override
  String get noneFem => 'None';

  @override
  String get myGroup => 'My group';

  @override
  String get myLead => 'My team lead';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String updateUnsupportedPlain(String current) {
    return 'This version of the app ($current) is no longer supported.';
  }

  @override
  String updateUnsupportedWithVersion(String current, String version) {
    return 'This version of the app ($current) is no longer supported: install version $version or newer.';
  }

  @override
  String get updateOfflineData =>
      'Your days and forms saved on the phone will be sent after the update.';

  @override
  String get updateDownload => 'Download the update';

  @override
  String get updateAskLink =>
      'Ask your organization for the link to the new version.';

  @override
  String updateAvailableShort(String version) {
    return 'Version $version available.';
  }

  @override
  String get updateNow => 'Update';

  @override
  String get updateWhatsNew => 'What’s new';

  @override
  String updateNewVersion(String version) {
    return 'Version $version';
  }

  @override
  String get updateRecommended =>
      'A recommended update is available. Install it as soon as possible.';

  @override
  String get updateNewAvailable => 'A new version of the app is available.';

  @override
  String get later => 'Later';

  @override
  String get pushGiveRejectReason => 'Give the reason for the refusal.';

  @override
  String get pushZoneApproved => 'Zone request approved.';

  @override
  String get pushStayInformed => 'Stay informed';

  @override
  String get pushPointRequests =>
      'Your team\'s zone requests, to approve directly from the notification.';

  @override
  String get pushPointAlerts =>
      'Alerts: lateness, leaving the zone, GPS turned off.';

  @override
  String get pushPointAnswers => 'The answer to your zone requests.';

  @override
  String get pushPointMissions => 'New missions and forms to correct.';

  @override
  String get pushPointMessages =>
      'Messages and payments, even when the app is closed.';

  @override
  String get pushEnable => 'Enable notifications';

  @override
  String get openSettings => 'Open settings';

  @override
  String get understood => 'Got it';

  @override
  String get see => 'View';

  @override
  String daysPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '$count day',
    );
    return '$_temp0';
  }

  @override
  String formsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forms',
      one: '$count form',
    );
    return '$_temp0';
  }

  @override
  String formsSentPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forms sent',
      one: '$count form sent',
    );
    return '$_temp0';
  }

  @override
  String rejectedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rejected',
      one: '$count rejected',
    );
    return '$_temp0';
  }

  @override
  String get locBlockedTitle => 'Location blocked by the browser';

  @override
  String get locBlockedWebMsg =>
      'Allow location for this site: tap the padlock to the left of the address, then “Location” → Allow. Then reload the page.';

  @override
  String get locEnableTitle => 'Turn on location';

  @override
  String get locServiceDisabledMsg =>
      'The phone’s location is turned off. Turn it on to start your day.';

  @override
  String get locDeniedTitle => 'Permission denied';

  @override
  String get locDeniedMsg =>
      'Allow location access in the app settings to start your day.';

  @override
  String get locShareTitle => 'Sharing your location';

  @override
  String locShareWithPause(String structure) {
    return 'Your location is shared with $structure only during your day, breaks included.';
  }

  @override
  String locShareNoPause(String structure) {
    return 'Your location is shared with $structure only during your day, outside breaks.';
  }

  @override
  String get locTrackingStops => 'Tracking stops as soon as you end your day.';

  @override
  String get locWebNote =>
      'Web version: location is only shared while this page stays open and the screen is on. For tracking with the screen off, use the mobile app.';

  @override
  String get locNotifNote =>
      'A notification stays visible while tracking is active.';

  @override
  String get locAllowContinue => 'Allow and continue';

  @override
  String zoneConfirmed(String name) {
    return 'Zone $name confirmed';
  }

  @override
  String zoneRequestSent(String name) {
    return 'Request sent: your manager must approve zone $name';
  }

  @override
  String get zoneWhereToday => 'Where are you working today?';

  @override
  String get zoneChooseWithPlaces => 'Choose a zone that still has places.';

  @override
  String get zoneNoGroup =>
      'You are not attached to any group. Contact your manager to get zones.';

  @override
  String get zoneNoneAssigned => 'No zone is assigned to you right now.';

  @override
  String get zonePlacesUnlimited => 'Unlimited places';

  @override
  String get zoneFull => 'Full';

  @override
  String zonePlacesLeft(int count, int capacity) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places left of $capacity',
      one: '$count place left of $capacity',
    );
    return '$_temp0';
  }

  @override
  String get zoneSemCurrent => ', your current zone';

  @override
  String get zoneValidationPossible => ' · approval possible';

  @override
  String get zoneNoMission => 'No mission in this zone';

  @override
  String get goalManual => 'Approval by your lead';

  @override
  String goalTotal(String value) {
    return '$value in total';
  }

  @override
  String goalForms(String value) {
    return '$value forms';
  }

  @override
  String get objective => 'Objective';

  @override
  String get toReach => 'To reach';

  @override
  String get progress => 'Progress';

  @override
  String progressValue(String current, String target, String percent) {
    return '$current of $target · $percent%';
  }

  @override
  String get dueDate => 'Due date';

  @override
  String get formToFill => 'Form to fill in';

  @override
  String get zoneStartHint =>
      'Choose this zone then start your day to send your forms.';

  @override
  String outsideZoneSince(String zone, String since) {
    return 'Outside $zone for $since';
  }

  @override
  String outsideZoneDistance(String meters) {
    return ', $meters away';
  }

  @override
  String get leadWarnedYes => 'Your manager has been notified.';

  @override
  String leadWarnedNo(int minutes) {
    return 'Your manager will be notified after $minutes min.';
  }

  @override
  String get positionWaiting => 'Waiting for location';

  @override
  String outsideSince(String since) {
    return 'Outside the zone for $since';
  }

  @override
  String get inYourZone => 'Inside your zone';

  @override
  String zoneCardSemantics(String zone, String label) {
    return 'My zone, $zone: $label. Open the map';
  }

  @override
  String get noZoneToday => 'No zone for today';

  @override
  String get recenter => 'Recenter';

  @override
  String get mapStyle => 'Map style';

  @override
  String weekShortcutSummary(String hours, String days, String forms) {
    return '$hours · $days · $forms';
  }

  @override
  String get weekPrevious => 'Previous week';

  @override
  String get weekNext => 'Next week';

  @override
  String get thisWeek => 'This week';

  @override
  String get weekWorkedTime => 'TIME WORKED';

  @override
  String get weekNoDay => 'no day';

  @override
  String weekOfTarget(String hours) {
    return 'of $hours target';
  }

  @override
  String weekObjectivePct(int percent, int days, String perDay) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other:
          '$percent% of the target for your $days days worked ($perDay per day)',
      one:
          '$percent% of the target for your $days day worked ($perDay per day)',
    );
    return '$_temp0';
  }

  @override
  String get daysLabel => 'Days';

  @override
  String get workedHint => 'worked';

  @override
  String get formsLabel => 'Forms';

  @override
  String get sentHint => 'sent';

  @override
  String get averageLabel => 'Average';

  @override
  String get perDayHint => 'per day';

  @override
  String get weekMissionsHeader => 'My missions this week';

  @override
  String get dayByDay => 'Day by day';

  @override
  String get weekSameAsPrevious => 'Same as the previous week';

  @override
  String weekVsPrevious(String delta) {
    return '$delta compared with the previous week';
  }

  @override
  String weekHoursSemantics(String list) {
    return 'Hours per day: $list';
  }

  @override
  String get hoursPerDay => 'Hours per day';

  @override
  String objectiveHours(String hours) {
    return 'Target $hours';
  }

  @override
  String get myDay => 'My day';

  @override
  String trackingInterrupted(String duration) {
    return 'Tracking interrupted for $duration (page left or screen off). It has resumed.';
  }

  @override
  String get startNeedLocation =>
      'Location access is required to start the day.';

  @override
  String get dayResumed => 'Day resumed: your time continues.';

  @override
  String get dayStarted => 'Day started. Good luck!';

  @override
  String get endDayTitle => 'End the day?';

  @override
  String get endDayMessage =>
      'Sharing your location stops and your place in the zone is freed.';

  @override
  String get endDayConfirm => 'End my day';

  @override
  String get dayEnded => 'Day ended. Thank you!';

  @override
  String get pauseStarted => 'Break started';

  @override
  String get resumeGood => 'Welcome back!';

  @override
  String get dayActive => 'Day in progress';

  @override
  String get dayPaused => 'Paused';

  @override
  String get dayInterrupted => 'Day interrupted';

  @override
  String get dayNotStarted => 'Day not started';

  @override
  String get dayReadyToStart => 'Ready to start';

  @override
  String workedSemantics(String worked, String target) {
    return 'Time worked: $worked of $target';
  }

  @override
  String ofTarget(String target) {
    return 'of $target';
  }

  @override
  String get alreadyWorkedToday => 'Already worked today';

  @override
  String endedAtResumeZone(String time) {
    return 'Ended at $time. Choose your zone to resume it.';
  }

  @override
  String endedAtNoCount(String time) {
    return 'Ended at $time. The break does not count.';
  }

  @override
  String get dayObjective => 'Day’s goal';

  @override
  String fieldTime(String target) {
    return '$target in the field';
  }

  @override
  String get chooseZoneToStart => 'Choose your zone to begin.';

  @override
  String get startWhenInZone => 'Start when you reach your zone.';

  @override
  String get metricStart => 'Start';

  @override
  String get metricPauses => 'Breaks';

  @override
  String get metricRemaining => 'Remaining';

  @override
  String get gpsOffTitle => 'Location not shared';

  @override
  String get gpsUnavailable => 'GPS unavailable';

  @override
  String get toCheck => 'To check';

  @override
  String get batterySaver => 'Battery saver';

  @override
  String trackingLight(int pct) {
    return 'Reduced tracking · $pct%';
  }

  @override
  String get positionShared => 'Location shared';

  @override
  String get searching => 'Searching…';

  @override
  String get offline => 'Offline';

  @override
  String pendingWaiting(int count) {
    return '$count pending';
  }

  @override
  String get dataKept => 'Data saved';

  @override
  String get sending => 'Sending';

  @override
  String get dataSent => 'Data sent';

  @override
  String get upToDate => 'Up to date';

  @override
  String get trackingHeader => 'Tracking';

  @override
  String get webTrackingFooter =>
      'Web version: keep this page open and the screen on during your day. For tracking with the screen off, use the mobile app.';

  @override
  String get zoneOfDay => 'Today’s zone';

  @override
  String get yourZone => 'your zone';

  @override
  String keepZonePending(String zone) {
    return 'You keep $zone while waiting for your manager’s reply.';
  }

  @override
  String get managerNotifiedDecision =>
      'Your manager has been notified. The decision will appear here.';

  @override
  String get zoneRequested => 'Zone requested';

  @override
  String get zoneWord => 'Zone';

  @override
  String get awaitingApproval => 'Awaiting approval';

  @override
  String get change => 'Change';

  @override
  String get cancelRequest => 'Cancel the request';

  @override
  String get messageLabel => 'Message';

  @override
  String get closeMessage => 'Close the message';

  @override
  String get pause => 'Pause';

  @override
  String get endLabel => 'End';

  @override
  String get resumeLabel => 'Resume';

  @override
  String get approvalPending => 'Approval pending';

  @override
  String get chooseMyZone => 'Choose my zone';

  @override
  String get mobileOnlyNote =>
      'Your organization requires continuous tracking, even with the screen off: start your day from the PerformX mobile app.';

  @override
  String get startOnMobile => 'Day to start on the mobile app';

  @override
  String get resumeMyDay => 'Resume my day';

  @override
  String get startMyDay => 'Start my day';

  @override
  String get measureStock => 'Stock';

  @override
  String get measurePrice => 'Sale price';

  @override
  String get measureSold => 'Sold';

  @override
  String get measureLosses => 'Losses';

  @override
  String get measureOrdered => 'Ordered';

  @override
  String get fieldYes => 'Yes';

  @override
  String get fieldNo => 'No';

  @override
  String get photoAttached => 'Photo attached';

  @override
  String productsReadCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n products recorded',
      one: '$n product recorded',
    );
    return '$_temp0';
  }

  @override
  String rupturesSuffix(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n out of stock',
      one: '$n out of stock',
    );
    return ' · $_temp0';
  }

  @override
  String readingsDone(int done, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done/$total recorded',
      one: '$done/$total recorded',
    );
    return '$_temp0';
  }

  @override
  String get readAtLeastOne => 'Record at least one product';

  @override
  String get noProductToRead => 'No product to record: the catalog is empty.';

  @override
  String get searchProduct => 'Search a product';

  @override
  String get competitor => 'Competitor';

  @override
  String get competitorTag => 'competitor';

  @override
  String get aiSuggested => 'Suggested by AI, to check';

  @override
  String get present => 'In stock';

  @override
  String get outOfStock => 'Out of stock';

  @override
  String get outOfStockLong => 'Out of stock';

  @override
  String byPackaging(String name) {
    return 'By $name';
  }

  @override
  String oneUnitLess(String unit) {
    return 'One $unit less';
  }

  @override
  String oneUnitMore(String unit) {
    return 'One $unit more';
  }

  @override
  String get answers => 'Answers';

  @override
  String get noPhoto => 'No photo.';

  @override
  String get productFallback => 'Product';

  @override
  String get unitFallback => 'Unit';

  @override
  String get noProductRead => 'No product recorded.';

  @override
  String get newMission => 'New mission';

  @override
  String missionsInProgress(int count) {
    return '$count in progress';
  }

  @override
  String segmentOpen(int count) {
    return 'In progress ($count)';
  }

  @override
  String segmentDone(int count) {
    return 'Completed ($count)';
  }

  @override
  String get noMissionInFilter => 'No mission in this filter.';

  @override
  String get noMissionDone => 'No completed mission.';

  @override
  String get noMissionOpen =>
      'No mission in progress.\nYour missions will appear here.';

  @override
  String get statusTodo => 'To do';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusAchieved => 'Reached';

  @override
  String get statusFailed => 'Failed';

  @override
  String get inMyZone => 'In my zone';

  @override
  String toDoIn(String zone) {
    return 'To do in $zone';
  }

  @override
  String get noMissionInZoneToday => 'No mission in your zone today';

  @override
  String get otherZones => 'Other zones';

  @override
  String toDoInLow(String zones) {
    return 'to do in $zones';
  }

  @override
  String get deactivated => 'Deactivated';

  @override
  String get personal => 'Personal';

  @override
  String get managerApproval => 'Manager approval';

  @override
  String xOfY(String current, String target) {
    return '$current of $target';
  }

  @override
  String beforeDate(String date) {
    return 'before $date';
  }

  @override
  String missionSemantics(String title, String status, String percent) {
    return '$title, $status, $percent%';
  }

  @override
  String get scopeAll => 'All';

  @override
  String get scopeMine => 'Mine';

  @override
  String get scopeContributed => 'My contributions';

  @override
  String get rejectionDayRequired =>
      'Start your day in the mission\'s zone, then resend it.';

  @override
  String get rejectionWrongZone =>
      'Resend it during a day in one of the mission\'s zones.';

  @override
  String get rejectionInvalidForm => 'Fix the flagged fields then resend it.';

  @override
  String get rejectionMissionClosed =>
      'The mission is closed: it can no longer be sent. Delete it.';

  @override
  String get rejectionNotFound =>
      'The mission is no longer available to you. Delete it.';

  @override
  String get rejectionVisitFormNotAllowed =>
      'This form is no longer offered for visits. Delete it.';

  @override
  String get rejectionTooFar => 'Go back to the outlet, then resend it.';

  @override
  String get rejectionDefault => 'Fix it then resend it, or delete it.';

  @override
  String rejectedFormsBanner(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rejected forms: fix or delete.',
      one: '$n rejected form: fix or delete.',
    );
    return '$_temp0';
  }

  @override
  String get noRejectedForm => 'No rejected form.';

  @override
  String get rejectedFormsTitle => 'Rejected forms';

  @override
  String get rejectedFormsIntro =>
      'The server did not accept them. They are kept on your phone until you fix or delete them.';

  @override
  String submittedAtOn(String date, String time) {
    return 'Entered on $date at $time';
  }

  @override
  String get rejectedWord => 'Rejected';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get correctLabel => 'Fix';

  @override
  String get newOutlet => 'New point of sale';

  @override
  String myRoute(int count) {
    return 'My route ($count to visit)';
  }

  @override
  String get notYetVisited => 'Not yet visited';

  @override
  String get toVisit => 'To visit';

  @override
  String visitedCount(int count) {
    return 'Visited ($count)';
  }

  @override
  String get listView => 'List';

  @override
  String get mapView => 'Map';

  @override
  String get noVisitYet =>
      'No visit yet: tap \"Visit\" at the top of the sheet.';

  @override
  String get allVisited => 'All outlets have been visited. Well done!';

  @override
  String visitsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n visits',
      one: '$n visit',
    );
    return '$_temp0';
  }

  @override
  String dateAtTime(String date, String time) {
    return '$date at $time';
  }

  @override
  String get toLocate => 'To locate';

  @override
  String get saveLabel => 'Save';

  @override
  String get createLabel => 'Create';

  @override
  String get choose => 'Choose';

  @override
  String get editMission => 'Edit mission';

  @override
  String get chooseAtLeastOneZone =>
      'Choose at least one zone where the mission takes place';

  @override
  String get chooseFormType => 'Choose the form type';

  @override
  String get chooseGroup => 'Choose the group';

  @override
  String get chooseAgent => 'Choose the agent';

  @override
  String get chooseSumField => 'Choose the field to sum';

  @override
  String get missionCreated => 'Mission created: the team sees it right away';

  @override
  String get missionUpdated => 'Mission updated';

  @override
  String get dueHelp => 'Mission due date';

  @override
  String get missionWord => 'Mission';

  @override
  String get titleLabel => 'Title';

  @override
  String get giveTitle => 'Give a title';

  @override
  String get instructions => 'Instructions';

  @override
  String get formWord => 'Form';

  @override
  String get formFooter => 'Agents fill in this form at each visit or action.';

  @override
  String get typeLabel => 'Type';

  @override
  String get formTypeTitle => 'Form type';

  @override
  String get forWhom => 'For whom';

  @override
  String get footerGroup =>
      'Team goal: all agents in the group contribute to it.';

  @override
  String get footerOpen =>
      'Any agent who chooses one of its zones can contribute.';

  @override
  String get footerAgent => 'Only this agent sees the mission.';

  @override
  String get assignGroup => 'A group';

  @override
  String get assignAgent => 'An agent';

  @override
  String get assignOpen => 'Open';

  @override
  String get agentLabel => 'Agent';

  @override
  String get whereLabel => 'Where';

  @override
  String get whereFooter =>
      'The agent sees the mission by choosing one of these zones and sends forms there.';

  @override
  String get zonesOffline => 'Zones unavailable offline';

  @override
  String get noZoneForChoice => 'No zone available for this choice';

  @override
  String get methodFixedFooter =>
      'The calculation method cannot change once the mission is created.';

  @override
  String get manualFooter =>
      'You declare the mission reached or failed yourself.';

  @override
  String get autoFooter =>
      'Progress is computed automatically from accepted forms.';

  @override
  String get measure => 'Measure';

  @override
  String get measureTitle => 'Progress measure';

  @override
  String get sumField => 'Summed field';

  @override
  String get sumFieldTitle => 'Field to sum';

  @override
  String get totalTarget => 'Target total';

  @override
  String get positiveTarget => 'Enter a positive target';

  @override
  String get removeDueDate => 'Remove the due date';

  @override
  String get noFormType => 'No form type: ask the administrator to create one.';

  @override
  String get methodCount => 'Number of forms';

  @override
  String get methodFieldSum => 'Sum of a field';

  @override
  String get methodManual => 'Approval by the lead';

  @override
  String aiPrefilled(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products pre-filled by AI: check the reading.',
      one: '$count product pre-filled by AI: check the reading.',
    );
    return '$_temp0';
  }

  @override
  String get discardDraftTitle => 'Clear the draft?';

  @override
  String get discardDraftMsg =>
      'The entered values and photos taken will be lost.';

  @override
  String get discard => 'Clear';

  @override
  String get completeFlagged => 'Complete the flagged fields.';

  @override
  String get formSent => 'Form sent.';

  @override
  String get formSavedOffline =>
      'Form saved on the phone. It will be sent as soon as the network returns.';

  @override
  String get correctForm => 'Fix the form';

  @override
  String get visitWord => 'Visit';

  @override
  String get newForm => 'New form';

  @override
  String rejectedReason(String reason) {
    return 'Rejected: $reason';
  }

  @override
  String draftResumed(String ago) {
    return 'Draft resumed ($ago).';
  }

  @override
  String get requiredFieldsDraft =>
      'Fields marked * are required. Your input is saved as a draft as you go.';

  @override
  String get requiredFields => 'Fields marked * are required.';

  @override
  String get noFieldToFill =>
      'No field to fill in: save to confirm your visit.';

  @override
  String get enterNumber => 'Enter a number';

  @override
  String unsupportedField(String label) {
    return '\"$label\": field not yet supported by this version of the app. Update it to fill it in.';
  }

  @override
  String get chooseDate => 'Choose a date';

  @override
  String get analysisSlow =>
      'The analysis is taking time: the photo will be analyzed after the visit is sent.';

  @override
  String get analysisOffline =>
      'No network: the photo will be analyzed after the visit is sent.';

  @override
  String get cameraUnavailable =>
      'Camera unavailable: allow it in the phone settings.';

  @override
  String get photoRequired => 'Photo required';

  @override
  String get photoTakenOpen => 'Photo taken, open full size';

  @override
  String get photoTaken => 'Photo taken';

  @override
  String takenAt(String time) {
    return 'Taken at $time';
  }

  @override
  String accuracySuffix(int meters) {
    return ', location within $meters m';
  }

  @override
  String takenAtNoGps(String time) {
    return 'Taken at $time, without location (GPS unavailable)';
  }

  @override
  String get retake => 'Retake';

  @override
  String get removeLabel => 'Remove';

  @override
  String get locating => 'Locating…';

  @override
  String get takePhoto => 'Take the photo';

  @override
  String get measuringPosition => 'Measuring position…';

  @override
  String get outletWord => 'Outlet';

  @override
  String get positionWillSave => 'Its location will be saved with your visit.';

  @override
  String get positionNotFound =>
      'Location not found: turn on location to compute the route.';

  @override
  String tooFarMsg(String distance, int radius) {
    return 'You are $distance away: get closer ($radius m at most).';
  }

  @override
  String onSiteMsg(String distance) {
    return 'You are on site ($distance away).';
  }

  @override
  String get refresh => 'Refresh';

  @override
  String get outletStatusTitle => 'Outlet status';

  @override
  String get outletStatusHint =>
      'Change it if the situation has evolved (e.g. first order: active customer).';

  @override
  String get outletComment => 'Comment about the outlet (optional)';

  @override
  String get aiAnalyzing =>
      'AI is analyzing the shelf… You can keep filling in the visit.';

  @override
  String shelfScore(int score) {
    return 'Shelf score: $score / 100';
  }

  @override
  String get aiReadingPrefilled =>
      'Product reading pre-filled by AI: check it before saving.';

  @override
  String get aiUnavailable => 'AI unavailable';

  @override
  String noAnalysis(String reason) {
    return 'No analysis: $reason.';
  }

  @override
  String get analysisFailed =>
      'The analysis failed: fill in the reading yourself.';

  @override
  String get analyzeShelf => 'Analyze the shelf with AI';

  @override
  String get rerunAnalysis => 'Rerun the analysis';

  @override
  String get aiExplain =>
      'AI spots products, counts facings and reads prices: the reading is pre-filled.';

  @override
  String get editLabel => 'Edit';

  @override
  String get editSubtitle => 'Title, instructions, target, due date';

  @override
  String get declareReached => 'Mark reached';

  @override
  String get declareFailed => 'Mark failed';

  @override
  String get deactivate => 'Deactivate';

  @override
  String get reactivate => 'Reactivate';

  @override
  String get deactivateSub => 'Agents no longer see it; nothing is lost';

  @override
  String get reactivateSub => 'Agents see it again';

  @override
  String get deleteMission => 'Delete the mission';

  @override
  String get missionReachedQ => 'Mission reached?';

  @override
  String get missionFailedQ => 'Mission failed?';

  @override
  String get reachedMsg =>
      'The team will be notified and the mission will move to \"Completed\".';

  @override
  String get failedMsg => 'The mission will be closed as not reached.';

  @override
  String get deleteMissionQ => 'Delete the mission?';

  @override
  String get deleteMissionMsg =>
      'Deletion is permanent. If forms have already been sent, deactivate it instead.';

  @override
  String get missionDeleted => 'Mission deleted';

  @override
  String get missionMarkedReached => 'Mission marked reached';

  @override
  String get missionMarkedFailed => 'Mission marked failed';

  @override
  String get missionDeactivated => 'Mission deactivated';

  @override
  String get missionReactivated => 'Mission reactivated';

  @override
  String get hasDependencies =>
      'Forms have already been received: deactivate the mission instead of deleting it.';

  @override
  String get manageMission => 'Manage the mission';

  @override
  String get teamGoal => 'Team goal';

  @override
  String get overview => 'Overview';

  @override
  String get myForms => 'My forms';

  @override
  String get methodFooterCount => 'Each form sent counts as 1.';

  @override
  String get methodFooterSum => 'The entered amounts are added up.';

  @override
  String get methodFooterOutlets =>
      'Each outlet visited counts once, on site only.';

  @override
  String get methodFooterManual => 'Your manager confirms the goal is reached.';

  @override
  String progressSemantics(String percent) {
    return 'Progress: $percent%';
  }

  @override
  String get manualLabel => 'manual';

  @override
  String get outletsToVisit => 'Outlets to visit';

  @override
  String get outletsOfMission => 'Outlets of the mission';

  @override
  String visitedOfTotal(int current, String target) {
    String _temp0 = intl.Intl.pluralLogic(
      current,
      locale: localeName,
      other: '$current visited of $target',
      one: '$current visited of $target',
    );
    return '$_temp0';
  }

  @override
  String get details => 'Details';

  @override
  String get validation => 'Validation';

  @override
  String get zonesLabel => 'Zones';

  @override
  String get remuneration => 'Pay';

  @override
  String get ownToMission => 'Specific to the mission';

  @override
  String get earningsHeader => 'What this mission pays';

  @override
  String get earningsFooterMission =>
      'Terms specific to this mission. Your earnings for the period are in \"My earnings\".';

  @override
  String get earningsFooterType =>
      'Terms of the mission type. Your earnings for the period are in \"My earnings\".';

  @override
  String get earningsFooterGrid =>
      'According to your pay grid. Your earnings for the period are in \"My earnings\".';

  @override
  String get perAcceptedForm => 'Per accepted form';

  @override
  String get commission => 'Commission';

  @override
  String commissionValue(String pct) {
    return '$pct% of amounts';
  }

  @override
  String bonusAt(String threshold) {
    return 'Bonus at $threshold% of the goal';
  }

  @override
  String formsUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'forms',
      one: 'form',
    );
    return '$_temp0';
  }

  @override
  String get myContribution => 'My contribution';

  @override
  String get contributionEmpty => 'Your approved forms will count here.';

  @override
  String shareOfTeam(String share) {
    return '$share% of the team\'s progress';
  }

  @override
  String get contributions => 'Contributions';

  @override
  String get tapAgentToSee => 'Tap an agent to see their forms.';

  @override
  String get formRejected => 'Form rejected, the agent has been notified';

  @override
  String get closeAll => 'Collapse all';

  @override
  String get openAll => 'Expand all';

  @override
  String get pendingToSend => 'Waiting to send';

  @override
  String enteredAt(String time) {
    return 'Entered at $time';
  }

  @override
  String get pending => 'Pending';

  @override
  String get noFormForFilters => 'No form for these filters.';

  @override
  String get noFormYet => 'No form yet.';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get allAgents => 'All agents';

  @override
  String get period => 'Period';

  @override
  String get allStatuses => 'All statuses';

  @override
  String get statusValid => 'Valid';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusLabel => 'Status';

  @override
  String get formSingular => 'Form';

  @override
  String get rejectThisForm => 'Reject this form';

  @override
  String get rejectForm => 'Reject the form';

  @override
  String get rejectFormMsg =>
      'It will no longer count toward progress. The agent will see the reason.';

  @override
  String get reason => 'Reason';

  @override
  String get reasonHint => 'e.g. duplicate visit';

  @override
  String get reject => 'Reject';

  @override
  String get cancel => 'Cancel';

  @override
  String get fixAndResend => 'Fix and resend';

  @override
  String get deleteThisForm => 'Delete this form';

  @override
  String get missionClosed =>
      'This mission is closed: it no longer accepts forms.';

  @override
  String get missionExpired =>
      'This mission\'s deadline has passed: it no longer accepts forms.';

  @override
  String missionOtherZone(String zones) {
    return 'This mission takes place in: $zones. Today you are working in another zone.';
  }

  @override
  String get startDayToSend => 'Start your day to send a form.';

  @override
  String startDayToSendIn(String zones) {
    return 'Start your day in $zones to send a form.';
  }

  @override
  String get visitOutlet => 'Visit an outlet';

  @override
  String get resumeDraft => 'Resume my draft';

  @override
  String draftStarted(String ago, int filled) {
    String _temp0 = intl.Intl.pluralLogic(
      filled,
      locale: localeName,
      other: '$filled fields filled',
      one: '$filled field filled',
    );
    return 'Draft started $ago · $_temp0';
  }

  @override
  String get outletStatusNew => 'New';

  @override
  String get outletStatusProspect => 'Prospect';

  @override
  String get outletStatusActive => 'Active client';

  @override
  String get outletStatusInactive => 'Inactive';

  @override
  String get outletStatusClosed => 'Closed';

  @override
  String get neverVisited => 'Never visited';

  @override
  String get visitedToday => 'Visited today';

  @override
  String get openLarge => 'open large';

  @override
  String get photoNotLoaded => 'Photo not loaded, tap to retry';

  @override
  String get tapToRetry => 'Tap to retry';

  @override
  String get overdue => 'Overdue';

  @override
  String get nothingYet => 'Nothing yet.';

  @override
  String get seeAll => 'See all';

  @override
  String get noVisitFormYet =>
      'No visit form has been set up yet. Ask your administrator to choose them (website: Points of sale → ⋯ → Visit forms).';

  @override
  String get whichFormToFill => 'Which form to fill in?';

  @override
  String visitedDaysAgo(int days) {
    return 'Visited ${days}d ago';
  }

  @override
  String get addWord => 'Add';

  @override
  String get clearWord => 'Clear';

  @override
  String get allWord => 'All';

  @override
  String get outletSearchHint => 'Name, manager, phone, landmark';

  @override
  String get teamStats => 'Team statistics';

  @override
  String get teamStatsSub => 'Team forms, sales, stockouts and prices';

  @override
  String get competitorProductsReported => 'Reported competitor products';

  @override
  String get competitorAbsentHint =>
      'A competitor missing from the catalogue? Report it';

  @override
  String get noOutletMatch => 'No point of sale matches';

  @override
  String get noOutlet => 'No point of sale';

  @override
  String get changeSearchOrFilter => 'Change the search or filter.';

  @override
  String get addOutletHint =>
      'Tap “Add” in front of a shop to register it with its location.';

  @override
  String outletNotSaved(String name) {
    return '“$name” could not be saved';
  }

  @override
  String get anotherOutletSend => 'It’s another shop: send';

  @override
  String outletCountSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points of sale',
      one: '$count point of sale',
    );
    return '$_temp0';
  }

  @override
  String outletsOverdueSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points of sale overdue for a visit',
      one: '$count point of sale overdue for a visit',
    );
    return '$_temp0';
  }

  @override
  String pendingOutletsWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count records waiting to be sent: they will go out when the network returns.',
      one:
          '$count record waiting to be sent: it will go out when the network returns.',
    );
    return '$_temp0';
  }

  @override
  String get myRouteTitle => 'My route';

  @override
  String get noOverdueOutlet =>
      'None of your points of sale are overdue for a visit. Well done!';

  @override
  String get allMissionOutletsVisited =>
      'All the points of sale for this mission have been visited.';

  @override
  String stopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '$count stop',
    );
    return '$_temp0';
  }

  @override
  String routeWalkVisit(String travel, String visit) {
    return 'About $travel of walking and $visit of visits';
  }

  @override
  String routeClosest(int shown, int total) {
    return 'The $shown closest of $total to visit.';
  }

  @override
  String get openInGoogleMaps => 'Open the route in Google Maps';

  @override
  String get googleMapsFirst10 => 'Google Maps shows the first 10 stops.';

  @override
  String atDistance(String d) {
    return 'at $d';
  }

  @override
  String get visitVerb => 'Visit';

  @override
  String get distancesAsCrow =>
      'Straight-line distances: the actual route is a little longer.';

  @override
  String stopSemantics(int order, String name) {
    return 'Stop $order: $name';
  }

  @override
  String storefrontOf(String name) {
    return 'Storefront of $name';
  }

  @override
  String get outOfZoneWord => 'Out of zone';

  @override
  String sinceDate(String date) {
    return 'since $date';
  }

  @override
  String get sellWord => 'Sell';

  @override
  String get orderWord => 'Order';

  @override
  String get callWord => 'Call';

  @override
  String get competitorWord => 'Competitor';

  @override
  String get directionsWord => 'Directions';

  @override
  String get locateWord => 'Locate';

  @override
  String get locateHint =>
      'To locate: in front of the shop, tap \"Locate\" to save its position.';

  @override
  String get informationWord => 'Information';

  @override
  String get managerPhoneLandmark => 'Manager, phone, landmark…';

  @override
  String get managerWord => 'Manager';

  @override
  String get phoneWord => 'Phone';

  @override
  String get landmarkWord => 'Landmark';

  @override
  String get followedBy => 'Followed by';

  @override
  String get noManagerZone => 'No manager (zone agents)';

  @override
  String get addedBy => 'Added by';

  @override
  String get statusHistory => 'Status history';

  @override
  String seeAllHistory(int count) {
    return 'See all history ($count)';
  }

  @override
  String get commentAdded => 'Comment added.';

  @override
  String statusSet(String label) {
    return 'Status: $label.';
  }

  @override
  String get locateFailed => 'Location not found: turn on location.';

  @override
  String get positionSaved => 'Location saved.';

  @override
  String get savedOnPhoneQueued =>
      'Saved on the phone: sent when the network returns.';

  @override
  String get changeStatusTitle => 'Change the status';

  @override
  String get currentTag => '(current)';

  @override
  String get commentOptional => 'Comment (optional)';

  @override
  String get commentHintStatus => 'E.g. first order placed';

  @override
  String get saveWord => 'Save';

  @override
  String get visitThisOutlet => 'Visit this point of sale';

  @override
  String get defaultFrequency => 'Organisation default frequency';

  @override
  String everyNDays(int days) {
    return 'Every $days days';
  }

  @override
  String get visitFrequencySaved => 'Visit frequency saved.';

  @override
  String overdueBy(int late, int freq) {
    String _temp0 = intl.Intl.pluralLogic(
      late,
      locale: localeName,
      other: '$late days overdue (every ${freq}d)',
      one: '$late day overdue (every ${freq}d)',
    );
    return '$_temp0';
  }

  @override
  String nextVisitBefore(String date, int freq) {
    return 'Next visit before $date (every ${freq}d)';
  }

  @override
  String get visitFrequency => 'Visit frequency';

  @override
  String get addedWord => 'Added';

  @override
  String get noteWord => 'Note';

  @override
  String get completeMarkedFields => 'Complete the marked fields.';

  @override
  String get positionNotFoundRefresh =>
      'Location not found: turn on location then tap \"Refresh\".';

  @override
  String get savedOnPhoneWillSend =>
      'Saved on the phone: it will be sent when the network returns.';

  @override
  String get outletSaved => 'Point of sale saved.';

  @override
  String get outletAdded => 'Point of sale added.';

  @override
  String get isItOneOfThese => 'Is it one of these?';

  @override
  String get similarOutletNearby =>
      'A similar point of sale already exists nearby.';

  @override
  String get thatsIt => 'That’s the one';

  @override
  String get noAnotherShop => 'No, it’s another shop';

  @override
  String get outletNameLabel => 'Point of sale name *';

  @override
  String get outletNameHint => 'E.g. Awa Shop';

  @override
  String get nameRequired => 'Name required';

  @override
  String get shopType => 'Shop type';

  @override
  String get whichShopType => 'Which shop type?';

  @override
  String get shopTypeHint => 'E.g. Hardware store';

  @override
  String get summaryPhone => 'phone';

  @override
  String get summaryLandmark => 'landmark';

  @override
  String get summarySheet => 'sheet';

  @override
  String get summaryStatus => 'status';

  @override
  String get managerNameLabel => 'Manager name';

  @override
  String get managerPhoneLabel => 'Manager phone';

  @override
  String get landmarkHint => 'E.g. opposite the market pharmacy';

  @override
  String get saveInFrontHint =>
      'Save in front of the shop: its position is the phone’s.';

  @override
  String get moreDetailsOptional => 'More details (optional)';

  @override
  String get storefront => 'Storefront';

  @override
  String get photoWord => 'Photo';

  @override
  String get retakeStorefront => 'Retake the storefront photo';

  @override
  String get takeStorefront => 'Take the storefront photo';

  @override
  String get positionNotFoundBare => 'Location not found';

  @override
  String positionSavedAccuracy(int accuracy) {
    return 'Location saved (within $accuracy m)';
  }

  @override
  String positionApproxAccuracy(int accuracy) {
    return 'Approximate location (within $accuracy m): move to an open area';
  }

  @override
  String get refreshWord => 'Refresh';

  @override
  String get otherEllipsis => 'Other…';

  @override
  String productsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products',
      one: '$count product',
    );
    return '$_temp0';
  }

  @override
  String outOfStockCount(int count) {
    return '$count out of stock';
  }

  @override
  String get noStockout => 'no stockout';

  @override
  String readOnDate(String date) {
    return 'read on $date';
  }

  @override
  String get productsRead => 'Products read';

  @override
  String get readingsOffline => 'Readings unavailable offline.';

  @override
  String get noReadingYet =>
      'No reading yet: make a visit with a reading form to note product presence, stock and price.';

  @override
  String seeAllProducts(int count) {
    return 'See the $count products';
  }

  @override
  String allCount(int count) {
    return 'All ($count)';
  }

  @override
  String outOfStockParen(int count) {
    return 'Out of stock ($count)';
  }

  @override
  String ourProductsCount(int count) {
    return 'Our products ($count)';
  }

  @override
  String competitorsCount(int count) {
    return 'Competitors ($count)';
  }

  @override
  String get noProductHere => 'No product here.';

  @override
  String get lastVisits => 'Last visits';

  @override
  String get visitsPlus30 => '30+ visits';

  @override
  String lastVisitOn(String date) {
    return 'last on $date';
  }

  @override
  String get visitPhoto => 'Visit photo';

  @override
  String get rejectedLower => 'rejected';

  @override
  String get seeAllVisits => 'See all visits';

  @override
  String get firstVisitNow => 'Make the first visit now?';

  @override
  String get firstVisitMessage =>
      'You’re in front of the shop: note the products, stock and prices right now.';

  @override
  String freeVisitForm(String name) {
    return 'Free visit · $name';
  }

  @override
  String get visitsHistory => 'Visits history';

  @override
  String get myVisits => 'My visits';

  @override
  String get wholeTeam => 'The whole team';

  @override
  String get youHaventVisited => 'You haven’t visited this point of sale yet.';

  @override
  String get noVisitYetShort => 'No visit yet.';

  @override
  String get seeMore => 'See more';

  @override
  String readingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products read',
      one: '$count product read',
    );
    return '$_temp0';
  }

  @override
  String visitRejected(String reason) {
    return 'Visit rejected: $reason';
  }

  @override
  String get teamForms => 'Team forms';

  @override
  String get statsFromForms =>
      'Based on completed forms (visits and missions), field by field.';

  @override
  String get noFormInPeriod =>
      'No form sent in the period. Figures appear as soon as the first visits or missions come in.';

  @override
  String get acceptedFormsOnly =>
      'Accepted forms only: a rejected form doesn’t count.';

  @override
  String formsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forms',
      one: '$count form',
    );
    return '$_temp0';
  }

  @override
  String seeQuestions(int count) {
    return 'See the $count questions';
  }

  @override
  String get seeLess => 'See less';

  @override
  String repliesOutOf(int answered, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      answered,
      locale: localeName,
      other: '$answered replies of $total',
      one: '$answered reply of $total',
    );
    return '$_temp0';
  }

  @override
  String average(String n) {
    return 'average $n';
  }

  @override
  String fromTo(String min, String max) {
    return 'from $min to $max';
  }

  @override
  String yesRate(String rate) {
    return '$rate% Yes';
  }

  @override
  String yesNoCounts(String yes, String no) {
    return 'Yes $yes · No $no';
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
      other: 'taken on $total forms',
      one: 'taken on $total form',
    );
    return '$_temp0';
  }

  @override
  String get freeAnswers => 'Free answers: read them in the visits history.';

  @override
  String stockoutRatio(int out, int checked) {
    return 'stockout $out/$checked';
  }

  @override
  String avgStock(String q) {
    return 'average stock $q';
  }

  @override
  String avgPrice(String p) {
    return 'average price $p';
  }

  @override
  String soldQty(String q) {
    return 'sold $q';
  }

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String get salesWord => 'Sales';

  @override
  String get visitsWord => 'Visits';

  @override
  String get productsWord => 'Products';

  @override
  String get fromDeliveredPaid => 'Based on delivered or paid orders.';

  @override
  String get ourProductsSold => 'Our products sold';

  @override
  String get fromVisitReadings =>
      'Based on visit readings: what the agent sees in shops, for our products and competitors’.';

  @override
  String get noProductReadingPeriod =>
      'No product reading in the period. To track stockouts and prices, make a visit with a form containing a “Per-product reading”.';

  @override
  String get resoldByShops => 'Resold by shops';

  @override
  String get ourProductsShort => 'Our products';

  @override
  String get competitorsShort => 'Competitors';

  @override
  String get fromResaleVisit =>
      'Based on resale observed on visits (readings’ “Sold” measure).';

  @override
  String get noOrderDeliveredPeriod =>
      'No order delivered or paid in the period: an order counts as a sale once delivered.';

  @override
  String get competitorSalesHint =>
      'Competitor sales are tracked with product readings on visits.';

  @override
  String get noOwnResale => 'No resale of our products recorded in the period.';

  @override
  String get noCompetitorResale =>
      'No competitor resale recorded in the period (readings’ “Sold” measure).';

  @override
  String get mostOrdered => 'Most ordered';

  @override
  String get mostSold => 'Most sold';

  @override
  String get leastOrdered => 'Least ordered';

  @override
  String get leastSold => 'Least sold';

  @override
  String get soldWord => 'Sold';

  @override
  String deliveredOrPaid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count delivered or paid',
      one: '$count delivered or paid',
    );
    return '$_temp0';
  }

  @override
  String get collectedWord => 'Collected';

  @override
  String toCollectAmount(String amount) {
    return 'To collect: $amount';
  }

  @override
  String get toDeliverWord => 'To deliver';

  @override
  String get cancelledWord => 'Cancelled';

  @override
  String get stockoutRateLabel => 'Stockout rate';

  @override
  String percentValue(String rate) {
    return '$rate%';
  }

  @override
  String outOfReadings(String a, String b) {
    return '$a of $b readings';
  }

  @override
  String visitsWithReading(String n) {
    return '$n visits with a reading';
  }

  @override
  String get resoldOurs => 'Resold (our products)';

  @override
  String competitionValue(String v) {
    return 'Competition: $v';
  }

  @override
  String get lossesWord => 'Losses';

  @override
  String get unitsOurs => 'units (our products)';

  @override
  String get currentStockouts => 'Current stockouts';

  @override
  String get noCurrentStockout => 'No current stockout in the period.';

  @override
  String seeStockouts(int count) {
    return 'See the $count stockouts';
  }

  @override
  String get mostOftenOut => 'Products most often out of stock';

  @override
  String rateRatio(String rate, String out, String checked) {
    return '$rate% ($out/$checked)';
  }

  @override
  String get priceVsCompetition => 'Price vs. competition';

  @override
  String usPrice(String v) {
    return 'Us: $v FCFA';
  }

  @override
  String competitionPrice(String v) {
    return 'Competition: $v FCFA';
  }

  @override
  String get samePrice => 'Same average price';

  @override
  String wePricier(String pct) {
    return 'We are $pct% more expensive';
  }

  @override
  String weCheaper(String pct) {
    return 'We are $pct% cheaper';
  }

  @override
  String get ourProduct => 'Our product';

  @override
  String get noSaleDeliveredPaid => 'No sale delivered or paid';

  @override
  String soldOfWhichCollected(String sold, String paid) {
    return '$sold sold, of which $paid collected';
  }

  @override
  String get noFormSent => 'No form sent';

  @override
  String get noStockoutSpotted => 'No stockout spotted';

  @override
  String stockoutsSpotted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stockouts spotted on shelves',
      one: '$count stockout spotted on shelves',
    );
    return '$_temp0';
  }

  @override
  String inBriefDays(int days) {
    return 'In brief, over $days days';
  }

  @override
  String get reportProduct => 'Report a product';

  @override
  String get reportIntro =>
      'A competitor product you see in a shop isn’t in the catalogue? Report it: the administrator adds it, then you can record it during your visits.';

  @override
  String get nothingReportedYet => 'You haven’t reported anything yet.';

  @override
  String get addedToCatalogue => 'Added to the catalogue';

  @override
  String notRetained(String reason) {
    return 'Not retained: $reason';
  }

  @override
  String get awaitingAdmin => 'Awaiting the administrator';

  @override
  String get notRetainedShort => 'Not retained';

  @override
  String get awaitingShort => 'Pending';

  @override
  String reportPrefix(String name) {
    return 'Report · $name';
  }

  @override
  String get reportSavedQueued =>
      'Report saved on the phone: sent when the network returns.';

  @override
  String get thanksAdminReview =>
      'Thank you! The administrator will review it.';

  @override
  String alreadyInCatalogue(String label) {
    return '$label is already in the catalogue: no need to report it. Record it during your visits (presence, stock, price).';
  }

  @override
  String get gotItWord => 'Got it';

  @override
  String get describeCompetitor =>
      'A competitor product missing from the catalogue: describe it, the administrator will add it.';

  @override
  String seenAtShop(String name) {
    return 'Seen at $name. Describe it, the administrator will add it to the catalogue.';
  }

  @override
  String get productNameLabel => 'Product name *';

  @override
  String get productNameHint => 'E.g. Youzou Cola';

  @override
  String newFormatOf(String name) {
    return 'New format of $name';
  }

  @override
  String get notNewFormat => 'It’s not a new format';

  @override
  String get formatLabel => 'Format';

  @override
  String get brandLabel => 'Brand';

  @override
  String get categoryLabel => 'Category';

  @override
  String get categoryHint => 'E.g. Drinks';

  @override
  String get productPhoto => 'Product photo';

  @override
  String get noteOptional => 'Note (optional)';

  @override
  String get noteHint => 'E.g. sold at 250 FCFA, in high demand';

  @override
  String get sendReport => 'Send the report';

  @override
  String get alreadyInCatalogueQ =>
      'Already in the catalogue: is it one of these?';

  @override
  String get otherFormat => 'Other format';

  @override
  String get noneMatchesNew => 'None matches? Continue: it’s a new product.';

  @override
  String get signInTitle => 'Sign in';

  @override
  String get signInSubtitle =>
      'With the phone number and password provided by your organization.';

  @override
  String get phoneNumberLabel => 'Phone number';

  @override
  String get enterYourPhone => 'Enter your phone number';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get forgotPasswordNote =>
      'Forgot your password or no account yet? Your organization creates and resets access.';

  @override
  String get appInstalledHome => 'PerformX is installed on your home screen.';

  @override
  String get installPerformx => 'Install PerformX';

  @override
  String get installAppIntro =>
      'PerformX will open from your home screen, full screen, like an app.';

  @override
  String get installIosStep1 =>
      'In Safari, tap Share (the square with an arrow).';

  @override
  String get installIosStep2 => 'Choose “Add to Home Screen”, then “Add”.';

  @override
  String get installAndroidStep1 => 'Open the browser menu (⋮ or ⋯).';

  @override
  String get installAndroidStep2 =>
      'Choose “Install app” or “Add to Home screen”.';

  @override
  String get installCardSub => 'On your home screen, like an app';

  @override
  String get installLinkLabel => 'Install the app on this device';

  @override
  String get onboardSkip => 'Skip';

  @override
  String get onboardNext => 'Next';

  @override
  String get onboardStart => 'Get started';

  @override
  String onboardPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get onboardLocationTitle => 'Your day, in one tap';

  @override
  String get onboardLocationBody =>
      'Start your day in your zone: your location is shared with your team while you work, never outside it.';

  @override
  String get onboardMissionsTitle => 'Your missions in the field';

  @override
  String get onboardMissionsBody =>
      'Check your targets, fill in your forms even without a network, and follow your progress live.';

  @override
  String get onboardTeamTitle => 'The whole team, in real time';

  @override
  String get onboardTeamBody =>
      'Your team lead supports you: zones, alerts and messages reach your phone right away.';

  @override
  String get orderStatusTaken => 'Taken';

  @override
  String get orderStatusDelivered => 'Delivered';

  @override
  String get orderStatusPaid => 'Paid';

  @override
  String get orderStatusCancelled => 'Cancelled';

  @override
  String get orderNoun => 'Order';

  @override
  String get ordersWord => 'Orders';

  @override
  String get totalWord => 'Total';

  @override
  String get alreadyPaid => 'Already paid';

  @override
  String get remainingToPay => 'Still to pay';

  @override
  String get markDelivered => 'Mark delivered';

  @override
  String get deliveredAndPaid => 'Delivered and paid';

  @override
  String get markPaid => 'Mark paid';

  @override
  String get cancelOrder => 'Cancel the order';

  @override
  String get shareReceiptLabel => 'Share the receipt';

  @override
  String get reorderLabel => 'Order again';

  @override
  String get historyWord => 'History';

  @override
  String get reasonHintOrder => 'E.g. the customer changed their mind';

  @override
  String get theTruck => 'the truck';

  @override
  String get atLeastOneQty => 'Enter the quantity for at least one product.';

  @override
  String get validateOrderQ => 'Confirm the order?';

  @override
  String get validateWord => 'Confirm';

  @override
  String get validateOrder => 'Confirm the order';

  @override
  String get orderSavedQueued =>
      'Order saved on the phone: it will be sent when the network is back.';

  @override
  String get noPriceListDefined =>
      'No customer type is defined: ask your administrator to set the prices.';

  @override
  String get orderNoteHint => 'E.g. deliver before noon';

  @override
  String get thisOutlet => 'this outlet';

  @override
  String get noOrderYet => 'No order yet.';

  @override
  String get noOrderYetHint =>
      'No order yet: tap “Order” at the top of the sheet.';

  @override
  String orderNowStatus(String status) {
    return 'Order $status.';
  }

  @override
  String cancelledReason(String reason) {
    return 'Cancelled: $reason';
  }

  @override
  String directSaleFrom(String van) {
    return 'Direct sale from $van: delivered on the spot.';
  }

  @override
  String saleRef(String reference) {
    return 'Sale $reference';
  }

  @override
  String quotedComment(String comment) {
    return '“$comment”';
  }

  @override
  String ordersWithName(String name) {
    return 'Orders · $name';
  }

  @override
  String orderSavedRef(String reference) {
    return 'Order $reference saved.';
  }

  @override
  String noPriceForType(String type) {
    return 'No product has a price for the “$type” type. Ask your administrator to set them.';
  }

  @override
  String reorderIntro(String reference) {
    return 'Reusing $reference: check the quantities. Prices are today’s.';
  }

  @override
  String priceListPrompt(String type) {
    return 'Pricing $type · enter the quantities to order.';
  }

  @override
  String validateMoney(String amount) {
    return 'Confirm · $amount';
  }

  @override
  String toDeliverN(int open) {
    return '$open to deliver';
  }

  @override
  String lastOnDate(String date) {
    return 'last on $date';
  }

  @override
  String seeAllOrders(int count) {
    return 'See all $count orders';
  }

  @override
  String orderConfirmMsg(int count, String money, String outlet) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products for $money at $outlet.',
      one: '$count product for $money at $outlet.',
    );
    return '$_temp0';
  }

  @override
  String orderGoneRemoved(int count, String list) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'No longer offered at this outlet, removed: $list.',
      one: 'No longer offered at this outlet, removed: $list.',
    );
    return '$_temp0';
  }

  @override
  String ordersCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count orders',
      one: '$count order',
    );
    return '$_temp0';
  }

  @override
  String priceLabel(String name) {
    return 'Pricing $name';
  }

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentMobileMoney => 'Mobile money';

  @override
  String get paymentBank => 'Bank transfer';

  @override
  String get vanTabLoads => 'Restocks';

  @override
  String get vanTabTransfers => 'Transfers';

  @override
  String get vanTabLosses => 'Breakage or loss';

  @override
  String get vanTabUnloads => 'Returns to depot';

  @override
  String get scanColleagueCode => 'Scan the colleague’s code';

  @override
  String get aimAtCode => 'Point at the code shown on the colleague’s phone.';

  @override
  String get saleNoun => 'Sale';

  @override
  String get paymentNoun => 'Payment';

  @override
  String get returnToDepot => 'Return to depot';

  @override
  String get loadReceipt => 'Load received';

  @override
  String receiptShareText(String reference, String outlet) {
    return 'Receipt $reference · $outlet';
  }

  @override
  String notEnoughInVan(String product, String qty) {
    return 'Not enough “$product” in the truck: $qty.';
  }

  @override
  String get paidOverTotal => 'The amount paid exceeds the total.';

  @override
  String get noCreditFullPay =>
      'This customer is not entitled to credit: the sale must be paid in full.';

  @override
  String creditAtMost(String amount) {
    return 'Credit available for this customer: $amount at most.';
  }

  @override
  String get giveOutOfZoneReason =>
      'Give the reason for this out-of-zone sale.';

  @override
  String get validateSaleQ => 'Confirm the sale?';

  @override
  String saleAtOutlet(String money, String outlet) {
    return '$money at $outlet.';
  }

  @override
  String paidWithMethod(String money, String method) {
    return 'Paid: $money ($method).';
  }

  @override
  String onCreditSentence(String amount) {
    return 'On credit: $amount.';
  }

  @override
  String get validateSale => 'Confirm the sale';

  @override
  String get saleSavedQueued =>
      'Sale saved on the phone: it will be sent when the network is back.';

  @override
  String saleSavedRef(String reference) {
    return 'Sale $reference saved.';
  }

  @override
  String get noVanAssigned =>
      'No truck is assigned to you: you cannot sell directly. Ask your manager.';

  @override
  String noPriceForTypeShort(String type) {
    return 'No product has a price for the “$type” type.';
  }

  @override
  String get outOfSectorNoZone =>
      'Customer outside your area: sale only on the spot, with a reason. Your managers are notified.';

  @override
  String outOfSectorZone(String zone) {
    return 'Customer outside your area (zone $zone): sale only on the spot, with a reason. Your managers are notified.';
  }

  @override
  String get outOfZoneReasonLabel => 'Reason for the out-of-zone sale *';

  @override
  String get outOfZoneReasonHint => 'E.g. urgent stockout, their rep is away';

  @override
  String salePricePrompt(String type, String van) {
    return 'Pricing $type · $van. Enter the quantities sold.';
  }

  @override
  String get vanNoProductForClient =>
      'Your truck has no product offered to this customer.';

  @override
  String pricePerUnitVan(String price, String unit, String qty) {
    return '$price / $unit · truck: $qty';
  }

  @override
  String paymentTotal(String amount) {
    return 'Payment · total $amount';
  }

  @override
  String get paidNow => 'Paid now';

  @override
  String onCreditAmount(String amount) {
    return 'On credit: $amount';
  }

  @override
  String get paidInFull => 'Paid in full';

  @override
  String get noCreditForClient => 'This customer is not entitled to credit.';

  @override
  String creditAvailable(String amount) {
    return 'Credit available: $amount';
  }

  @override
  String alreadyOwes(String amount) {
    return ' · already owes $amount';
  }

  @override
  String get sellToClient => 'Sell to a customer';

  @override
  String get clientName => 'Customer name';

  @override
  String get theClosest => 'Closest';

  @override
  String get resultsWord => 'Results';

  @override
  String get noClientNearby =>
      'None of your customers is nearby. Search by name.';

  @override
  String get noClientMatch => 'None of your customers matches.';

  @override
  String get outOfSectorSale => 'Customer from another area? Out-of-zone sale';

  @override
  String get creditAndPayments => 'Credit and payments';

  @override
  String get owesWord => 'Owes';

  @override
  String get creditPossible => 'Credit available';

  @override
  String get noCredit => 'No credit';

  @override
  String creditLimitLabel(String amount) {
    return 'Limit: $amount';
  }

  @override
  String get collectPayment => 'Collect a payment';

  @override
  String get enterAmountReceived => 'Enter the amount received.';

  @override
  String clientOwesOnly(String amount) {
    return 'The customer only owes $amount: check the amount.';
  }

  @override
  String get paymentSavedQueued =>
      'Payment saved on the phone: sent when the network is back.';

  @override
  String paymentSavedAmount(String amount) {
    return 'Payment of $amount saved.';
  }

  @override
  String paymentOf(String name) {
    return 'Payment from $name';
  }

  @override
  String owesSettleOldest(String amount) {
    return 'Owes $amount: the payment settles their sales, oldest first.';
  }

  @override
  String get amountReceived => 'Amount received';

  @override
  String get savePayment => 'Save the payment';

  @override
  String get myVanTitle => 'My truck';

  @override
  String get noVanHome =>
      'No truck is assigned to you. Ask your manager to assign you one.';

  @override
  String get theDepot => 'the depot';

  @override
  String get outOfZoneSale => 'Out-of-zone sale';

  @override
  String get vanHistorySub => 'Sales, restocks, transfers, breakage, returns';

  @override
  String get otherActions => 'Other actions';

  @override
  String get requestTransfer => 'Request a transfer';

  @override
  String get loadToConfirm => 'Load to confirm';

  @override
  String get checkAndConfirm => 'Check and confirm';

  @override
  String get onCredit => 'On credit';

  @override
  String get handInCashHint =>
      'Hand the cash to your manager at the end of the day.';

  @override
  String get inTheTruck => 'In the truck';

  @override
  String get truckEmpty =>
      'The truck is empty. Your manager is preparing your load from the depot.';

  @override
  String get allSold =>
      'Everything is sold: well done! Your manager can restock the truck.';

  @override
  String get noProductMatch => 'No product matches.';

  @override
  String get soldOverStock =>
      'In red: sold more than the known stock. Your manager will check.';

  @override
  String get soonEmpty => 'Almost empty';

  @override
  String get soldOutWord => 'Sold out';

  @override
  String get allSoldToday => 'All sold today';

  @override
  String get dayRemaining => 'Remaining for the day';

  @override
  String get confirmReceiptQ => 'Confirm receipt?';

  @override
  String get confirmWord => 'Confirm';

  @override
  String get receiptSavedQueued =>
      'Receipt saved: it will be sent when the network is back.';

  @override
  String get loadReceived => 'Load received: your stock is up to date.';

  @override
  String get loadAlreadyDone => 'This load is already processed.';

  @override
  String get loadNoteHint => 'E.g. 2 broken bottles';

  @override
  String get confirmReceipt => 'Confirm receipt';

  @override
  String get giveLossReason =>
      'Give the reason: breakage, theft, expired product…';

  @override
  String get declareOverStock =>
      'You are declaring more than the truck stock: check.';

  @override
  String get declareBreakageQ => 'Declare the breakage?';

  @override
  String get declareReturnQ => 'Declare the return?';

  @override
  String get managerConfirmsDepot =>
      'Your manager will confirm on arrival at the depot.';

  @override
  String get breakageDeclared => 'Breakage declared: your stock is up to date.';

  @override
  String get returnDeclared =>
      'Return declared: awaiting confirmation at the depot.';

  @override
  String get lossIntro =>
      'Broken, lost, stolen or expired products: they leave your stock.';

  @override
  String get unloadIntro =>
      'What you return to the depot. All remaining stock is offered: remove what you keep.';

  @override
  String get depotWord => 'Depot';

  @override
  String get lossNoteHint => 'E.g. crate fell off the truck';

  @override
  String get unloadNoteHint => 'E.g. unsold items of the day';

  @override
  String get declareBreakage => 'Declare the breakage';

  @override
  String get declareReturn => 'Declare the return';

  @override
  String get declareWord => 'Declare';

  @override
  String returnPending(String depot, String time) {
    return 'Return to $depot declared at $time: awaiting confirmation by your manager.';
  }

  @override
  String toHandIn(String amount) {
    return 'To hand in: $amount';
  }

  @override
  String remainingOf(String remaining, String total) {
    return '$remaining of $total left';
  }

  @override
  String fromAtTime(String from, String time) {
    return 'From $from · $time';
  }

  @override
  String productQty(String product, String qty) {
    return '$product: $qty';
  }

  @override
  String countArrived(String from) {
    return 'From $from. Count what arrived; correct a quantity if something is missing.';
  }

  @override
  String sentQty(String qty) {
    return 'Sent: $qty';
  }

  @override
  String inTruckQty(String qty) {
    return 'In the truck: $qty';
  }

  @override
  String soldOutToday(int count) {
    return 'Sold out today ($count)';
  }

  @override
  String queuedOps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count operations waiting to be sent: the stock shown already accounts for them.',
      one:
          '$count operation waiting to be sent: the stock shown already accounts for it.',
    );
    return '$_temp0';
  }

  @override
  String todaySales(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Today · $count sales',
      one: 'Today · $count sale',
    );
    return '$_temp0';
  }

  @override
  String allArrived(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Everything arrived: $count products enter your truck.',
      one: 'Everything arrived: $count product enters your truck.',
    );
    return '$_temp0';
  }

  @override
  String gapsReported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discrepancies reported to your manager.',
      one: '$count discrepancy reported to your manager.',
    );
    return '$_temp0';
  }

  @override
  String productsLeaveVan(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count products leave your truck.',
      one: '$count product leaves your truck.',
    );
    return '$_temp0';
  }

  @override
  String get transferStatusOpen => 'Open';

  @override
  String get transferStatusCovered => 'Covered';

  @override
  String get transferStatusDone => 'Done';

  @override
  String get transferStatusClosed => 'Closed';

  @override
  String get transferStatusExpired => 'Expired';

  @override
  String get transfersInProgress => 'Transfers in progress';

  @override
  String get showMyCode => 'Show my code';

  @override
  String get closeRequestQ => 'Close the request?';

  @override
  String get closeRequestMsg =>
      'Your colleagues will no longer come. What has already been handed over stays in your truck.';

  @override
  String get iHaveWhatINeed => 'I have what I need';

  @override
  String get requestClosed => 'Request closed.';

  @override
  String get handoverScanCode => 'Hand over (scan their code)';

  @override
  String get abandonPartQ => 'Give up your share?';

  @override
  String get abandonPartMsg => 'It will be offered to other colleagues again.';

  @override
  String get abandonWord => 'Give up';

  @override
  String get partAbandoned => 'Share given up.';

  @override
  String get cantGoAnymore => 'I can no longer go';

  @override
  String get otherTeamApprove => 'Other team: your manager will approve.';

  @override
  String get takePart => 'Take a share';

  @override
  String get myTransferCode => 'My transfer code';

  @override
  String get transferCodeHint =>
      'Have it scanned by the colleague handing you the products: your stock updates.';

  @override
  String get transferCodeQrLabel => 'QR code of your transfer request';

  @override
  String get requestSentNearby =>
      'Request sent to your nearby colleagues. Show your code to those who come.';

  @override
  String get requestIntro =>
      'What you need: your nearby colleagues who have it are notified, and each can bring you a part.';

  @override
  String get transferNoteHint => 'E.g. stockout at the Supérette';

  @override
  String get sendRequest => 'Send the request';

  @override
  String get sayWhatYouBring => 'Say what you can bring.';

  @override
  String get proposalSentApproval =>
      'Proposal sent: your manager must approve it before handover.';

  @override
  String get takeIntro =>
      'What you can bring. The rest stays offered to other colleagues.';

  @override
  String get takeThisPart => 'Take this share';

  @override
  String get sayWhatYouHandover => 'Say what you are handing over.';

  @override
  String get notTransferCode =>
      'This code is not a PerformX transfer code. Scan the code shown by your colleague.';

  @override
  String get scanAndHandover => 'Scan the code and hand over';

  @override
  String get positionNotFoundSearch =>
      'Location not found: turn on location, or search for the customer by name.';

  @override
  String get outOfZoneSearchIntro =>
      'A customer outside your area urgently needs a product? Find them, go there and sell on the spot, giving the reason. Your managers are notified.';

  @override
  String get clientsAroundMe => 'Customers around me';

  @override
  String get noClientFound => 'No customer found.';

  @override
  String get inYourArea => 'in your area';

  @override
  String get awaitingBossApproval => ' · awaiting your manager’s approval';

  @override
  String myRequestStatus(String status) {
    return 'My request · $status';
  }

  @override
  String lineReceivedOf(String name, String given, String requested) {
    return '$name: $given received out of $requested';
  }

  @override
  String stillSought(String remaining) {
    return ' · $remaining still sought';
  }

  @override
  String otherTeamProposes(String name, String summary) {
    return '$name (other team) offers $summary: awaiting their manager.';
  }

  @override
  String arrivesWith(String name, String summary) {
    return '$name is arriving with $summary.';
  }

  @override
  String helpColleague(String name) {
    return 'Help $name';
  }

  @override
  String reservedUntilSuffix(String time) {
    return ' · reserved until $time';
  }

  @override
  String atDistanceParen(String distance) {
    return ' ($distance away)';
  }

  @override
  String needsColon(String who) {
    return '$who needs:';
  }

  @override
  String qtyTimesHave(String qty, String name, String have) {
    return '$qty × $name · you have $have';
  }

  @override
  String partReserved(String name) {
    return 'Share reserved for 1 h. Go hand over the products and scan $name’s code.';
  }

  @override
  String inYourTruck(String qty) {
    return 'In your truck: $qty';
  }

  @override
  String missingHave(String remaining, String have) {
    return '$remaining missing · you have $have';
  }

  @override
  String handedOverTo(String name) {
    return 'Handed over to $name: your stock and theirs are up to date.';
  }

  @override
  String handoverTo(String name) {
    return 'Hand over to $name';
  }

  @override
  String handoverIntro(String name) {
    return 'Check what you hand over (at most your share), then scan the code shown on $name’s phone.';
  }

  @override
  String yourPart(String qty) {
    return 'Your share: $qty';
  }

  @override
  String zonePrefix(String zone) {
    return 'Zone $zone';
  }

  @override
  String get noteFieldLabel => 'Note (optional)';

  @override
  String get vanHistoryTitle => 'Van history';

  @override
  String get allProducts => 'All products';

  @override
  String get allClients => 'All customers';

  @override
  String get allPayments => 'All payments';

  @override
  String get paidPlural => 'Paid';

  @override
  String get toConfirm => 'To confirm';

  @override
  String get confirmedPlural => 'Confirmed';

  @override
  String get cancelledMascPlural => 'Cancelled';

  @override
  String get pendingWord => 'Pending';

  @override
  String get validatedPlural => 'Validated';

  @override
  String get directionWord => 'Direction';

  @override
  String get receivedAndGiven => 'Received and given';

  @override
  String get receivedMine => 'Received (my requests)';

  @override
  String get givenToColleagues => 'Given (to colleagues)';

  @override
  String get stateWord => 'State';

  @override
  String get allStates => 'All states';

  @override
  String get inProgressWord => 'In progress';

  @override
  String get finishedPlural => 'Finished';

  @override
  String get periodWord => 'Period';

  @override
  String get chooseDates => 'Choose dates…';

  @override
  String get clientWord => 'Customer';

  @override
  String get soldInPeriod => 'Sold in the period';

  @override
  String get receivedInPeriod => 'Received in the period';

  @override
  String get leftTheTruck => 'Left the truck';

  @override
  String get returnedToDepot => 'Returned to depot';

  @override
  String get transfersInPeriod => 'Transfers in the period';

  @override
  String get fewerProducts => 'Fewer products';

  @override
  String get receivedWithGap => 'Received with discrepancy';

  @override
  String get receivedWord => 'Received';

  @override
  String get awaitingManager => 'Awaiting the manager';

  @override
  String get validatedWord => 'Validated';

  @override
  String get cancelledMascWord => 'Cancelled';

  @override
  String get myTransferRequest => 'My transfer request';

  @override
  String get waitingToSend => 'Waiting to send';

  @override
  String get sentThenCounted =>
      'Sent as soon as the network is back, then counted in the totals.';

  @override
  String get requestedHeader => 'Requested';

  @override
  String get colleaguesHeader => 'Colleagues';

  @override
  String get noSales => 'No sale';

  @override
  String get noLoads => 'No restock';

  @override
  String get noTransfers => 'No transfer';

  @override
  String get noLossesEmpty => 'No breakage or loss';

  @override
  String get noUnloads => 'No return to depot';

  @override
  String salesPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sales',
      one: '$count sale',
    );
    return '$_temp0';
  }

  @override
  String cancelledFemPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cancelled',
      one: '$count cancelled',
    );
    return '$_temp0';
  }

  @override
  String loadsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count loads',
      one: '$count load',
    );
    return '$_temp0';
  }

  @override
  String declarationsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count declarations',
      one: '$count declaration',
    );
    return '$_temp0';
  }

  @override
  String returnsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count returns',
      one: '$count return',
    );
    return '$_temp0';
  }

  @override
  String requestsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '$count request',
    );
    return '$_temp0';
  }

  @override
  String colleaguesHelpedPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count colleagues helped',
      one: '$count colleague helped',
    );
    return '$_temp0';
  }

  @override
  String seeMoreCount(int count) {
    return 'See more ($count more)';
  }

  @override
  String collectedAmount(String amount) {
    return 'Collected $amount';
  }

  @override
  String onCreditAmountNoColon(String amount) {
    return 'On credit $amount';
  }

  @override
  String receivedQty(String qty) {
    return 'Received $qty';
  }

  @override
  String givenQty(String qty) {
    return 'Given $qty';
  }

  @override
  String onCreditRemaining(String amount) {
    return 'On credit: $amount left';
  }

  @override
  String reasonColon(String reason) {
    return 'Reason: $reason';
  }

  @override
  String loadFrom(String from) {
    return 'Load from $from';
  }

  @override
  String returnTo(String to) {
    return 'Return to $to';
  }

  @override
  String transferFrom(String name) {
    return 'Transfer from $name';
  }

  @override
  String mySharePrefix(String summary) {
    return 'My share: $summary';
  }

  @override
  String receivedFrom(String names) {
    return 'Received from $names';
  }

  @override
  String emptyFiltered(String what) {
    return '$what with these filters in the period.';
  }

  @override
  String emptyPeriod(String what) {
    return '$what in the period.';
  }

  @override
  String announcedReceived(String announced, String received) {
    return 'Announced $announced · received $received';
  }

  @override
  String noteColon(String note) {
    return 'Note: $note';
  }

  @override
  String confirmedOn(String date, String time) {
    return 'Confirmed on $date at $time';
  }

  @override
  String validatedByOn(String name, String date) {
    return 'Validated by $name on $date';
  }

  @override
  String requestedHandedOver(String requested, String given) {
    return 'Requested $requested · handed over $given';
  }

  @override
  String get noZoneWord => 'No zone';

  @override
  String get outsideHisZone => 'Outside their zone';

  @override
  String outsideZoneMin(int minutes) {
    return 'Outside zone · $minutes min';
  }

  @override
  String outsideZoneHm(int hours, String minutes) {
    return 'Outside zone · $hours h $minutes';
  }

  @override
  String get mapStyleStandard => 'Standard';

  @override
  String get mapStyleSobre => 'Muted';

  @override
  String get mapStyleSombre => 'Dark';

  @override
  String get mapStyleHumanitaire => 'Humanitarian';

  @override
  String get styleWord => 'Style';

  @override
  String get showHeader => 'Show';

  @override
  String get zonesWord => 'Zones';

  @override
  String get zonesSubtitle => 'Zone outlines and names';

  @override
  String get agentNames => 'Agent names';

  @override
  String get underEachPin => 'Under each pin';

  @override
  String get alertsOnlyWord => 'Alerts only';

  @override
  String get alertsOnlySub => 'Outside zone, lost signal, simulated location';

  @override
  String styleOf(String name) {
    return '$name style';
  }

  @override
  String get alertsWord => 'Alerts';

  @override
  String get dayReport => 'Daily report';

  @override
  String get messageToTeam => 'Message to the team';

  @override
  String get zoneRequestsSemanticsNone => 'Zone requests: none pending';

  @override
  String zoneRequestsSemantics(int count) {
    return 'Zone requests: $count to approve';
  }

  @override
  String get zoneRequests => 'Zone requests';

  @override
  String get noRequestWaiting => 'No request pending';

  @override
  String toApproveCount(int count) {
    return '$count to approve';
  }

  @override
  String get toWatch => 'To watch';

  @override
  String get allAlerts => 'All alerts';

  @override
  String get notOnDutyYet => 'Not on duty yet';

  @override
  String get noAgentYet => 'No agent in your team at the moment.';

  @override
  String get signalLost => 'Signal lost';

  @override
  String get simulatedPosition => 'Simulated location';

  @override
  String get noPosition => 'no location';

  @override
  String callName(String name) {
    return 'Call $name';
  }

  @override
  String agentAssignedTo(String name, String zone) {
    return '$name is assigned to $zone. The agent has been notified.';
  }

  @override
  String onDutySince(String time) {
    return 'On duty since $time';
  }

  @override
  String get signalLostMsg =>
      'No recent location: GPS off, app closed or no network.';

  @override
  String get simulatedPositionMsg =>
      'The phone reports a simulated location (fake GPS app).';

  @override
  String get outsideZoneMsg => 'The last location is outside their zone.';

  @override
  String get lastPosition => 'Last location';

  @override
  String get batteryWord => 'Battery';

  @override
  String get seeOnMap => 'See on the map';

  @override
  String get changeZone => 'Change zone';

  @override
  String get newZone => 'New zone';

  @override
  String get fullWord => 'Full';

  @override
  String get unlimitedWord => 'Unlimited';

  @override
  String placesLeftPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spots',
      one: '$count spot',
    );
    return '$_temp0';
  }

  @override
  String onDutyCount(int count) {
    return '$count on duty';
  }

  @override
  String alertsPlural(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alerts',
      one: '$count alert',
    );
    return '$_temp0';
  }

  @override
  String get seeWholeTeam => 'See the whole team';

  @override
  String get mapStyleOptions => 'Map style and options';

  @override
  String get agentsOnDuty => 'Agents on duty';

  @override
  String get noAlertAllGood => 'No alert: all good.';

  @override
  String get noAgentOnDuty => 'No agent on duty at the moment.';

  @override
  String get closeWord => 'Close';

  @override
  String get hideRoute => 'Hide the route';

  @override
  String get dayRoute => 'Today’s route';

  @override
  String get startWord => 'Start';

  @override
  String get noneWord => 'None';

  @override
  String get distanceTravelled => 'Distance travelled';

  @override
  String get pointsRecorded => 'Points recorded';

  @override
  String agentWithAlert(String name, String alert) {
    return '$name, $alert';
  }

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String get immobileWord => 'Not moving';

  @override
  String get lowBattery => 'Low battery';

  @override
  String get dayNotStartedAlert => 'Day not started';

  @override
  String get securityAlert => 'Security alert';

  @override
  String get alertWord => 'Alert';

  @override
  String batteryPercent(String percent) {
    return 'Battery $percent%';
  }

  @override
  String outsideZoneDist(String dist) {
    return 'Outside zone · $dist';
  }

  @override
  String get notStartedShort => 'Not started';

  @override
  String get noPositionReceived => 'No location received';

  @override
  String lastPositionAtTime(String time) {
    return 'Last location at $time';
  }

  @override
  String get webLeftSuffix => ' · web version left or screen off';

  @override
  String withinRadiusSince(String radius, String time) {
    return 'Within $radius m since $time';
  }

  @override
  String batteryAt(String percent) {
    return 'Battery at $percent%';
  }

  @override
  String impossibleMove(String km, String seconds) {
    return 'Impossible move: $km km in $seconds s';
  }

  @override
  String get fakeGpsApp => 'Fake GPS location app';

  @override
  String outsideZoneUpTo(String zone, String dist) {
    return 'Outside $zone, up to $dist';
  }

  @override
  String get hisZoneWord => 'their zone';

  @override
  String expectedStartAt(String time) {
    return 'Expected start at $time';
  }

  @override
  String get helpRequest => 'Help request';

  @override
  String get positionUnavailable => 'location unavailable';

  @override
  String get cancelledByAgent => 'cancelled by the agent';

  @override
  String closedQuote(String note) {
    return 'closed: “$note”';
  }

  @override
  String get reclosedWord => 'Reclosed';

  @override
  String agentsToWatch(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agents to watch',
      one: '$count agent to watch',
    );
    return '$_temp0';
  }

  @override
  String takenCareSuffix(int count) {
    return ' · $count handled';
  }

  @override
  String get lastSevenDays => 'The last 7 days';

  @override
  String get noOpenAlerts => 'No open alert';

  @override
  String get noClosedAlerts => 'No closed alert';

  @override
  String get allGoodField => 'All good in the field.';

  @override
  String get nothingSevenDays => 'Nothing in the last 7 days.';

  @override
  String sinceDuration(String d) {
    return 'Since $d';
  }

  @override
  String agentAlertsSemantics(String name, String chips) {
    return '$name: $chips. Open details';
  }

  @override
  String handlingBy(String name, String time) {
    return '$name is handling it · $time';
  }

  @override
  String get alertsTakenCare => 'Alerts handled';

  @override
  String get alertClosedInformed => 'Alert closed: the agent is notified';

  @override
  String handlingSince(String name, String time) {
    return '$name has been handling it since $time';
  }

  @override
  String noteQuoteSuffix(String note) {
    return ' : “$note”';
  }

  @override
  String get whatYouDidOptional => 'What you did (optional)';

  @override
  String get ackNoteHint => 'E.g. Called: in a client meeting';

  @override
  String get iHandleIt => 'I’ll handle it';

  @override
  String get seePosition => 'See the location';

  @override
  String get closeAlertSafe => 'Close the alert (agent safe)';

  @override
  String get prevDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get notStartedYet => 'Not started yet';

  @override
  String get absentsWord => 'Absent';

  @override
  String get daysWord => 'Days';

  @override
  String get noAgentInTeam => 'No agent in your team.';

  @override
  String get agentsOnOrLeft => 'agents on duty or gone';

  @override
  String get agentsWorked => 'agents worked';

  @override
  String get timeWorked => 'Time worked';

  @override
  String get formsWord => 'Forms';

  @override
  String formsRejectedLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Forms · $count rejected',
      one: 'Forms · $count rejected',
    );
    return '$_temp0';
  }

  @override
  String get zoneExits => 'Zone exits';

  @override
  String lateCount(int count) {
    return '$count late';
  }

  @override
  String daysNotClosed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days not closed',
      one: '$count day not closed',
    );
    return '$_temp0';
  }

  @override
  String get noDay => 'No day';

  @override
  String get inProgressLower => 'in progress';

  @override
  String formsCountShort(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count forms',
      one: '$count form',
    );
    return '$_temp0';
  }

  @override
  String get lateWord => 'Late';

  @override
  String get notClosedWord => 'Not closed';

  @override
  String zoneExitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count zone exits',
      one: '$count zone exit',
    );
    return '$_temp0';
  }

  @override
  String hoursPercent(String hours, int percent) {
    return '$hours · $percent%';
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
      other: 'Message sent to $count agents',
      one: 'Message sent to $count agent',
    );
    return '$_temp0';
  }

  @override
  String get eachAgentNotified =>
      'Each agent receives it as a notification in the app.';

  @override
  String get messageWord => 'Message';

  @override
  String get messageHint => 'E.g. Meeting at 5 p.m. at the Plateau office.';

  @override
  String wholeTeamCount(int count) {
    return 'Whole team ($count)';
  }

  @override
  String get chooseWord => 'Choose';

  @override
  String get sendWord => 'Send';

  @override
  String get requestsTitle => 'Requests';

  @override
  String zoneChoicesToApprove(int count) {
    return '$count zone choices to approve';
  }

  @override
  String get allUpToDate =>
      'Everything is up to date.\nYour agents’ requests will appear here.';

  @override
  String zoneApprovedFor(String zone, String agent) {
    return 'Zone $zone approved for $agent';
  }

  @override
  String get requestRefused => 'Request refused';

  @override
  String get expiredWord => 'Expires';

  @override
  String expiresInMin(int minutes) {
    return 'Expires in $minutes min';
  }

  @override
  String get changeToward => 'Change to';

  @override
  String get refuseWord => 'Refuse';

  @override
  String get refuseRequest => 'Refuse the request';

  @override
  String agentWillChooseOther(String name) {
    return '$name will be notified and will choose another zone.';
  }

  @override
  String get reasonOptional => 'Reason (optional)';

  @override
  String dayXofY(int day, int total) {
    return 'Day $day of $total';
  }

  @override
  String get noGainYet => 'No earnings yet';

  @override
  String estimateCaption(String period) {
    return 'Estimate · $period';
  }

  @override
  String get calculatedLive => 'Calculated live from your activity';

  @override
  String get noPayGridYou =>
      'No pay grid has been assigned to you yet. Get in touch with your manager.';

  @override
  String get periodDetail => 'Period details';

  @override
  String get estimatedTotal => 'Estimated total';

  @override
  String get finalAmountNote =>
      'The final amount is set when your organization approves the pay, adjustments included.';

  @override
  String get validatedPays => 'Approved pays';

  @override
  String get paidOutsideApp =>
      'Your organization pays you outside the app (Mobile Money, bank).';

  @override
  String get noValidatedPay => 'No approved pay yet';

  @override
  String paidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get validatedAwaitingPayment => 'Approved, awaiting payment';

  @override
  String payOf(String period) {
    return 'Pay for $period';
  }

  @override
  String get toPayWord => 'To pay';

  @override
  String get calculatedGains => 'Calculated earnings';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get adjustments => 'Adjustments';

  @override
  String get netToPay => 'Net to pay';

  @override
  String get referenceWord => 'Reference';

  @override
  String teamCaption(String period) {
    return 'Team · $period';
  }

  @override
  String agentsLiveEstimate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agents · live estimate',
      one: '$count agent · live estimate',
    );
    return '$_temp0';
  }

  @override
  String agentsNoGrid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count agents have no pay grid: report it to the administrator.',
      one: '$count agent has no pay grid: report it to the administrator.',
    );
    return '$_temp0';
  }

  @override
  String get agentsWord => 'Agents';

  @override
  String get currentPeriodEstimate =>
      'Estimate for the current period, updated live.';

  @override
  String get noAgentInTeamShort => 'No agent in your team';

  @override
  String get noGridWord => 'No grid';

  @override
  String get estimatedDetail => 'Estimated details';

  @override
  String payToApprove(String run) {
    return 'Pay for $run · to approve';
  }

  @override
  String get proposeBeforeValidation =>
      'Propose a bonus or a deduction before approval: the administrator decides, the agent is notified.';

  @override
  String proposalsPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proposals pending',
      one: '$count proposal pending',
    );
    return '$_temp0';
  }

  @override
  String get adjustedWord => 'adjusted';

  @override
  String get proposeWord => 'Propose';

  @override
  String get proposalSentAdmin => 'Proposal sent to the administrator';

  @override
  String get bonusWord => 'Bonus';

  @override
  String get deductionWord => 'Deduction';

  @override
  String get amountWord => 'Amount';

  @override
  String get reasonSeenByAgent => 'Reason (seen by the agent)';

  @override
  String get adjustmentReasonHint => 'E.g. Best result in the team';

  @override
  String get proposeBonus => 'Propose the bonus';

  @override
  String get proposeDeduction => 'Propose the deduction';

  @override
  String get alreadyProposed => 'Already proposed';

  @override
  String get approvedWord => 'Approved';

  @override
  String get refusedWord => 'Refused';

  @override
  String get faceIdFingerprint => 'Face ID / fingerprint';

  @override
  String get verificationCancelled => 'Verification cancelled or denied.';

  @override
  String get appLocked => 'App locked';

  @override
  String unlockWith(String method) {
    return 'Unlock with $method';
  }

  @override
  String get fingerprintWord => 'fingerprint';

  @override
  String get verificationFailed =>
      'Verification failed: unlock is not enabled.';

  @override
  String get securityWord => 'Security';

  @override
  String biometricFooter(String method) {
    return 'The app asks for $method on opening and after 2 minutes in the background. The phone passcode remains available as a backup.';
  }

  @override
  String get triggerSafetyAlertQ => 'Trigger a safety alert?';

  @override
  String get chiefNotifiedImmediately =>
      'Your manager and your organization will be notified immediately, with your location.';

  @override
  String get alertVerb => 'Alert';

  @override
  String get safetyAlertInProgressOpen => 'Safety alert in progress. Open';

  @override
  String get alertWaitingNetwork => 'Alert waiting for the network';

  @override
  String get safetyAlertInProgress => 'Safety alert in progress';

  @override
  String get notifiesChiefOrg => 'Notifies your manager and your organization';

  @override
  String get holdMore => 'Keep holding…';

  @override
  String get inDangerHold =>
      'In danger? Hold for 2 seconds to notify your manager and your organization.';

  @override
  String get sendingAlert => 'Sending the alert…';

  @override
  String get noNetwork => 'No network';

  @override
  String get alertSent => 'Alert sent';

  @override
  String get noAlertInProgress => 'No alert in progress';

  @override
  String get alertWillSendOnNetwork =>
      'The alert will be sent as soon as the network is back. Call directly if you can.';

  @override
  String get chiefNotified =>
      'Your manager and your organization are notified.';

  @override
  String get positionAttached => 'Your location is attached to the alert.';

  @override
  String get alertClosedOrCancelled =>
      'Your alert has been closed or cancelled.';

  @override
  String handlingByName(String name) {
    return '$name is handling it';
  }

  @override
  String sentAt(String time) {
    return 'Sent at $time';
  }

  @override
  String get positionSent => 'Location sent';

  @override
  String get positionUnavailableCap => 'Location unavailable';

  @override
  String accuracyMeters(int meters) {
    return 'Within $meters m';
  }

  @override
  String callLeadName(String name) {
    return 'Call $name (my manager)';
  }

  @override
  String get sendMyPosition => 'Send my current location';

  @override
  String get positionSentMsg => 'Location sent';

  @override
  String get cancelAlertQ => 'Cancel the alert?';

  @override
  String get falseAlarmInfo =>
      'Your manager and your organization will be told it was a false alarm.';

  @override
  String get cancelAlert => 'Cancel the alert';

  @override
  String get alertCancelled => 'Alert cancelled';

  @override
  String get falseAlarmCancel => 'False alarm? Cancel the alert';

  @override
  String get backWord => 'Back';

  @override
  String get goodResume => 'Welcome back!';

  @override
  String get pinchToZoom => 'Pinch to zoom';

  @override
  String get placeWord => 'District, city';

  @override
  String get approxDistrictHint =>
      'Approximate position: the center of the district. Once in front of the shop, tap \"Locate\" to save its real position.';

  @override
  String get approxCityHint =>
      'Approximate position: the city center (district not found on the map). Once in front of the shop, tap \"Locate\".';

  @override
  String get directionsToDistrict => 'Directions to the district';

  @override
  String get directionsToCity => 'Directions to the city center';

  @override
  String approxGroup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count outlets to locate',
      one: '1 outlet to locate',
    );
    return '$_temp0';
  }

  @override
  String get cityWord => 'City';

  @override
  String get districtWord => 'District';

  @override
  String purchaseNeedsQuantity(String result, String option, String purchases) {
    return '“$result” says “$option”: enter at least one quantity in “$purchases”.';
  }

  @override
  String purchaseNotBought(
    String result,
    String option,
    String purchases,
    String bought,
  ) {
    return '“$result” says “$option”: leave the quantities in “$purchases” at 0, or choose “$bought”.';
  }
}
