import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @menuPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Menu placeholder'**
  String get menuPlaceholder;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get appTitle;

  /// No description provided for @coachLevel.
  ///
  /// In en, this message translates to:
  /// **'COACH LEVEL {level}'**
  String coachLevel(num level);

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @contacts.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contacts;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @donate.
  ///
  /// In en, this message translates to:
  /// **'Donate'**
  String get donate;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @buildVersion.
  ///
  /// In en, this message translates to:
  /// **'Build: {buildNumber}'**
  String buildVersion(String buildNumber);

  /// No description provided for @homeLabel.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeLabel;

  /// No description provided for @libraryLabel.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryLabel;

  /// No description provided for @workshopLabel.
  ///
  /// In en, this message translates to:
  /// **'Workshop'**
  String get workshopLabel;

  /// No description provided for @menuLabel.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menuLabel;

  /// No description provided for @readyToInnovate.
  ///
  /// In en, this message translates to:
  /// **'Ready to Innovate?'**
  String get readyToInnovate;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Access your creative workshops, templates, and facilitation guides to spark the next big idea.'**
  String get homeSubtitle;

  /// No description provided for @startSession.
  ///
  /// In en, this message translates to:
  /// **'Start a Session'**
  String get startSession;

  /// No description provided for @submitIdea.
  ///
  /// In en, this message translates to:
  /// **'Submit an Idea'**
  String get submitIdea;

  /// No description provided for @readyToCoach.
  ///
  /// In en, this message translates to:
  /// **'Ready to Coach?'**
  String get readyToCoach;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start planning your next workshop here.'**
  String get loginSubtitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @madeWithLove.
  ///
  /// In en, this message translates to:
  /// **'made with ❤️ in Munich by '**
  String get madeWithLove;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed: {error}'**
  String loginFailed(String error);

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @resetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All'**
  String get resetAll;

  /// No description provided for @methodType.
  ///
  /// In en, this message translates to:
  /// **'Method Type'**
  String get methodType;

  /// No description provided for @participants.
  ///
  /// In en, this message translates to:
  /// **'Participants'**
  String get participants;

  /// No description provided for @durationMin.
  ///
  /// In en, this message translates to:
  /// **'Duration (min)'**
  String get durationMin;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @sortAlphabeticalAsc.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical (A-Z)'**
  String get sortAlphabeticalAsc;

  /// No description provided for @sortAlphabeticalDesc.
  ///
  /// In en, this message translates to:
  /// **'Alphabetical (Z-A)'**
  String get sortAlphabeticalDesc;

  /// No description provided for @sortLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get sortLatest;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get sortOldest;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Apply Filters'**
  String get applyFilters;

  /// No description provided for @favoriteHeader.
  ///
  /// In en, this message translates to:
  /// **'FAVORITE'**
  String get favoriteHeader;

  /// No description provided for @libraryHeader.
  ///
  /// In en, this message translates to:
  /// **'LIBRARY'**
  String get libraryHeader;

  /// No description provided for @methodsHeader.
  ///
  /// In en, this message translates to:
  /// **'METHODS'**
  String get methodsHeader;

  /// No description provided for @methodToolkitHeader.
  ///
  /// In en, this message translates to:
  /// **'METHOD TOOLKIT'**
  String get methodToolkitHeader;

  /// No description provided for @searchMethodsHint.
  ///
  /// In en, this message translates to:
  /// **'Search methods...'**
  String get searchMethodsHint;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @noFavoritesYet.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavoritesYet;

  /// No description provided for @noMethodsFound.
  ///
  /// In en, this message translates to:
  /// **'No methods found.'**
  String get noMethodsFound;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @sortDateNewest.
  ///
  /// In en, this message translates to:
  /// **'Date: Newest'**
  String get sortDateNewest;

  /// No description provided for @sortDateOldest.
  ///
  /// In en, this message translates to:
  /// **'Date: Oldest'**
  String get sortDateOldest;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @locationMode.
  ///
  /// In en, this message translates to:
  /// **'Location Mode'**
  String get locationMode;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @createWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Create Workshop'**
  String get createWorkshop;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @workshopType.
  ///
  /// In en, this message translates to:
  /// **'Workshop Type'**
  String get workshopType;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date: {date}'**
  String dateLabel(String date);

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @workshopPlanner.
  ///
  /// In en, this message translates to:
  /// **'Workshop Planner'**
  String get workshopPlanner;

  /// No description provided for @workshopPlannerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage and track your upcoming sessions.'**
  String get workshopPlannerSubtitle;

  /// No description provided for @searchSessionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search sessions...'**
  String get searchSessionsHint;

  /// No description provided for @allWorkshops.
  ///
  /// In en, this message translates to:
  /// **'All Workshops'**
  String get allWorkshops;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @deleteWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Delete Workshop'**
  String get deleteWorkshop;

  /// No description provided for @deleteWorkshopConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this workshop?'**
  String get deleteWorkshopConfirm;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @viewOutcomes.
  ///
  /// In en, this message translates to:
  /// **'View Outcomes'**
  String get viewOutcomes;

  /// No description provided for @organizeSessionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organize your sessions easily.'**
  String get organizeSessionsSubtitle;

  /// No description provided for @organizeSessionsDetail.
  ///
  /// In en, this message translates to:
  /// **'Select a workshop to view full participant analytics and materials.'**
  String get organizeSessionsDetail;

  /// No description provided for @participantsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Participants'**
  String participantsCount(num count);

  /// No description provided for @workshopDetails.
  ///
  /// In en, this message translates to:
  /// **'Workshop Details'**
  String get workshopDetails;

  /// No description provided for @participantsHeader.
  ///
  /// In en, this message translates to:
  /// **'PARTICIPANTS'**
  String get participantsHeader;

  /// No description provided for @noParticipantsYet.
  ///
  /// In en, this message translates to:
  /// **'No participants added yet.'**
  String get noParticipantsYet;

  /// No description provided for @sessionsHeader.
  ///
  /// In en, this message translates to:
  /// **'SESSIONS'**
  String get sessionsHeader;

  /// No description provided for @noSessionsYet.
  ///
  /// In en, this message translates to:
  /// **'No sessions planned yet.'**
  String get noSessionsYet;

  /// No description provided for @addParticipant.
  ///
  /// In en, this message translates to:
  /// **'Add Participant'**
  String get addParticipant;

  /// No description provided for @searchContactsHint.
  ///
  /// In en, this message translates to:
  /// **'Search existing contacts...'**
  String get searchContactsHint;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addSession.
  ///
  /// In en, this message translates to:
  /// **'Add Session'**
  String get addSession;

  /// No description provided for @durationMinLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration (min)'**
  String get durationMinLabel;

  /// No description provided for @minutesLabel.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesLabel(num minutes);

  /// No description provided for @methodDetails.
  ///
  /// In en, this message translates to:
  /// **'Method Details'**
  String get methodDetails;

  /// No description provided for @minutesCapsLabel.
  ///
  /// In en, this message translates to:
  /// **'{minutes} MINUTES'**
  String minutesCapsLabel(num minutes);

  /// No description provided for @methodInput.
  ///
  /// In en, this message translates to:
  /// **'METHOD INPUT'**
  String get methodInput;

  /// No description provided for @methodOutput.
  ///
  /// In en, this message translates to:
  /// **'METHOD OUTPUT'**
  String get methodOutput;

  /// No description provided for @theWhyBenefit.
  ///
  /// In en, this message translates to:
  /// **'THE \"WHY\" / BENEFIT'**
  String get theWhyBenefit;

  /// No description provided for @theHowProcess.
  ///
  /// In en, this message translates to:
  /// **'THE \"HOW\" / PROCESS'**
  String get theHowProcess;

  /// No description provided for @proTip.
  ///
  /// In en, this message translates to:
  /// **'PRO TIP:'**
  String get proTip;

  /// No description provided for @crazyEightsProTipDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep it quiet. This is an individual exercise to prevent groupthink and ensure diverse perspectives.'**
  String get crazyEightsProTipDesc;

  /// No description provided for @paperSharpies.
  ///
  /// In en, this message translates to:
  /// **'Paper & Sharpies'**
  String get paperSharpies;

  /// No description provided for @oneToEightParticipants.
  ///
  /// In en, this message translates to:
  /// **'1-8 Participants'**
  String get oneToEightParticipants;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @eightRoughSketches.
  ///
  /// In en, this message translates to:
  /// **'8 Rough Sketches'**
  String get eightRoughSketches;

  /// No description provided for @diverseIdeas.
  ///
  /// In en, this message translates to:
  /// **'Diverse Ideas'**
  String get diverseIdeas;

  /// No description provided for @nextStepFocus.
  ///
  /// In en, this message translates to:
  /// **'Next-step Focus'**
  String get nextStepFocus;

  /// No description provided for @step1Title.
  ///
  /// In en, this message translates to:
  /// **'Prepare Paper'**
  String get step1Title;

  /// No description provided for @step1Desc.
  ///
  /// In en, this message translates to:
  /// **'Fold a blank piece of A4 paper into 8 sections. This creates a grid for your sketches.'**
  String get step1Desc;

  /// No description provided for @step2Title.
  ///
  /// In en, this message translates to:
  /// **'Set the Clock'**
  String get step2Title;

  /// No description provided for @step2Desc.
  ///
  /// In en, this message translates to:
  /// **'Set a timer for 8 minutes total. You will have exactly 60 seconds per section.'**
  String get step2Desc;

  /// No description provided for @step3Title.
  ///
  /// In en, this message translates to:
  /// **'Sketch Fast'**
  String get step3Title;

  /// No description provided for @step3Desc.
  ///
  /// In en, this message translates to:
  /// **'Sketch one idea per section. Don\'t worry about quality; focus on the core concept and quantity.'**
  String get step3Desc;

  /// No description provided for @step4Title.
  ///
  /// In en, this message translates to:
  /// **'Review & Select'**
  String get step4Title;

  /// No description provided for @step4Desc.
  ///
  /// In en, this message translates to:
  /// **'Once the 8 minutes are up, share your ideas with the group and vote on the strongest concepts.'**
  String get step4Desc;

  /// No description provided for @contactsSyncedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Contacts synced successfully'**
  String get contactsSyncedSuccessfully;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncFailed;

  /// No description provided for @connectGoogleAccount.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Account'**
  String get connectGoogleAccount;

  /// No description provided for @googleConnectDesc.
  ///
  /// In en, this message translates to:
  /// **'To sync your contacts, you need to authorize access to your Google account in your browser.'**
  String get googleConnectDesc;

  /// No description provided for @authorize.
  ///
  /// In en, this message translates to:
  /// **'Authorize'**
  String get authorize;

  /// No description provided for @profileNotFound.
  ///
  /// In en, this message translates to:
  /// **'Profile not found'**
  String get profileNotFound;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'PERSONAL INFORMATION'**
  String get personalInformation;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @selectCountry.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get selectCountry;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @workshopPreferences.
  ///
  /// In en, this message translates to:
  /// **'WORKSHOP PREFERENCES'**
  String get workshopPreferences;

  /// No description provided for @defaultSetting.
  ///
  /// In en, this message translates to:
  /// **'Default Setting'**
  String get defaultSetting;

  /// No description provided for @onSite.
  ///
  /// In en, this message translates to:
  /// **'On-Site'**
  String get onSite;

  /// No description provided for @hybrid.
  ///
  /// In en, this message translates to:
  /// **'Hybrid'**
  String get hybrid;

  /// No description provided for @virtual.
  ///
  /// In en, this message translates to:
  /// **'Virtual'**
  String get virtual;

  /// No description provided for @defaultLengthMin.
  ///
  /// In en, this message translates to:
  /// **'Default Length (min)'**
  String get defaultLengthMin;

  /// No description provided for @defaultGroupSize.
  ///
  /// In en, this message translates to:
  /// **'Default Group Size'**
  String get defaultGroupSize;

  /// No description provided for @confidenceLevel.
  ///
  /// In en, this message translates to:
  /// **'Confidence Level'**
  String get confidenceLevel;

  /// No description provided for @visualPreferences.
  ///
  /// In en, this message translates to:
  /// **'VISUAL PREFERENCES'**
  String get visualPreferences;

  /// No description provided for @themeColor.
  ///
  /// In en, this message translates to:
  /// **'Theme Color'**
  String get themeColor;

  /// No description provided for @profileIcon.
  ///
  /// In en, this message translates to:
  /// **'Profile Icon'**
  String get profileIcon;

  /// No description provided for @integrations.
  ///
  /// In en, this message translates to:
  /// **'INTEGRATIONS'**
  String get integrations;

  /// No description provided for @googleContacts.
  ///
  /// In en, this message translates to:
  /// **'Google Contacts'**
  String get googleContacts;

  /// No description provided for @connectedTapToManage.
  ///
  /// In en, this message translates to:
  /// **'Connected • Tap to manage contacts'**
  String get connectedTapToManage;

  /// No description provided for @notConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get notConnected;

  /// No description provided for @connect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connect;

  /// No description provided for @syncContactsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sync Contacts'**
  String get syncContactsTooltip;

  /// No description provided for @refreshStatusTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh Status'**
  String get refreshStatusTooltip;

  /// No description provided for @activity.
  ///
  /// In en, this message translates to:
  /// **'ACTIVITY'**
  String get activity;

  /// No description provided for @favoriteMethods.
  ///
  /// In en, this message translates to:
  /// **'Favorite Methods'**
  String get favoriteMethods;

  /// No description provided for @selectThemeColor.
  ///
  /// In en, this message translates to:
  /// **'Select Theme Color'**
  String get selectThemeColor;

  /// No description provided for @selectProfileIcon.
  ///
  /// In en, this message translates to:
  /// **'Select Profile Icon'**
  String get selectProfileIcon;

  /// No description provided for @searchContactsHint2.
  ///
  /// In en, this message translates to:
  /// **'Search contacts...'**
  String get searchContactsHint2;

  /// No description provided for @noContactsFound.
  ///
  /// In en, this message translates to:
  /// **'No contacts found'**
  String get noContactsFound;

  /// No description provided for @addToWorkshopTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add to workshop'**
  String get addToWorkshopTooltip;

  /// No description provided for @editContactTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit contact'**
  String get editContactTooltip;

  /// No description provided for @deleteContactTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete contact'**
  String get deleteContactTooltip;

  /// No description provided for @deleteContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Contact'**
  String get deleteContactTitle;

  /// No description provided for @deleteContactConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String deleteContactConfirm(String name);

  /// No description provided for @failedToSyncContacts.
  ///
  /// In en, this message translates to:
  /// **'Failed to sync contacts'**
  String get failedToSyncContacts;

  /// No description provided for @addContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Contact'**
  String get addContactTitle;

  /// No description provided for @editContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Contact'**
  String get editContactTitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @addContactToWorkshopTitle.
  ///
  /// In en, this message translates to:
  /// **'Add {name} to Workshop'**
  String addContactToWorkshopTitle(String name);

  /// No description provided for @noPlannedWorkshops.
  ///
  /// In en, this message translates to:
  /// **'No planned workshops found.'**
  String get noPlannedWorkshops;

  /// No description provided for @contactAddedToWorkshop.
  ///
  /// In en, this message translates to:
  /// **'{contactName} added to {workshopTitle}'**
  String contactAddedToWorkshop(String contactName, String workshopTitle);

  /// No description provided for @failedToAddParticipant.
  ///
  /// In en, this message translates to:
  /// **'Failed to add participant'**
  String get failedToAddParticipant;

  /// No description provided for @saunaChatTitle.
  ///
  /// In en, this message translates to:
  /// **'Sauna Chat'**
  String get saunaChatTitle;

  /// No description provided for @connectingToSauna.
  ///
  /// In en, this message translates to:
  /// **'Connecting to #sauna...'**
  String get connectingToSauna;

  /// No description provided for @errorLoadingTimeline.
  ///
  /// In en, this message translates to:
  /// **'Error loading timeline: {error}'**
  String errorLoadingTimeline(String error);

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @typeMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeMessageHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
