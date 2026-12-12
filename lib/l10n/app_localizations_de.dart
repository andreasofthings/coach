// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get menuPlaceholder => 'Menü-Platzhalter';

  @override
  String get appTitle => 'Coach';

  @override
  String coachLevel(num level) {
    return 'COACH LEVEL $level';
  }

  @override
  String get profile => 'Profil';

  @override
  String get favorites => 'Favoriten';

  @override
  String get contacts => 'Kontakte';

  @override
  String get chat => 'Chat';

  @override
  String get donate => 'Spenden';

  @override
  String get logout => 'Abmelden';

  @override
  String buildVersion(String buildNumber) {
    return 'Build: $buildNumber';
  }

  @override
  String get homeLabel => 'Startseite';

  @override
  String get libraryLabel => 'Bibliothek';

  @override
  String get workshopLabel => 'Workshop';

  @override
  String get menuLabel => 'Menü';

  @override
  String get readyToInnovate => 'Bereit für Innovationen?';

  @override
  String get homeSubtitle =>
      'Greifen Sie auf Ihre kreativen Workshops, Vorlagen und Moderationsleitfäden zu, um die nächste große Idee zu zünden.';

  @override
  String get startSession => 'Sitzung starten';

  @override
  String get submitIdea => 'Idee einreichen';

  @override
  String get readyToCoach => 'Bereit zum Coachen?';

  @override
  String get loginSubtitle =>
      'Beginnen Sie hier mit der Planung Ihres nächsten Workshops.';

  @override
  String get login => 'Anmelden';

  @override
  String get madeWithLove => 'hergestellt mit ❤️ in München von ';

  @override
  String loginFailed(String error) {
    return 'Anmeldung fehlgeschlagen: $error';
  }

  @override
  String get filters => 'Filter';

  @override
  String get resetAll => 'Alle zurücksetzen';

  @override
  String get methodType => 'Methodentyp';

  @override
  String get participants => 'Teilnehmer';

  @override
  String get durationMin => 'Dauer (Min.)';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get sortAlphabeticalAsc => 'Alphabetisch (A-Z)';

  @override
  String get sortAlphabeticalDesc => 'Alphabetisch (Z-A)';

  @override
  String get sortLatest => 'Neueste';

  @override
  String get sortOldest => 'Älteste';

  @override
  String get applyFilters => 'Filter anwenden';

  @override
  String get favoriteHeader => 'FAVORITEN';

  @override
  String get libraryHeader => 'BIBLIOTHEK';

  @override
  String get methodsHeader => 'METHODEN';

  @override
  String get methodToolkitHeader => 'METHODEN-TOOLKIT';

  @override
  String get searchMethodsHint => 'Methoden suchen...';

  @override
  String get categoryAll => 'Alle';

  @override
  String get noFavoritesYet => 'Noch keine Favoriten';

  @override
  String get noMethodsFound => 'Keine Methoden gefunden.';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get sortDateNewest => 'Datum: Neueste';

  @override
  String get sortDateOldest => 'Datum: Älteste';

  @override
  String get status => 'Status';

  @override
  String get locationMode => 'Standortmodus';

  @override
  String get apply => 'Anwenden';

  @override
  String get createWorkshop => 'Workshop erstellen';

  @override
  String get title => 'Titel';

  @override
  String get workshopType => 'Workshop-Typ';

  @override
  String dateLabel(String date) {
    return 'Datum: $date';
  }

  @override
  String get duration => 'Dauer';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get create => 'Erstellen';

  @override
  String get workshopPlanner => 'Workshop-Planer';

  @override
  String get workshopPlannerSubtitle =>
      'Verwalten und verfolgen Sie Ihre kommenden Sitzungen.';

  @override
  String get searchSessionsHint => 'Sitzungen suchen...';

  @override
  String get allWorkshops => 'Alle Workshops';

  @override
  String get upcoming => 'Kommende';

  @override
  String get past => 'Vergangene';

  @override
  String get deleteWorkshop => 'Workshop löschen';

  @override
  String get deleteWorkshopConfirm =>
      'Sind Sie sicher, dass Sie diesen Workshop löschen möchten?';

  @override
  String get delete => 'Löschen';

  @override
  String get viewOutcomes => 'Ergebnisse anzeigen';

  @override
  String get organizeSessionsSubtitle =>
      'Organisieren Sie Ihre Sitzungen ganz einfach.';

  @override
  String get organizeSessionsDetail =>
      'Wählen Sie einen Workshop aus, um die vollständige Teilnehmeranalyse und Materialien anzuzeigen.';

  @override
  String participantsCount(num count) {
    return '$count Teilnehmer';
  }

  @override
  String get workshopDetails => 'Workshop-Details';

  @override
  String get participantsHeader => 'TEILNEHMER';

  @override
  String get noParticipantsYet => 'Noch keine Teilnehmer hinzugefügt.';

  @override
  String get sessionsHeader => 'SITZUNGEN';

  @override
  String get noSessionsYet => 'Noch keine Sitzungen geplant.';

  @override
  String get addParticipant => 'Teilnehmer hinzufügen';

  @override
  String get searchContactsHint => 'Bestehende Kontakte suchen...';

  @override
  String get firstName => 'Vorname';

  @override
  String get lastName => 'Nachname';

  @override
  String get email => 'E-Mail';

  @override
  String get add => 'Hinzufügen';

  @override
  String get addSession => 'Sitzung hinzufügen';

  @override
  String get durationMinLabel => 'Dauer (Min.)';

  @override
  String minutesLabel(num minutes) {
    return '$minutes Min.';
  }

  @override
  String get methodDetails => 'Methoden-Details';

  @override
  String minutesCapsLabel(num minutes) {
    return '$minutes MINUTEN';
  }

  @override
  String get methodInput => 'METHODEN-INPUT';

  @override
  String get methodOutput => 'METHODEN-OUTPUT';

  @override
  String get theWhyBenefit => 'DAS „WARUM“ / DER VORTEIL';

  @override
  String get theHowProcess => 'DAS „WIE“ / DER PROZESS';

  @override
  String get proTip => 'PROFI-TIPP:';

  @override
  String get crazyEightsProTipDesc =>
      'Bleiben Sie ruhig. Dies ist eine individuelle Übung, um Gruppendenken zu verhindern und vielfältige Perspektiven zu gewährleisten.';

  @override
  String get paperSharpies => 'Papier & Marker';

  @override
  String get oneToEightParticipants => '1-8 Teilnehmer';

  @override
  String get timer => 'Timer';

  @override
  String get eightRoughSketches => '8 grobe Skizzen';

  @override
  String get diverseIdeas => 'Vielfältige Ideen';

  @override
  String get nextStepFocus => 'Fokus auf den nächsten Schritt';

  @override
  String get step1Title => 'Papier vorbereiten';

  @override
  String get step1Desc =>
      'Falten Sie ein leeres A4-Blatt in 8 Abschnitte. Dadurch entsteht ein Raster für Ihre Skizzen.';

  @override
  String get step2Title => 'Uhr stellen';

  @override
  String get step2Desc =>
      'Stellen Sie einen Timer auf insgesamt 8 Minuten ein. Sie haben genau 60 Sekunden pro Abschnitt.';

  @override
  String get step3Title => 'Schnell skizzieren';

  @override
  String get step3Desc =>
      'Skizzieren Sie eine Idee pro Abschnitt. Machen Sie sich keine Sorgen um die Qualität; konzentrieren Sie sich auf das Kernkonzept und die Quantität.';

  @override
  String get step4Title => 'Überprüfen & Auswählen';

  @override
  String get step4Desc =>
      'Sobald die 8 Minuten um sind, teilen Sie Ihre Ideen mit der Gruppe und stimmen Sie über die stärksten Konzepte ab.';

  @override
  String get contactsSyncedSuccessfully =>
      'Kontakte erfolgreich synchronisiert';

  @override
  String get syncFailed => 'Synchronisierung fehlgeschlagen';

  @override
  String get connectGoogleAccount => 'Google-Konto verbinden';

  @override
  String get googleConnectDesc =>
      'Um Ihre Kontakte zu synchronisieren, müssen Sie den Zugriff auf Ihr Google-Konto in Ihrem Browser autorisieren.';

  @override
  String get authorize => 'Autorisieren';

  @override
  String get profileNotFound => 'Profil nicht gefunden';

  @override
  String get personalInformation => 'PERSÖNLICHE INFORMATIONEN';

  @override
  String get language => 'Sprache';

  @override
  String get english => 'Englisch';

  @override
  String get german => 'Deutsch';

  @override
  String get country => 'Land';

  @override
  String get selectCountry => 'Land auswählen';

  @override
  String get dateOfBirth => 'Geburtsdatum';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String get workshopPreferences => 'WORKSHOP-EINSTELLUNGEN';

  @override
  String get defaultSetting => 'Standardeinstellung';

  @override
  String get onSite => 'Vor Ort';

  @override
  String get hybrid => 'Hybrid';

  @override
  String get virtual => 'Virtuell';

  @override
  String get defaultLengthMin => 'Standarddauer (Min.)';

  @override
  String get defaultGroupSize => 'Standardgruppengröße';

  @override
  String get confidenceLevel => 'Vertrauensniveau';

  @override
  String get visualPreferences => 'VISUELLE EINSTELLUNGEN';

  @override
  String get themeColor => 'Designfarbe';

  @override
  String get profileIcon => 'Profilsymbol';

  @override
  String get integrations => 'INTEGRATIONEN';

  @override
  String get googleContacts => 'Google-Kontakte';

  @override
  String get connectedTapToManage => 'Verbunden • Tippen zum Verwalten';

  @override
  String get notConnected => 'Nicht verbunden';

  @override
  String get connect => 'Verbinden';

  @override
  String get syncContactsTooltip => 'Kontakte synchronisieren';

  @override
  String get refreshStatusTooltip => 'Status aktualisieren';

  @override
  String get activity => 'AKTIVITÄT';

  @override
  String get favoriteMethods => 'Favoriten-Methoden';

  @override
  String get selectThemeColor => 'Designfarbe auswählen';

  @override
  String get selectProfileIcon => 'Profilsymbol auswählen';

  @override
  String get searchContactsHint2 => 'Kontakte suchen...';

  @override
  String get noContactsFound => 'Keine Kontakte gefunden';

  @override
  String get addToWorkshopTooltip => 'Zum Workshop hinzufügen';

  @override
  String get editContactTooltip => 'Kontakt bearbeiten';

  @override
  String get deleteContactTooltip => 'Kontakt löschen';

  @override
  String get deleteContactTitle => 'Kontakt löschen';

  @override
  String deleteContactConfirm(String name) {
    return 'Sind Sie sicher, dass Sie $name löschen möchten?';
  }

  @override
  String get failedToSyncContacts =>
      'Synchronisierung der Kontakte fehlgeschlagen';

  @override
  String get addContactTitle => 'Kontakt hinzufügen';

  @override
  String get editContactTitle => 'Kontakt bearbeiten';

  @override
  String get save => 'Speichern';

  @override
  String addContactToWorkshopTitle(String name) {
    return '$name zum Workshop hinzufügen';
  }

  @override
  String get noPlannedWorkshops => 'Keine geplanten Workshops gefunden.';

  @override
  String contactAddedToWorkshop(String contactName, String workshopTitle) {
    return '$contactName zu $workshopTitle hinzugefügt';
  }

  @override
  String get failedToAddParticipant =>
      'Teilnehmer konnte nicht hinzugefügt werden';

  @override
  String get saunaChatTitle => 'Sauna-Chat';

  @override
  String get connectingToSauna => 'Verbindung zu #sauna wird hergestellt...';

  @override
  String errorLoadingTimeline(String error) {
    return 'Fehler beim Laden des Verlaufs: $error';
  }

  @override
  String get noMessagesYet => 'Noch keine Nachrichten';

  @override
  String get typeMessageHint => 'Nachricht eingeben...';
}
