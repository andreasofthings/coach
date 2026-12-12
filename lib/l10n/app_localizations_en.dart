// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get menuPlaceholder => 'Menu placeholder';

  @override
  String get appTitle => 'Coach';

  @override
  String coachLevel(num level) {
    return 'COACH LEVEL $level';
  }

  @override
  String get profile => 'Profile';

  @override
  String get favorites => 'Favorites';

  @override
  String get contacts => 'Contacts';

  @override
  String get chat => 'Chat';

  @override
  String get donate => 'Donate';

  @override
  String get logout => 'Logout';

  @override
  String buildVersion(String buildNumber) {
    return 'Build: $buildNumber';
  }

  @override
  String get homeLabel => 'Home';

  @override
  String get libraryLabel => 'Library';

  @override
  String get workshopLabel => 'Workshop';

  @override
  String get menuLabel => 'Menu';

  @override
  String get readyToInnovate => 'Ready to Innovate?';

  @override
  String get homeSubtitle =>
      'Access your creative workshops, templates, and facilitation guides to spark the next big idea.';

  @override
  String get startSession => 'Start a Session';

  @override
  String get submitIdea => 'Submit an Idea';

  @override
  String get readyToCoach => 'Ready to Coach?';

  @override
  String get loginSubtitle => 'Start planning your next workshop here.';

  @override
  String get login => 'Login';

  @override
  String get madeWithLove => 'made with ❤️ in Munich by ';

  @override
  String loginFailed(String error) {
    return 'Login failed: $error';
  }

  @override
  String get filters => 'Filters';

  @override
  String get resetAll => 'Reset All';

  @override
  String get methodType => 'Method Type';

  @override
  String get participants => 'Participants';

  @override
  String get durationMin => 'Duration (min)';

  @override
  String get sortBy => 'Sort By';

  @override
  String get sortAlphabeticalAsc => 'Alphabetical (A-Z)';

  @override
  String get sortAlphabeticalDesc => 'Alphabetical (Z-A)';

  @override
  String get sortLatest => 'Latest';

  @override
  String get sortOldest => 'Oldest';

  @override
  String get applyFilters => 'Apply Filters';

  @override
  String get favoriteHeader => 'FAVORITE';

  @override
  String get libraryHeader => 'LIBRARY';

  @override
  String get methodsHeader => 'METHODS';

  @override
  String get methodToolkitHeader => 'METHOD TOOLKIT';

  @override
  String get searchMethodsHint => 'Search methods...';

  @override
  String get categoryAll => 'All';

  @override
  String get noFavoritesYet => 'No favorites yet';

  @override
  String get noMethodsFound => 'No methods found.';

  @override
  String get clearAll => 'Clear All';

  @override
  String get sortDateNewest => 'Date: Newest';

  @override
  String get sortDateOldest => 'Date: Oldest';

  @override
  String get status => 'Status';

  @override
  String get locationMode => 'Location Mode';

  @override
  String get apply => 'Apply';

  @override
  String get createWorkshop => 'Create Workshop';

  @override
  String get title => 'Title';

  @override
  String get workshopType => 'Workshop Type';

  @override
  String dateLabel(String date) {
    return 'Date: $date';
  }

  @override
  String get duration => 'Duration';

  @override
  String get cancel => 'Cancel';

  @override
  String get create => 'Create';

  @override
  String get workshopPlanner => 'Workshop Planner';

  @override
  String get workshopPlannerSubtitle =>
      'Manage and track your upcoming sessions.';

  @override
  String get searchSessionsHint => 'Search sessions...';

  @override
  String get allWorkshops => 'All Workshops';

  @override
  String get upcoming => 'Upcoming';

  @override
  String get past => 'Past';

  @override
  String get deleteWorkshop => 'Delete Workshop';

  @override
  String get deleteWorkshopConfirm =>
      'Are you sure you want to delete this workshop?';

  @override
  String get delete => 'Delete';

  @override
  String get viewOutcomes => 'View Outcomes';

  @override
  String get organizeSessionsSubtitle => 'Organize your sessions easily.';

  @override
  String get organizeSessionsDetail =>
      'Select a workshop to view full participant analytics and materials.';

  @override
  String participantsCount(num count) {
    return '$count Participants';
  }

  @override
  String get workshopDetails => 'Workshop Details';

  @override
  String get participantsHeader => 'PARTICIPANTS';

  @override
  String get noParticipantsYet => 'No participants added yet.';

  @override
  String get sessionsHeader => 'SESSIONS';

  @override
  String get noSessionsYet => 'No sessions planned yet.';

  @override
  String get addParticipant => 'Add Participant';

  @override
  String get searchContactsHint => 'Search existing contacts...';

  @override
  String get firstName => 'First Name';

  @override
  String get lastName => 'Last Name';

  @override
  String get email => 'Email';

  @override
  String get add => 'Add';

  @override
  String get addSession => 'Add Session';

  @override
  String get durationMinLabel => 'Duration (min)';

  @override
  String minutesLabel(num minutes) {
    return '$minutes min';
  }

  @override
  String get methodDetails => 'Method Details';

  @override
  String minutesCapsLabel(num minutes) {
    return '$minutes MINUTES';
  }

  @override
  String get methodInput => 'METHOD INPUT';

  @override
  String get methodOutput => 'METHOD OUTPUT';

  @override
  String get theWhyBenefit => 'THE \"WHY\" / BENEFIT';

  @override
  String get theHowProcess => 'THE \"HOW\" / PROCESS';

  @override
  String get proTip => 'PRO TIP:';

  @override
  String get crazyEightsProTipDesc =>
      'Keep it quiet. This is an individual exercise to prevent groupthink and ensure diverse perspectives.';

  @override
  String get paperSharpies => 'Paper & Sharpies';

  @override
  String get oneToEightParticipants => '1-8 Participants';

  @override
  String get timer => 'Timer';

  @override
  String get eightRoughSketches => '8 Rough Sketches';

  @override
  String get diverseIdeas => 'Diverse Ideas';

  @override
  String get nextStepFocus => 'Next-step Focus';

  @override
  String get step1Title => 'Prepare Paper';

  @override
  String get step1Desc =>
      'Fold a blank piece of A4 paper into 8 sections. This creates a grid for your sketches.';

  @override
  String get step2Title => 'Set the Clock';

  @override
  String get step2Desc =>
      'Set a timer for 8 minutes total. You will have exactly 60 seconds per section.';

  @override
  String get step3Title => 'Sketch Fast';

  @override
  String get step3Desc =>
      'Sketch one idea per section. Don\'t worry about quality; focus on the core concept and quantity.';

  @override
  String get step4Title => 'Review & Select';

  @override
  String get step4Desc =>
      'Once the 8 minutes are up, share your ideas with the group and vote on the strongest concepts.';

  @override
  String get contactsSyncedSuccessfully => 'Contacts synced successfully';

  @override
  String get syncFailed => 'Sync failed';

  @override
  String get connectGoogleAccount => 'Connect Google Account';

  @override
  String get googleConnectDesc =>
      'To sync your contacts, you need to authorize access to your Google account in your browser.';

  @override
  String get authorize => 'Authorize';

  @override
  String get profileNotFound => 'Profile not found';

  @override
  String get personalInformation => 'PERSONAL INFORMATION';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get german => 'German';

  @override
  String get country => 'Country';

  @override
  String get selectCountry => 'Select Country';

  @override
  String get dateOfBirth => 'Date of Birth';

  @override
  String get notSet => 'Not set';

  @override
  String get workshopPreferences => 'WORKSHOP PREFERENCES';

  @override
  String get defaultSetting => 'Default Setting';

  @override
  String get onSite => 'On-Site';

  @override
  String get hybrid => 'Hybrid';

  @override
  String get virtual => 'Virtual';

  @override
  String get defaultLengthMin => 'Default Length (min)';

  @override
  String get defaultGroupSize => 'Default Group Size';

  @override
  String get confidenceLevel => 'Confidence Level';

  @override
  String get visualPreferences => 'VISUAL PREFERENCES';

  @override
  String get themeColor => 'Theme Color';

  @override
  String get profileIcon => 'Profile Icon';

  @override
  String get integrations => 'INTEGRATIONS';

  @override
  String get googleContacts => 'Google Contacts';

  @override
  String get connectedTapToManage => 'Connected • Tap to manage contacts';

  @override
  String get notConnected => 'Not connected';

  @override
  String get connect => 'Connect';

  @override
  String get syncContactsTooltip => 'Sync Contacts';

  @override
  String get refreshStatusTooltip => 'Refresh Status';

  @override
  String get activity => 'ACTIVITY';

  @override
  String get favoriteMethods => 'Favorite Methods';

  @override
  String get selectThemeColor => 'Select Theme Color';

  @override
  String get selectProfileIcon => 'Select Profile Icon';

  @override
  String get searchContactsHint2 => 'Search contacts...';

  @override
  String get noContactsFound => 'No contacts found';

  @override
  String get addToWorkshopTooltip => 'Add to workshop';

  @override
  String get editContactTooltip => 'Edit contact';

  @override
  String get deleteContactTooltip => 'Delete contact';

  @override
  String get deleteContactTitle => 'Delete Contact';

  @override
  String deleteContactConfirm(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get failedToSyncContacts => 'Failed to sync contacts';

  @override
  String get addContactTitle => 'Add Contact';

  @override
  String get editContactTitle => 'Edit Contact';

  @override
  String get save => 'Save';

  @override
  String addContactToWorkshopTitle(String name) {
    return 'Add $name to Workshop';
  }

  @override
  String get noPlannedWorkshops => 'No planned workshops found.';

  @override
  String contactAddedToWorkshop(String contactName, String workshopTitle) {
    return '$contactName added to $workshopTitle';
  }

  @override
  String get failedToAddParticipant => 'Failed to add participant';

  @override
  String get saunaChatTitle => 'Sauna Chat';

  @override
  String get connectingToSauna => 'Connecting to #sauna...';

  @override
  String errorLoadingTimeline(String error) {
    return 'Error loading timeline: $error';
  }

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get typeMessageHint => 'Type a message...';
}
