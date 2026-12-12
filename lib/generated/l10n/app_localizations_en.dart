// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get home => 'Home';

  @override
  String get bible => 'Bible';

  @override
  String get prayer => 'Prayer';

  @override
  String get worship => 'Worship';

  @override
  String get community => 'Community';

  @override
  String get more => 'More';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get tagline => 'A Place to Grow in Christ';

  @override
  String get verseOfDay => 'Verse of the day';

  @override
  String get scriptureContentNotice =>
      'A daily verse will appear when authorized Scripture text is configured.';

  @override
  String get continueReading => 'Continue';

  @override
  String get reading => 'Reading';

  @override
  String get yourPrayerRoom => 'Your prayer room';

  @override
  String get today => 'Today';

  @override
  String get dailyDevotion => 'Daily devotion';

  @override
  String get devotionSubtitle => 'Begin with reflection and prayer';

  @override
  String get spiritualRhythm => 'Your spiritual rhythm';

  @override
  String get rhythmSubtitle => 'Your personal growth journey';

  @override
  String get spiritualGrowth => 'Spiritual Growth';

  @override
  String get growthSubtitle => 'Grow at your own pace';

  @override
  String get growthPrivacyNotice =>
      'Your growth journal is private to your guest account. Changes stay on this device while cloud sync is unavailable.';

  @override
  String get todaysRhythms => 'Today\'s rhythms';

  @override
  String get recentActivity => 'Recent activity';

  @override
  String get noActivityRecorded => 'You have not recorded any activities yet.';

  @override
  String get activitySummaryTitle => '30-day activity summary';

  @override
  String activityDaysSummary(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'You logged activity on $days days in the past 30 days.',
      one: 'You logged activity on 1 day in the past 30 days.',
      zero: 'No activity logged in the past 30 days.',
    );
    return '$_temp0';
  }

  @override
  String get readingPlanReferenceNotice =>
      'Plans store passage references only; Bible text is not included.';

  @override
  String get addReadingPlan => 'Add plan';

  @override
  String get readingPlanTitle => 'Plan name';

  @override
  String get passageReference => 'Passage or reference';

  @override
  String get noReadingPlansYet =>
      'Create a plan from passages you want to study.';

  @override
  String get addReading => 'Add reading';

  @override
  String get scriptureReading => 'Scripture reading';

  @override
  String get prayerTime => 'Prayer';

  @override
  String get learningTime => 'Learning';

  @override
  String get personalGoals => 'Personal goals';

  @override
  String get addGoal => 'Add goal';

  @override
  String get goalTitle => 'Goal';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get goalCompleted => 'Completed';

  @override
  String get noGoalsYet => 'Add a personal goal to begin.';

  @override
  String get reflectionJournal => 'Reflection journal';

  @override
  String get addReflection => 'Add reflection';

  @override
  String get writeReflection => 'Write a reflection';

  @override
  String get noReflectionsYet => 'Your reflections will appear here.';

  @override
  String get delete => 'Delete';

  @override
  String get confirmDelete => 'Delete this item?';

  @override
  String get growthLoadError => 'Your growth data could not be loaded.';

  @override
  String get growthStorageError =>
      'Your changes could not be saved. Please try again.';

  @override
  String get growthSyncPending =>
      'Saved on this device; cloud sync is pending.';

  @override
  String get retrySync => 'Retry sync';

  @override
  String get growthProgressNotice =>
      'These notes reflect what you choose to record; they are not a score or measure of spiritual maturity.';

  @override
  String get bibleSubtitle => 'Read and study';

  @override
  String get prayerSubtitle => 'A quiet, private room';

  @override
  String get worshipSubtitle => 'Prepare your heart';

  @override
  String get communitySubtitle => 'Connect with care';

  @override
  String get back => 'Back';

  @override
  String get amharicSection => 'አማርኛ · Amharic';

  @override
  String get privateByDefault => 'Private by default';

  @override
  String get prayerPrivacyNotice =>
      'Prayer entries stay private unless you explicitly choose to share them.';

  @override
  String get prayerJournal => 'Prayer journal';

  @override
  String get guestEntriesLocal => 'Guest entries are stored on this device';

  @override
  String get prayerReminders => 'Prayer reminders';

  @override
  String get remindersSetupNotice =>
      'Reminder scheduling is not configured yet.';

  @override
  String get worshipSetupNotice =>
      'Worship will connect authorized music and media.';

  @override
  String get communitySetupNotice =>
      'Community features require authentication and moderation policies.';

  @override
  String get exploreWord => 'Explore the Word of God';

  @override
  String get chooseTranslationDescription =>
      'Choose your preferred Bible translation and begin your journey through Scripture.';

  @override
  String get browseTranslations => 'Browse Bible Translations';

  @override
  String get searchScripture => 'Search Scripture';

  @override
  String get searchSetupNotice =>
      'Search will be available after Bible reading is configured.';

  @override
  String get studyToolsNotice => 'Keep your personal study tools organized.';

  @override
  String get chooseBible => 'Choose a Bible';

  @override
  String get unableLoadTranslations => 'Unable to load translations';

  @override
  String get tryAgain => 'Try again';

  @override
  String get yourBibles => 'Your Bibles';

  @override
  String get moreLanguages => 'More Languages';

  @override
  String get kjvNotFound => 'KJV was not found in the available catalog.';

  @override
  String get amharicNotFound =>
      'አዲሱ መደበኛ ትርጉም was not found in the available catalog.';

  @override
  String get oromoNotFound =>
      'Hiika Afaan Oromoo was not found in the available catalog.';

  @override
  String get bibleTranslationAm2000 => 'Amharic — am2000 dataset';

  @override
  String get bibleTranslationAm1954 => 'Amharic — am1954 dataset';

  @override
  String get bibleTranslationOromiffa => 'Afaan Oromo — oromiffa dataset';

  @override
  String get bibleKjvUnavailable =>
      'English KJV data is not included. It will appear only when authorized content is available.';

  @override
  String get bibleLoadError => 'Bible content could not be loaded.';

  @override
  String get noBibleSavedVerses => 'You have not saved any Bible verses yet.';

  @override
  String get removeAnnotation => 'Remove saved verse data';

  @override
  String get bookSearchHint => 'Search books';

  @override
  String get noBooksFound => 'No matching books found.';

  @override
  String get chapters => 'chapters';

  @override
  String get allBooks => 'All';

  @override
  String get oldTestament => 'Old Testament';

  @override
  String get newTestament => 'New Testament';

  @override
  String get selectChapter => 'Select a chapter';

  @override
  String get chapter => 'Chapter';

  @override
  String get previousChapter => 'Previous chapter';

  @override
  String get nextChapter => 'Next chapter';

  @override
  String get searchBible => 'Search the Bible';

  @override
  String get searchBibleHint => 'Search words in this translation';

  @override
  String get searchBibleNoResults => 'No matching verses found.';

  @override
  String get searchBibleError => 'The Bible search could not be completed.';

  @override
  String get searchingBible => 'Searching this translation…';

  @override
  String get readingSettings => 'Reading settings';

  @override
  String get fontSize => 'Text size';

  @override
  String get lineSpacing => 'Line spacing';

  @override
  String get verseActions => 'Verse actions';

  @override
  String get bookmarkVerse => 'Bookmark verse';

  @override
  String get removeVerseBookmark => 'Remove bookmark';

  @override
  String get highlightVerse => 'Highlight verse';

  @override
  String get removeVerseHighlight => 'Remove highlight';

  @override
  String get personalVerseNote => 'Personal note';

  @override
  String get copyVerse => 'Copy verse';

  @override
  String get shareVerse => 'Share verse';

  @override
  String get saveNote => 'Save note';

  @override
  String get verseCopied => 'Verse copied';

  @override
  String get noteSaved => 'Note saved';

  @override
  String get bibleSyncPending =>
      'Saved on this device; Bible data sync is pending.';

  @override
  String get latestRead => 'Continue reading';

  @override
  String get bibleMissingVerseText =>
      'Some verse entries in this supplied dataset have no text and are omitted from this reading view.';

  @override
  String bibleAssetsUnavailable(String translation) {
    return 'Offline Bible files for $translation are not included in this build. Add the licensed JSON files to assets/bible/$translation/ and rebuild.';
  }

  @override
  String get unableLoadBooks => 'Unable to load Bible books';

  @override
  String get noBooksAvailable => 'No books available';

  @override
  String get appearance => 'Appearance';

  @override
  String get systemTheme => 'System';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get systemDefault => 'System default';

  @override
  String get english => 'English';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get afaanOromo => 'Afaan Oromoo';

  @override
  String get dailyDevotionDescription =>
      'Reflection, Scripture, application, and prayer';

  @override
  String get devotionScripture => 'Scripture reference';

  @override
  String get devotionReflection => 'Reflection';

  @override
  String get practicalApplication => 'Practical application';

  @override
  String get reflectionQuestions => 'Questions for reflection';

  @override
  String get yourReflection => 'Your personal reflection';

  @override
  String get saveReflection => 'Save reflection';

  @override
  String get reflectionSaved => 'Reflection saved';

  @override
  String get saveForLater => 'Save for later';

  @override
  String get savedForLater => 'Saved for later';

  @override
  String get removeSaved => 'Remove saved devotional';

  @override
  String get noDevotionalAvailable =>
      'No devotional has been published for this language yet.';

  @override
  String get bibleStudy => 'Bible Study';

  @override
  String get bibleStudyDescription => 'Guides and structured study';

  @override
  String get christianLiving => 'Christian Living';

  @override
  String get christianLivingDescription => 'Faith-centered habits and guidance';

  @override
  String get readingPlans => 'Reading Plans';

  @override
  String get readingPlansDescription => 'Create and follow personal plans';

  @override
  String get churchEvents => 'Church & Events';

  @override
  String get churchEventsDescription => 'Local events and community gatherings';

  @override
  String get bethelAi => 'BETHEL AI';

  @override
  String get aiDescription => 'Requires an approved AI integration';

  @override
  String get aiWelcome => 'Ask about Scripture, faith, or Christian living.';

  @override
  String get aiDisclaimer =>
      'AI responses can be mistaken. Check Scripture and speak with a trusted pastor for personal guidance.';

  @override
  String get aiMessageHint => 'Write your question';

  @override
  String get sendMessage => 'Send message';

  @override
  String get aiSetupRequired =>
      'BETHEL AI is not configured on the server yet.';

  @override
  String get aiRequestFailed =>
      'Could not get a response. Your question is still here to retry.';

  @override
  String get bookmarksNotes => 'Bookmarks & Notes';

  @override
  String get personalStudyTools => 'Personal study tools';

  @override
  String get noBookmarksOrNotes =>
      'Saved devotionals and personal notes will appear here.';

  @override
  String get churchesTab => 'Churches';

  @override
  String get eventsTab => 'Events';

  @override
  String get searchChurchesByCity => 'Search churches by city';

  @override
  String get searchEvents => 'Search events, churches, or cities';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get noChurchesFound => 'No published churches match this city yet.';

  @override
  String get noEventsFound => 'No upcoming events are available yet.';

  @override
  String get noLearningContent => 'No lessons have been published here yet.';

  @override
  String get lessonNotFound => 'This lesson is unavailable.';

  @override
  String get studyNotes => 'Your study notes';

  @override
  String get saveStudyNotes => 'Save notes';

  @override
  String get studyNotesSaved => 'Notes saved';

  @override
  String get lessonCompleted => 'Lesson completed';

  @override
  String get markLessonComplete => 'Mark lesson complete';

  @override
  String get guestMode => 'Guest mode';

  @override
  String get guestDescription =>
      'Guest data uses an anonymous session. Keep this app installed to retain access to synced records; appearance and language settings stay on this device.';
}
