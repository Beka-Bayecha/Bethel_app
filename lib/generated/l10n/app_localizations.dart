import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_am.dart';
import 'app_localizations_en.dart';
import 'app_localizations_om.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('am'),
    Locale('en'),
    Locale('om'),
  ];

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @bible.
  ///
  /// In en, this message translates to:
  /// **'Bible'**
  String get bible;

  /// No description provided for @prayer.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayer;

  /// No description provided for @worship.
  ///
  /// In en, this message translates to:
  /// **'Worship'**
  String get worship;

  /// No description provided for @community.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get community;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'A Place to Grow in Christ'**
  String get tagline;

  /// No description provided for @verseOfDay.
  ///
  /// In en, this message translates to:
  /// **'Verse of the day'**
  String get verseOfDay;

  /// No description provided for @scriptureContentNotice.
  ///
  /// In en, this message translates to:
  /// **'A daily verse will appear when authorized Scripture text is configured.'**
  String get scriptureContentNotice;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueReading;

  /// No description provided for @reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get reading;

  /// No description provided for @yourPrayerRoom.
  ///
  /// In en, this message translates to:
  /// **'Your prayer room'**
  String get yourPrayerRoom;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @dailyDevotion.
  ///
  /// In en, this message translates to:
  /// **'Daily devotion'**
  String get dailyDevotion;

  /// No description provided for @devotionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Begin with reflection and prayer'**
  String get devotionSubtitle;

  /// No description provided for @spiritualRhythm.
  ///
  /// In en, this message translates to:
  /// **'Your spiritual rhythm'**
  String get spiritualRhythm;

  /// No description provided for @rhythmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your personal growth journey'**
  String get rhythmSubtitle;

  /// No description provided for @spiritualGrowth.
  ///
  /// In en, this message translates to:
  /// **'Spiritual Growth'**
  String get spiritualGrowth;

  /// No description provided for @growthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Grow at your own pace'**
  String get growthSubtitle;

  /// No description provided for @growthPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Your growth journal is private to your guest account. Changes stay on this device while cloud sync is unavailable.'**
  String get growthPrivacyNotice;

  /// No description provided for @todaysRhythms.
  ///
  /// In en, this message translates to:
  /// **'Today\'s rhythms'**
  String get todaysRhythms;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent activity'**
  String get recentActivity;

  /// No description provided for @noActivityRecorded.
  ///
  /// In en, this message translates to:
  /// **'You have not recorded any activities yet.'**
  String get noActivityRecorded;

  /// No description provided for @activitySummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'30-day activity summary'**
  String get activitySummaryTitle;

  /// No description provided for @activityDaysSummary.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{No activity logged in the past 30 days.} =1{You logged activity on 1 day in the past 30 days.} other{You logged activity on {days} days in the past 30 days.}}'**
  String activityDaysSummary(int days);

  /// No description provided for @readingPlanReferenceNotice.
  ///
  /// In en, this message translates to:
  /// **'Plans store passage references only; Bible text is not included.'**
  String get readingPlanReferenceNotice;

  /// No description provided for @addReadingPlan.
  ///
  /// In en, this message translates to:
  /// **'Add plan'**
  String get addReadingPlan;

  /// No description provided for @readingPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Plan name'**
  String get readingPlanTitle;

  /// No description provided for @passageReference.
  ///
  /// In en, this message translates to:
  /// **'Passage or reference'**
  String get passageReference;

  /// No description provided for @noReadingPlansYet.
  ///
  /// In en, this message translates to:
  /// **'Create a plan from passages you want to study.'**
  String get noReadingPlansYet;

  /// No description provided for @addReading.
  ///
  /// In en, this message translates to:
  /// **'Add reading'**
  String get addReading;

  /// No description provided for @scriptureReading.
  ///
  /// In en, this message translates to:
  /// **'Scripture reading'**
  String get scriptureReading;

  /// No description provided for @prayerTime.
  ///
  /// In en, this message translates to:
  /// **'Prayer'**
  String get prayerTime;

  /// No description provided for @learningTime.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get learningTime;

  /// No description provided for @personalGoals.
  ///
  /// In en, this message translates to:
  /// **'Personal goals'**
  String get personalGoals;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add goal'**
  String get addGoal;

  /// No description provided for @goalTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goalTitle;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @goalCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get goalCompleted;

  /// No description provided for @noGoalsYet.
  ///
  /// In en, this message translates to:
  /// **'Add a personal goal to begin.'**
  String get noGoalsYet;

  /// No description provided for @reflectionJournal.
  ///
  /// In en, this message translates to:
  /// **'Reflection journal'**
  String get reflectionJournal;

  /// No description provided for @addReflection.
  ///
  /// In en, this message translates to:
  /// **'Add reflection'**
  String get addReflection;

  /// No description provided for @writeReflection.
  ///
  /// In en, this message translates to:
  /// **'Write a reflection'**
  String get writeReflection;

  /// No description provided for @noReflectionsYet.
  ///
  /// In en, this message translates to:
  /// **'Your reflections will appear here.'**
  String get noReflectionsYet;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete this item?'**
  String get confirmDelete;

  /// No description provided for @growthLoadError.
  ///
  /// In en, this message translates to:
  /// **'Your growth data could not be loaded.'**
  String get growthLoadError;

  /// No description provided for @growthStorageError.
  ///
  /// In en, this message translates to:
  /// **'Your changes could not be saved. Please try again.'**
  String get growthStorageError;

  /// No description provided for @growthSyncPending.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device; cloud sync is pending.'**
  String get growthSyncPending;

  /// No description provided for @retrySync.
  ///
  /// In en, this message translates to:
  /// **'Retry sync'**
  String get retrySync;

  /// No description provided for @growthProgressNotice.
  ///
  /// In en, this message translates to:
  /// **'These notes reflect what you choose to record; they are not a score or measure of spiritual maturity.'**
  String get growthProgressNotice;

  /// No description provided for @bibleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read and study'**
  String get bibleSubtitle;

  /// No description provided for @prayerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A quiet, private room'**
  String get prayerSubtitle;

  /// No description provided for @worshipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare your heart'**
  String get worshipSubtitle;

  /// No description provided for @communitySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect with care'**
  String get communitySubtitle;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @amharicSection.
  ///
  /// In en, this message translates to:
  /// **'አማርኛ · Amharic'**
  String get amharicSection;

  /// No description provided for @privateByDefault.
  ///
  /// In en, this message translates to:
  /// **'Private by default'**
  String get privateByDefault;

  /// No description provided for @prayerPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Prayer entries stay private unless you explicitly choose to share them.'**
  String get prayerPrivacyNotice;

  /// No description provided for @prayerJournal.
  ///
  /// In en, this message translates to:
  /// **'Prayer journal'**
  String get prayerJournal;

  /// No description provided for @guestEntriesLocal.
  ///
  /// In en, this message translates to:
  /// **'Guest entries are stored on this device'**
  String get guestEntriesLocal;

  /// No description provided for @prayerReminders.
  ///
  /// In en, this message translates to:
  /// **'Prayer reminders'**
  String get prayerReminders;

  /// No description provided for @remindersSetupNotice.
  ///
  /// In en, this message translates to:
  /// **'Reminder scheduling is not configured yet.'**
  String get remindersSetupNotice;

  /// No description provided for @worshipSetupNotice.
  ///
  /// In en, this message translates to:
  /// **'Worship will connect authorized music and media.'**
  String get worshipSetupNotice;

  /// No description provided for @communitySetupNotice.
  ///
  /// In en, this message translates to:
  /// **'Community features require authentication and moderation policies.'**
  String get communitySetupNotice;

  /// No description provided for @exploreWord.
  ///
  /// In en, this message translates to:
  /// **'Explore the Word of God'**
  String get exploreWord;

  /// No description provided for @chooseTranslationDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred Bible translation and begin your journey through Scripture.'**
  String get chooseTranslationDescription;

  /// No description provided for @browseTranslations.
  ///
  /// In en, this message translates to:
  /// **'Browse Bible Translations'**
  String get browseTranslations;

  /// No description provided for @searchScripture.
  ///
  /// In en, this message translates to:
  /// **'Search Scripture'**
  String get searchScripture;

  /// No description provided for @searchSetupNotice.
  ///
  /// In en, this message translates to:
  /// **'Search will be available after Bible reading is configured.'**
  String get searchSetupNotice;

  /// No description provided for @studyToolsNotice.
  ///
  /// In en, this message translates to:
  /// **'Keep your personal study tools organized.'**
  String get studyToolsNotice;

  /// No description provided for @chooseBible.
  ///
  /// In en, this message translates to:
  /// **'Choose a Bible'**
  String get chooseBible;

  /// No description provided for @unableLoadTranslations.
  ///
  /// In en, this message translates to:
  /// **'Unable to load translations'**
  String get unableLoadTranslations;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @yourBibles.
  ///
  /// In en, this message translates to:
  /// **'Your Bibles'**
  String get yourBibles;

  /// No description provided for @moreLanguages.
  ///
  /// In en, this message translates to:
  /// **'More Languages'**
  String get moreLanguages;

  /// No description provided for @kjvNotFound.
  ///
  /// In en, this message translates to:
  /// **'KJV was not found in the available catalog.'**
  String get kjvNotFound;

  /// No description provided for @amharicNotFound.
  ///
  /// In en, this message translates to:
  /// **'አዲሱ መደበኛ ትርጉም was not found in the available catalog.'**
  String get amharicNotFound;

  /// No description provided for @oromoNotFound.
  ///
  /// In en, this message translates to:
  /// **'Hiika Afaan Oromoo was not found in the available catalog.'**
  String get oromoNotFound;

  /// No description provided for @bibleTranslationAm2000.
  ///
  /// In en, this message translates to:
  /// **'Amharic — am2000 dataset'**
  String get bibleTranslationAm2000;

  /// No description provided for @bibleTranslationAm1954.
  ///
  /// In en, this message translates to:
  /// **'Amharic — am1954 dataset'**
  String get bibleTranslationAm1954;

  /// No description provided for @bibleTranslationOromiffa.
  ///
  /// In en, this message translates to:
  /// **'Afaan Oromo — oromiffa dataset'**
  String get bibleTranslationOromiffa;

  /// No description provided for @bibleKjvUnavailable.
  ///
  /// In en, this message translates to:
  /// **'English KJV data is not included. It will appear only when authorized content is available.'**
  String get bibleKjvUnavailable;

  /// No description provided for @bibleLoadError.
  ///
  /// In en, this message translates to:
  /// **'Bible content could not be loaded.'**
  String get bibleLoadError;

  /// No description provided for @noBibleSavedVerses.
  ///
  /// In en, this message translates to:
  /// **'You have not saved any Bible verses yet.'**
  String get noBibleSavedVerses;

  /// No description provided for @removeAnnotation.
  ///
  /// In en, this message translates to:
  /// **'Remove saved verse data'**
  String get removeAnnotation;

  /// No description provided for @bookSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search books'**
  String get bookSearchHint;

  /// No description provided for @noBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No matching books found.'**
  String get noBooksFound;

  /// No description provided for @chapters.
  ///
  /// In en, this message translates to:
  /// **'chapters'**
  String get chapters;

  /// No description provided for @allBooks.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allBooks;

  /// No description provided for @oldTestament.
  ///
  /// In en, this message translates to:
  /// **'Old Testament'**
  String get oldTestament;

  /// No description provided for @newTestament.
  ///
  /// In en, this message translates to:
  /// **'New Testament'**
  String get newTestament;

  /// No description provided for @selectChapter.
  ///
  /// In en, this message translates to:
  /// **'Select a chapter'**
  String get selectChapter;

  /// No description provided for @chapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get chapter;

  /// No description provided for @previousChapter.
  ///
  /// In en, this message translates to:
  /// **'Previous chapter'**
  String get previousChapter;

  /// No description provided for @nextChapter.
  ///
  /// In en, this message translates to:
  /// **'Next chapter'**
  String get nextChapter;

  /// No description provided for @searchBible.
  ///
  /// In en, this message translates to:
  /// **'Search the Bible'**
  String get searchBible;

  /// No description provided for @searchBibleHint.
  ///
  /// In en, this message translates to:
  /// **'Search words in this translation'**
  String get searchBibleHint;

  /// No description provided for @searchBibleNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching verses found.'**
  String get searchBibleNoResults;

  /// No description provided for @searchBibleError.
  ///
  /// In en, this message translates to:
  /// **'The Bible search could not be completed.'**
  String get searchBibleError;

  /// No description provided for @searchingBible.
  ///
  /// In en, this message translates to:
  /// **'Searching this translation…'**
  String get searchingBible;

  /// No description provided for @readingSettings.
  ///
  /// In en, this message translates to:
  /// **'Reading settings'**
  String get readingSettings;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get fontSize;

  /// No description provided for @lineSpacing.
  ///
  /// In en, this message translates to:
  /// **'Line spacing'**
  String get lineSpacing;

  /// No description provided for @verseActions.
  ///
  /// In en, this message translates to:
  /// **'Verse actions'**
  String get verseActions;

  /// No description provided for @bookmarkVerse.
  ///
  /// In en, this message translates to:
  /// **'Bookmark verse'**
  String get bookmarkVerse;

  /// No description provided for @removeVerseBookmark.
  ///
  /// In en, this message translates to:
  /// **'Remove bookmark'**
  String get removeVerseBookmark;

  /// No description provided for @highlightVerse.
  ///
  /// In en, this message translates to:
  /// **'Highlight verse'**
  String get highlightVerse;

  /// No description provided for @removeVerseHighlight.
  ///
  /// In en, this message translates to:
  /// **'Remove highlight'**
  String get removeVerseHighlight;

  /// No description provided for @personalVerseNote.
  ///
  /// In en, this message translates to:
  /// **'Personal note'**
  String get personalVerseNote;

  /// No description provided for @copyVerse.
  ///
  /// In en, this message translates to:
  /// **'Copy verse'**
  String get copyVerse;

  /// No description provided for @shareVerse.
  ///
  /// In en, this message translates to:
  /// **'Share verse'**
  String get shareVerse;

  /// No description provided for @saveNote.
  ///
  /// In en, this message translates to:
  /// **'Save note'**
  String get saveNote;

  /// No description provided for @verseCopied.
  ///
  /// In en, this message translates to:
  /// **'Verse copied'**
  String get verseCopied;

  /// No description provided for @noteSaved.
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get noteSaved;

  /// No description provided for @bibleSyncPending.
  ///
  /// In en, this message translates to:
  /// **'Saved on this device; Bible data sync is pending.'**
  String get bibleSyncPending;

  /// No description provided for @latestRead.
  ///
  /// In en, this message translates to:
  /// **'Continue reading'**
  String get latestRead;

  /// No description provided for @bibleMissingVerseText.
  ///
  /// In en, this message translates to:
  /// **'Some verse entries in this supplied dataset have no text and are omitted from this reading view.'**
  String get bibleMissingVerseText;

  /// No description provided for @bibleAssetsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Offline Bible files for {translation} are not included in this build. Add the licensed JSON files to assets/bible/{translation}/ and rebuild.'**
  String bibleAssetsUnavailable(String translation);

  /// No description provided for @unableLoadBooks.
  ///
  /// In en, this message translates to:
  /// **'Unable to load Bible books'**
  String get unableLoadBooks;

  /// No description provided for @noBooksAvailable.
  ///
  /// In en, this message translates to:
  /// **'No books available'**
  String get noBooksAvailable;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @systemTheme.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemTheme;

  /// No description provided for @lightTheme.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightTheme;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkTheme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @amharic.
  ///
  /// In en, this message translates to:
  /// **'አማርኛ'**
  String get amharic;

  /// No description provided for @afaanOromo.
  ///
  /// In en, this message translates to:
  /// **'Afaan Oromoo'**
  String get afaanOromo;

  /// No description provided for @dailyDevotionDescription.
  ///
  /// In en, this message translates to:
  /// **'Reflection, Scripture, application, and prayer'**
  String get dailyDevotionDescription;

  /// No description provided for @devotionScripture.
  ///
  /// In en, this message translates to:
  /// **'Scripture reference'**
  String get devotionScripture;

  /// No description provided for @devotionReflection.
  ///
  /// In en, this message translates to:
  /// **'Reflection'**
  String get devotionReflection;

  /// No description provided for @practicalApplication.
  ///
  /// In en, this message translates to:
  /// **'Practical application'**
  String get practicalApplication;

  /// No description provided for @reflectionQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions for reflection'**
  String get reflectionQuestions;

  /// No description provided for @yourReflection.
  ///
  /// In en, this message translates to:
  /// **'Your personal reflection'**
  String get yourReflection;

  /// No description provided for @saveReflection.
  ///
  /// In en, this message translates to:
  /// **'Save reflection'**
  String get saveReflection;

  /// No description provided for @reflectionSaved.
  ///
  /// In en, this message translates to:
  /// **'Reflection saved'**
  String get reflectionSaved;

  /// No description provided for @saveForLater.
  ///
  /// In en, this message translates to:
  /// **'Save for later'**
  String get saveForLater;

  /// No description provided for @savedForLater.
  ///
  /// In en, this message translates to:
  /// **'Saved for later'**
  String get savedForLater;

  /// No description provided for @removeSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove saved devotional'**
  String get removeSaved;

  /// No description provided for @noDevotionalAvailable.
  ///
  /// In en, this message translates to:
  /// **'No devotional has been published for this language yet.'**
  String get noDevotionalAvailable;

  /// No description provided for @bibleStudy.
  ///
  /// In en, this message translates to:
  /// **'Bible Study'**
  String get bibleStudy;

  /// No description provided for @bibleStudyDescription.
  ///
  /// In en, this message translates to:
  /// **'Guides and structured study'**
  String get bibleStudyDescription;

  /// No description provided for @christianLiving.
  ///
  /// In en, this message translates to:
  /// **'Christian Living'**
  String get christianLiving;

  /// No description provided for @christianLivingDescription.
  ///
  /// In en, this message translates to:
  /// **'Faith-centered habits and guidance'**
  String get christianLivingDescription;

  /// No description provided for @readingPlans.
  ///
  /// In en, this message translates to:
  /// **'Reading Plans'**
  String get readingPlans;

  /// No description provided for @readingPlansDescription.
  ///
  /// In en, this message translates to:
  /// **'Create and follow personal plans'**
  String get readingPlansDescription;

  /// No description provided for @churchEvents.
  ///
  /// In en, this message translates to:
  /// **'Church & Events'**
  String get churchEvents;

  /// No description provided for @churchEventsDescription.
  ///
  /// In en, this message translates to:
  /// **'Local events and community gatherings'**
  String get churchEventsDescription;

  /// No description provided for @bethelAi.
  ///
  /// In en, this message translates to:
  /// **'BETHEL AI'**
  String get bethelAi;

  /// No description provided for @aiDescription.
  ///
  /// In en, this message translates to:
  /// **'Requires an approved AI integration'**
  String get aiDescription;

  /// No description provided for @aiWelcome.
  ///
  /// In en, this message translates to:
  /// **'Ask about Scripture, faith, or Christian living.'**
  String get aiWelcome;

  /// No description provided for @aiDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'AI responses can be mistaken. Check Scripture and speak with a trusted pastor for personal guidance.'**
  String get aiDisclaimer;

  /// No description provided for @aiMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Write your question'**
  String get aiMessageHint;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessage;

  /// No description provided for @aiSetupRequired.
  ///
  /// In en, this message translates to:
  /// **'BETHEL AI is not configured on the server yet.'**
  String get aiSetupRequired;

  /// No description provided for @aiRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not get a response. Your question is still here to retry.'**
  String get aiRequestFailed;

  /// No description provided for @bookmarksNotes.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks & Notes'**
  String get bookmarksNotes;

  /// No description provided for @personalStudyTools.
  ///
  /// In en, this message translates to:
  /// **'Personal study tools'**
  String get personalStudyTools;

  /// No description provided for @noBookmarksOrNotes.
  ///
  /// In en, this message translates to:
  /// **'Saved devotionals and personal notes will appear here.'**
  String get noBookmarksOrNotes;

  /// No description provided for @churchesTab.
  ///
  /// In en, this message translates to:
  /// **'Churches'**
  String get churchesTab;

  /// No description provided for @eventsTab.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get eventsTab;

  /// No description provided for @searchChurchesByCity.
  ///
  /// In en, this message translates to:
  /// **'Search churches by city'**
  String get searchChurchesByCity;

  /// No description provided for @searchEvents.
  ///
  /// In en, this message translates to:
  /// **'Search events, churches, or cities'**
  String get searchEvents;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @noChurchesFound.
  ///
  /// In en, this message translates to:
  /// **'No published churches match this city yet.'**
  String get noChurchesFound;

  /// No description provided for @noEventsFound.
  ///
  /// In en, this message translates to:
  /// **'No upcoming events are available yet.'**
  String get noEventsFound;

  /// No description provided for @noLearningContent.
  ///
  /// In en, this message translates to:
  /// **'No lessons have been published here yet.'**
  String get noLearningContent;

  /// No description provided for @lessonNotFound.
  ///
  /// In en, this message translates to:
  /// **'This lesson is unavailable.'**
  String get lessonNotFound;

  /// No description provided for @studyNotes.
  ///
  /// In en, this message translates to:
  /// **'Your study notes'**
  String get studyNotes;

  /// No description provided for @saveStudyNotes.
  ///
  /// In en, this message translates to:
  /// **'Save notes'**
  String get saveStudyNotes;

  /// No description provided for @studyNotesSaved.
  ///
  /// In en, this message translates to:
  /// **'Notes saved'**
  String get studyNotesSaved;

  /// No description provided for @lessonCompleted.
  ///
  /// In en, this message translates to:
  /// **'Lesson completed'**
  String get lessonCompleted;

  /// No description provided for @markLessonComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark lesson complete'**
  String get markLessonComplete;

  /// No description provided for @guestMode.
  ///
  /// In en, this message translates to:
  /// **'Guest mode'**
  String get guestMode;

  /// No description provided for @guestDescription.
  ///
  /// In en, this message translates to:
  /// **'Guest data uses an anonymous session. Keep this app installed to retain access to synced records; appearance and language settings stay on this device.'**
  String get guestDescription;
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
      <String>['am', 'en', 'om'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'am':
      return AppLocalizationsAm();
    case 'en':
      return AppLocalizationsEn();
    case 'om':
      return AppLocalizationsOm();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
