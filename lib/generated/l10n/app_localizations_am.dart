// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Amharic (`am`).
class AppLocalizationsAm extends AppLocalizations {
  AppLocalizationsAm([String locale = 'am']) : super(locale);

  @override
  String get home => 'መነሻ';

  @override
  String get bible => 'መጽሐፍ ቅዱስ';

  @override
  String get prayer => 'ጸሎት';

  @override
  String get worship => 'አምልኮ';

  @override
  String get community => 'ማኅበረሰብ';

  @override
  String get more => 'ተጨማሪ';

  @override
  String get goodMorning => 'እንደምን አደሩ';

  @override
  String get tagline => 'በክርስቶስ ለማደግ የተዘጋጀ ቦታ';

  @override
  String get verseOfDay => 'የዕለቱ ጥቅስ';

  @override
  String get scriptureContentNotice =>
      'የተፈቀደ የመጽሐፍ ቅዱስ ጽሑፍ ሲዘጋጅ የዕለቱ ጥቅስ ይታያል።';

  @override
  String get continueReading => 'ቀጥል';

  @override
  String get reading => 'ንባብ';

  @override
  String get yourPrayerRoom => 'የጸሎት ክፍልዎ';

  @override
  String get today => 'ዛሬ';

  @override
  String get dailyDevotion => 'የዕለት አምልኮ';

  @override
  String get devotionSubtitle => 'በማሰላሰልና በጸሎት ይጀምሩ';

  @override
  String get spiritualRhythm => 'የመንፈሳዊ እድገትዎ';

  @override
  String get rhythmSubtitle => 'የግል የእድገት ጉዞዎ';

  @override
  String get spiritualGrowth => 'መንፈሳዊ እድገት';

  @override
  String get growthSubtitle => 'በራስዎ ፍጥነት ያድጉ';

  @override
  String get growthPrivacyNotice =>
      'የእድገት ማስታወሻዎ ለእንግዳ መለያዎ የግል ነው። ደመና ማመሳሰል ካልተቻለ ለውጦቹ በዚህ መሣሪያ ላይ ይቆያሉ።';

  @override
  String get todaysRhythms => 'የዛሬ መንፈሳዊ ልምዶች';

  @override
  String get recentActivity => 'የቅርብ ጊዜ እንቅስቃሴ';

  @override
  String get noActivityRecorded => 'እስካሁን ምንም እንቅስቃሴ አልመዘገቡም።';

  @override
  String get activitySummaryTitle => 'የ30 ቀናት እንቅስቃሴ ማጠቃለያ';

  @override
  String activityDaysSummary(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ባለፉት 30 ቀናት በ$days ቀናት እንቅስቃሴ መዝግበዋል።',
      one: 'ባለፉት 30 ቀናት በ1 ቀን እንቅስቃሴ መዝግበዋል።',
      zero: 'ባለፉት 30 ቀናት ምንም እንቅስቃሴ አልተመዘገበም።',
    );
    return '$_temp0';
  }

  @override
  String get readingPlanReferenceNotice =>
      'ዕቅዶች የመጽሐፍ ቅዱስ ምዕራፍ ማጣቀሻዎችን ብቻ ይይዛሉ፤ የቅዱስ ቃሉ ጽሑፍ አይካተትም።';

  @override
  String get addReadingPlan => 'ዕቅድ ጨምር';

  @override
  String get readingPlanTitle => 'የዕቅዱ ስም';

  @override
  String get passageReference => 'የቅዱስ ቃል ምዕራፍ ማጣቀሻ';

  @override
  String get noReadingPlansYet => 'ለማጥናት ከሚፈልጉት ምዕራፎች ዕቅድ ይፍጠሩ።';

  @override
  String get addReading => 'ንባብ ጨምር';

  @override
  String get scriptureReading => 'ቅዱስ ቃል ማንበብ';

  @override
  String get prayerTime => 'ጸሎት';

  @override
  String get learningTime => 'ትምህርት';

  @override
  String get personalGoals => 'የግል ግቦች';

  @override
  String get addGoal => 'ግብ ጨምር';

  @override
  String get goalTitle => 'ግብ';

  @override
  String get save => 'አስቀምጥ';

  @override
  String get cancel => 'ሰርዝ';

  @override
  String get goalCompleted => 'ተጠናቋል';

  @override
  String get noGoalsYet => 'ለመጀመር የግል ግብ ይጨምሩ።';

  @override
  String get reflectionJournal => 'የማሰላሰል ማስታወሻ';

  @override
  String get addReflection => 'ማሰላሰል ጨምር';

  @override
  String get writeReflection => 'ማሰላሰልዎን ይጻፉ';

  @override
  String get noReflectionsYet => 'ማሰላሰሎችዎ እዚህ ይታያሉ።';

  @override
  String get delete => 'ሰርዝ';

  @override
  String get confirmDelete => 'ይህ ንጥል ይሰረዝ?';

  @override
  String get growthLoadError => 'የእድገት መረጃዎን መጫን አልተቻለም።';

  @override
  String get growthStorageError => 'ለውጦችዎን ማስቀመጥ አልተቻለም። እንደገና ይሞክሩ።';

  @override
  String get growthSyncPending =>
      'በዚህ መሣሪያ ላይ ተቀምጧል፤ ወደ ደመና ማመሳሰል በመጠባበቅ ላይ ነው።';

  @override
  String get retrySync => 'ማመሳሰሉን እንደገና ይሞክሩ';

  @override
  String get growthProgressNotice =>
      'እነዚህ ማስታወሻዎች የመረጡትን መዝግብ ብቻ ያሳያሉ፤ የመንፈሳዊ ብስለት ውጤት ወይም መለኪያ አይደሉም።';

  @override
  String get bibleSubtitle => 'ያንብቡና ያጥኑ';

  @override
  String get prayerSubtitle => 'ጸጥ ያለ የግል ቦታ';

  @override
  String get worshipSubtitle => 'ልብዎን ያዘጋጁ';

  @override
  String get communitySubtitle => 'በፍቅር ይገናኙ';

  @override
  String get back => 'ተመለስ';

  @override
  String get amharicSection => 'አማርኛ';

  @override
  String get privateByDefault => 'በመጀመሪያ የግል ነው';

  @override
  String get prayerPrivacyNotice =>
      'ለማጋራት በግልጽ ካልመረጡ በስተቀር የጸሎት መዝገቦችዎ የግል ሆነው ይቆያሉ።';

  @override
  String get prayerJournal => 'የጸሎት ማስታወሻ';

  @override
  String get guestEntriesLocal => 'የእንግዳ መዝገቦች በዚህ መሣሪያ ላይ ይቀመጣሉ';

  @override
  String get prayerReminders => 'የጸሎት ማስታወሻዎች';

  @override
  String get remindersSetupNotice => 'የማስታወሻ መርሐ ግብር ገና አልተዘጋጀም።';

  @override
  String get worshipSetupNotice => 'የአምልኮ ሙዚቃና ሚዲያ ሲዘጋጅ ይገናኛል።';

  @override
  String get communitySetupNotice => 'የማኅበረሰብ ባህሪያት ማረጋገጫና የይዘት ቁጥጥር ይፈልጋሉ።';

  @override
  String get exploreWord => 'የእግዚአብሔርን ቃል ያስሱ';

  @override
  String get chooseTranslationDescription =>
      'የሚመርጡትን የመጽሐፍ ቅዱስ ትርጉም ይምረጡና በቅዱስ ቃሉ ጉዞዎን ይጀምሩ።';

  @override
  String get browseTranslations => 'የመጽሐፍ ቅዱስ ትርጉሞችን ይመልከቱ';

  @override
  String get searchScripture => 'ቅዱስ ቃሉን ይፈልጉ';

  @override
  String get searchSetupNotice => 'የመጽሐፍ ቅዱስ ንባብ ሲዘጋጅ ፍለጋ ይገኛል።';

  @override
  String get studyToolsNotice => 'የግል የጥናት መሣሪያዎችዎን ያደራጁ።';

  @override
  String get chooseBible => 'መጽሐፍ ቅዱስ ይምረጡ';

  @override
  String get unableLoadTranslations => 'ትርጉሞችን መጫን አልተቻለም';

  @override
  String get tryAgain => 'እንደገና ይሞክሩ';

  @override
  String get yourBibles => 'የእርስዎ መጽሐፍ ቅዱሶች';

  @override
  String get moreLanguages => 'ተጨማሪ ቋንቋዎች';

  @override
  String get kjvNotFound => 'KJV በተገኘው ዝርዝር ውስጥ አልተገኘም።';

  @override
  String get amharicNotFound => 'አዲሱ መደበኛ ትርጉም በተገኘው ዝርዝር ውስጥ አልተገኘም።';

  @override
  String get oromoNotFound => 'Hiika Afaan Oromoo በተገኘው ዝርዝር ውስጥ አልተገኘም።';

  @override
  String get bibleTranslationAm2000 => 'አማርኛ — am2000 የውሂብ መለያ';

  @override
  String get bibleTranslationAm1954 => 'አማርኛ — am1954 የውሂብ መለያ';

  @override
  String get bibleTranslationOromiffa => 'ኦሮምኛ — oromiffa የውሂብ መለያ';

  @override
  String get bibleKjvUnavailable =>
      'የእንግሊዝኛ KJV ውሂብ አልተካተተም። ፈቃድ ያለው ይዘት ሲገኝ ብቻ ይታያል።';

  @override
  String get bibleLoadError => 'የመጽሐፍ ቅዱስ ይዘትን መጫን አልተቻለም።';

  @override
  String get noBibleSavedVerses => 'እስካሁን ምንም የመጽሐፍ ቅዱስ ጥቅሶችን አላስቀመጡም።';

  @override
  String get removeAnnotation => 'የተቀመጠውን ጥቅስ መረጃ ያስወግዱ';

  @override
  String get bookSearchHint => 'መጻሕፍትን ይፈልጉ';

  @override
  String get noBooksFound => 'የሚዛመዱ መጻሕፍት አልተገኙም።';

  @override
  String get chapters => 'ምዕራፎች';

  @override
  String get allBooks => 'ሁሉም';

  @override
  String get oldTestament => 'ብሉይ ኪዳን';

  @override
  String get newTestament => 'አዲስ ኪዳን';

  @override
  String get selectChapter => 'ምዕራፍ ይምረጡ';

  @override
  String get chapter => 'ምዕራፍ';

  @override
  String get previousChapter => 'ያለፈው ምዕራፍ';

  @override
  String get nextChapter => 'ቀጣይ ምዕራፍ';

  @override
  String get searchBible => 'መጽሐፍ ቅዱስን ይፈልጉ';

  @override
  String get searchBibleHint => 'በዚህ ትርጉም ውስጥ ቃላትን ይፈልጉ';

  @override
  String get searchBibleNoResults => 'የሚዛመዱ ጥቅሶች አልተገኙም።';

  @override
  String get searchBibleError => 'የመጽሐፍ ቅዱስ ፍለጋውን ማጠናቀቅ አልተቻለም።';

  @override
  String get searchingBible => 'በዚህ ትርጉም ውስጥ በመፈለግ ላይ…';

  @override
  String get readingSettings => 'የንባብ ቅንብሮች';

  @override
  String get fontSize => 'የጽሑፍ መጠን';

  @override
  String get lineSpacing => 'የመስመር ክፍተት';

  @override
  String get verseActions => 'የጥቅስ አማራጮች';

  @override
  String get bookmarkVerse => 'ጥቅሱን ዕልባት ያድርጉ';

  @override
  String get removeVerseBookmark => 'ዕልባቱን ያስወግዱ';

  @override
  String get highlightVerse => 'ጥቅሱን ያድምቁ';

  @override
  String get removeVerseHighlight => 'ማድመቂያውን ያስወግዱ';

  @override
  String get personalVerseNote => 'የግል ማስታወሻ';

  @override
  String get copyVerse => 'ጥቅሱን ቅዳ';

  @override
  String get shareVerse => 'ጥቅሱን አጋራ';

  @override
  String get saveNote => 'ማስታወሻውን አስቀምጥ';

  @override
  String get verseCopied => 'ጥቅሱ ተቀድቷል';

  @override
  String get noteSaved => 'ማስታወሻው ተቀምጧል';

  @override
  String get bibleSyncPending =>
      'በዚህ መሣሪያ ላይ ተቀምጧል፤ የመጽሐፍ ቅዱስ ማመሳሰል በመጠባበቅ ላይ ነው።';

  @override
  String get latestRead => 'ንባብዎን ይቀጥሉ';

  @override
  String get bibleMissingVerseText =>
      'በቀረበው የውሂብ ስብስብ ውስጥ ጽሑፍ የሌላቸው አንዳንድ ጥቅሶች ከዚህ ንባብ ተወግደዋል።';

  @override
  String bibleAssetsUnavailable(String translation) {
    return '$translation የኦፍላይን መጽሐፍ ቅዱስ ፋይሎች በዚህ ግንባታ ውስጥ አልተካተቱም። ፈቃድ ያላቸውን JSON ፋይሎች በ assets/bible/$translation/ ውስጥ ያክሉና እንደገና ይገንቡ።';
  }

  @override
  String get unableLoadBooks => 'የመጽሐፍ ቅዱስ መጻሕፍትን መጫን አልተቻለም';

  @override
  String get noBooksAvailable => 'ምንም መጽሐፍ አልተገኘም';

  @override
  String get appearance => 'ገጽታ';

  @override
  String get systemTheme => 'የስርዓት ቅንብር';

  @override
  String get lightTheme => 'ብርሃን';

  @override
  String get darkTheme => 'ጨለማ';

  @override
  String get language => 'ቋንቋ';

  @override
  String get systemDefault => 'የስርዓት ቋንቋ';

  @override
  String get english => 'English';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get afaanOromo => 'Afaan Oromoo';

  @override
  String get dailyDevotionDescription => 'ማሰላሰል፣ ቅዱስ ቃል፣ ተግባራዊ አተገባበርና ጸሎት';

  @override
  String get devotionScripture => 'የቅዱስ ቃል ማጣቀሻ';

  @override
  String get devotionReflection => 'ማሰላሰል';

  @override
  String get practicalApplication => 'ተግባራዊ አተገባበር';

  @override
  String get reflectionQuestions => 'የማሰላሰል ጥያቄዎች';

  @override
  String get yourReflection => 'የግል ማሰላሰልዎ';

  @override
  String get saveReflection => 'ማሰላሰሉን አስቀምጥ';

  @override
  String get reflectionSaved => 'ማሰላሰሉ ተቀምጧል';

  @override
  String get saveForLater => 'ለበኋላ አስቀምጥ';

  @override
  String get savedForLater => 'ለበኋላ ተቀምጧል';

  @override
  String get removeSaved => 'ከተቀመጡት አስወግድ';

  @override
  String get noDevotionalAvailable => 'ለዚህ ቋንቋ ገና የዕለት አምልኮ አልታተመም።';

  @override
  String get bibleStudy => 'የመጽሐፍ ቅዱስ ጥናት';

  @override
  String get bibleStudyDescription => 'መመሪያዎችና የተዋቀረ ጥናት';

  @override
  String get christianLiving => 'ክርስቲያናዊ ኑሮ';

  @override
  String get christianLivingDescription => 'በእምነት ላይ የተመሠረቱ ልምዶችና መመሪያዎች';

  @override
  String get readingPlans => 'የንባብ ዕቅዶች';

  @override
  String get readingPlansDescription => 'የግል ዕቅዶችን ይፍጠሩና ይከተሉ';

  @override
  String get churchEvents => 'ቤተ ክርስቲያንና ዝግጅቶች';

  @override
  String get churchEventsDescription => 'የአካባቢ ዝግጅቶችና ስብሰባዎች';

  @override
  String get bethelAi => 'BETHEL AI';

  @override
  String get aiDescription => 'የተፈቀደ የAI ግንኙነት ያስፈልጋል';

  @override
  String get aiWelcome => 'ስለ ቅዱስ ቃል፣ እምነት ወይም ክርስቲያናዊ ኑሮ ይጠይቁ።';

  @override
  String get aiDisclaimer =>
      'የAI ምላሾች ሊሳሳቱ ይችላሉ። ቅዱስ ቃሉን ያረጋግጡ፤ ለግል መመሪያም የሚታመኑትን መጋቢ ያማክሩ።';

  @override
  String get aiMessageHint => 'ጥያቄዎን ይጻፉ';

  @override
  String get sendMessage => 'መልእክቱን ላክ';

  @override
  String get aiSetupRequired => 'BETHEL AI በአገልጋዩ ላይ ገና አልተዘጋጀም።';

  @override
  String get aiRequestFailed => 'ምላሽ ማግኘት አልተቻለም። ጥያቄዎ እንደገና ለመላክ ተቀምጧል።';

  @override
  String get bookmarksNotes => 'ዕልባቶችና ማስታወሻዎች';

  @override
  String get personalStudyTools => 'የግል የጥናት መሣሪያዎች';

  @override
  String get noBookmarksOrNotes => 'ያስቀመጧቸው የዕለት አምልኮዎችና የግል ማስታወሻዎች እዚህ ይታያሉ።';

  @override
  String get churchesTab => 'ቤተ ክርስቲያናት';

  @override
  String get eventsTab => 'ዝግጅቶች';

  @override
  String get searchChurchesByCity => 'ቤተ ክርስቲያናትን በከተማ ፈልግ';

  @override
  String get searchEvents => 'ዝግጅቶችን፣ ቤተ ክርስቲያናትን ወይም ከተሞችን ፈልግ';

  @override
  String get clearSearch => 'ፍለጋን አጽዳ';

  @override
  String get noChurchesFound => 'በዚህ ከተማ የታተመ ቤተ ክርስቲያን አልተገኘም።';

  @override
  String get noEventsFound => 'የሚመጣ ዝግጅት ገና የለም።';

  @override
  String get noLearningContent => 'እዚህ ገና ትምህርቶች አልታተሙም።';

  @override
  String get lessonNotFound => 'ይህ ትምህርት አይገኝም።';

  @override
  String get studyNotes => 'የጥናት ማስታወሻዎችዎ';

  @override
  String get saveStudyNotes => 'ማስታወሻዎችን አስቀምጥ';

  @override
  String get studyNotesSaved => 'ማስታወሻዎቹ ተቀምጠዋል';

  @override
  String get lessonCompleted => 'ትምህርቱ ተጠናቋል';

  @override
  String get markLessonComplete => 'ትምህርቱን እንደተጠናቀቀ ምልክት አድርግ';

  @override
  String get guestMode => 'የእንግዳ ሁነታ';

  @override
  String get guestDescription =>
      'የእንግዳ ውሂብ ጊዜያዊ መለያ ይጠቀማል። የተመሳሰሉ መዝገቦችን ለማግኘት መተግበሪያውን አትሰርዙ፤ የገጽታና ቋንቋ ቅንብሮች በዚህ መሣሪያ ላይ ይቀመጣሉ።';
}
