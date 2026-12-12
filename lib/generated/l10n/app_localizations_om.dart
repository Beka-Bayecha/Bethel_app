// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Oromo (`om`).
class AppLocalizationsOm extends AppLocalizations {
  AppLocalizationsOm([String locale = 'om']) : super(locale);

  @override
  String get home => 'Mana';

  @override
  String get bible => 'Macaafa Qulqulluu';

  @override
  String get prayer => 'Kadhannaa';

  @override
  String get worship => 'Waaqeffannaa';

  @override
  String get community => 'Hawaasa';

  @override
  String get more => 'Dabalata';

  @override
  String get goodMorning => 'Akkam bulte';

  @override
  String get tagline => 'Kristoos keessatti guddachuuf bakka';

  @override
  String get verseOfDay => 'Caqasa guyyaa';

  @override
  String get scriptureContentNotice =>
      'Barreeffamni Caaffata Qulqullaa\'oo hayyamame erga qindaa\'ee booda caqasi guyyaa ni mul\'ata.';

  @override
  String get continueReading => 'Itti fufi';

  @override
  String get reading => 'Dubbisa';

  @override
  String get yourPrayerRoom => 'Kutaa kadhannaa kee';

  @override
  String get today => 'Har\'a';

  @override
  String get dailyDevotion => 'Jireenya hafuuraa guyyaa';

  @override
  String get devotionSubtitle => 'Yaadannoo fi kadhannaadhaan jalqabi';

  @override
  String get spiritualRhythm => 'Guddina hafuuraa kee';

  @override
  String get rhythmSubtitle => 'Imala guddina dhuunfaa kee';

  @override
  String get spiritualGrowth => 'Guddina Hafuuraa';

  @override
  String get growthSubtitle => 'Saffisa kee irratti guddadhu';

  @override
  String get growthPrivacyNotice =>
      'Galmeen guddina kee herrega keessummaa kee keessatti dhuunfaa dha. Wal-simsiisuun yoo hin danda\'amne jijjiiramoonni bilbila kana irratti turu.';

  @override
  String get todaysRhythms => 'Amaloota har\'aa';

  @override
  String get recentActivity => 'Sochii dhiheenyaa';

  @override
  String get noActivityRecorded => 'Hanga ammaatti sochii hin galmeessine.';

  @override
  String get activitySummaryTitle => 'Cuunfaa sochii guyyaa 30';

  @override
  String activityDaysSummary(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Guyyaa 30 darban keessaa guyyaa $days sochii galmeessite.',
      one: 'Guyyaa 30 darban keessaa guyyaa 1 sochii galmeessite.',
      zero: 'Guyyaa 30 darban keessatti sochiin hin galmoofne.',
    );
    return '$_temp0';
  }

  @override
  String get readingPlanReferenceNotice =>
      'Karoora keessatti wabii kutaa Caaffata Qulqullaa\'oo qofa galmeessina; barruun hin dabalamu.';

  @override
  String get addReadingPlan => 'Karoora dabali';

  @override
  String get readingPlanTitle => 'Maqaa karooraa';

  @override
  String get passageReference => 'Wabii Caaffata Qulqullaa\'oo';

  @override
  String get noReadingPlansYet =>
      'Kutaalee qo\'achuu barbaaddu irraa karoora uumi.';

  @override
  String get addReading => 'Dubbisa dabali';

  @override
  String get scriptureReading => 'Caaffata Qulqullaa\'oo dubbisuu';

  @override
  String get prayerTime => 'Kadhannaa';

  @override
  String get learningTime => 'Barnoota';

  @override
  String get personalGoals => 'Galmoolee dhuunfaa';

  @override
  String get addGoal => 'Kaayyoo dabali';

  @override
  String get goalTitle => 'Kaayyoo';

  @override
  String get save => 'Olkaa\'i';

  @override
  String get cancel => 'Dhiisi';

  @override
  String get goalCompleted => 'Xumurame';

  @override
  String get noGoalsYet => 'Jalqabuuf galma dhuunfaa dabali.';

  @override
  String get reflectionJournal => 'Galmee xiinxalaa';

  @override
  String get addReflection => 'Xiinxala dabali';

  @override
  String get writeReflection => 'Xiinxala kee barreessi';

  @override
  String get noReflectionsYet => 'Xiinxalli kee asitti mul\'ata.';

  @override
  String get delete => 'Haqi';

  @override
  String get confirmDelete => 'Wanta kana haqaa?';

  @override
  String get growthLoadError =>
      'Odeeffannoo guddinaa kee fe\'uun hin danda\'amne.';

  @override
  String get growthStorageError =>
      'Jijjiirama kee olkaa\'uun hin danda\'amne. Irra deebi\'ii yaali.';

  @override
  String get growthSyncPending =>
      'Bilbila kana irratti kuufameera; gara duumessaatti wal-simsiisuun eegaa jira.';

  @override
  String get retrySync => 'Wal-simsiisuu irra deebi\'i';

  @override
  String get growthProgressNotice =>
      'Galmeen kun wanta ati galmeessuu filatte qofa agarsiisa; qabxii ykn safartuu bilchina hafuuraa miti.';

  @override
  String get bibleSubtitle => 'Dubbisi fi qo\'adhu';

  @override
  String get prayerSubtitle => 'Bakka tasgabbaa\'aa fi dhuunfaa';

  @override
  String get worshipSubtitle => 'Garaa kee qopheessi';

  @override
  String get communitySubtitle => 'Jaalalaan wal qunnamaa';

  @override
  String get back => 'Duubatti deebi\'i';

  @override
  String get amharicSection => 'Afaan Amaaraa';

  @override
  String get privateByDefault => 'Jalqaba irraa dhuunfaa';

  @override
  String get prayerPrivacyNotice =>
      'Yoo ifatti qooduu filachuu baatte, galmeen kadhannaa kee dhuunfaa ta\'ee hafa.';

  @override
  String get prayerJournal => 'Galmee kadhannaa';

  @override
  String get guestEntriesLocal =>
      'Galmeen keessummaa bilbila kana irratti kuufama';

  @override
  String get prayerReminders => 'Yaadachiisa kadhannaa';

  @override
  String get remindersSetupNotice =>
      'Sagantaan yaadachiisaa amma iyyuu hin qindaa\'in.';

  @override
  String get worshipSetupNotice =>
      'Waaqeffannaan muuziqaa fi miidiyaa hayyamame waliin ni wal qunnama.';

  @override
  String get communitySetupNotice =>
      'Amaloonni hawaasaa mirkaneessaa fi imaammata to\'annoo qabiyyee barbaadu.';

  @override
  String get exploreWord => 'Dubbii Waaqayyoo qoradhu';

  @override
  String get chooseTranslationDescription =>
      'Hiika Macaafa Qulqulluu filadhuutii imala Caaffata Qulqullaa\'oo jalqabi.';

  @override
  String get browseTranslations => 'Hiika Macaafa Qulqulluu ilaali';

  @override
  String get searchScripture => 'Caaffata Qulqullaa\'oo barbaadi';

  @override
  String get searchSetupNotice =>
      'Yeroo dubbisni Macaafa Qulqulluu qophaa\'u barbaaduun ni jiraata.';

  @override
  String get studyToolsNotice => 'Meeshaalee qo\'annoo dhuunfaa kee qindeessi.';

  @override
  String get chooseBible => 'Macaafa Qulqulluu filadhu';

  @override
  String get unableLoadTranslations => 'Hiikawwan fe\'uun hin danda\'amne';

  @override
  String get tryAgain => 'Irra deebi\'ii yaali';

  @override
  String get yourBibles => 'Macaafota Qulqulluu kee';

  @override
  String get moreLanguages => 'Afaanota dabalataa';

  @override
  String get kjvNotFound => 'KJV tarree qabiyyee jiru keessatti hin argamne.';

  @override
  String get amharicNotFound =>
      'አዲሱ መደበኛ ትርጉም tarree qabiyyee jiru keessatti hin argamne.';

  @override
  String get oromoNotFound =>
      'Hiika Afaan Oromoo tarree qabiyyee jiru keessatti hin argamne.';

  @override
  String get bibleTranslationAm2000 => 'Afaan Amaaraa — kuusaa am2000';

  @override
  String get bibleTranslationAm1954 => 'Afaan Amaaraa — kuusaa am1954';

  @override
  String get bibleTranslationOromiffa => 'Afaan Oromoo — kuusaa oromiffa';

  @override
  String get bibleKjvUnavailable =>
      'Qabiyyeen KJV Afaan Ingilizii hin dabalamne. Yeroo qabiyyeen hayyamame jiraatu qofa ni mul’ata.';

  @override
  String get bibleLoadError =>
      'Qabiyyee Macaafa Qulqulluu fe\'uun hin danda\'amne.';

  @override
  String get noBibleSavedVerses =>
      'Caqasoota Macaafa Qulqulluu amma iyyuu hin olkaa\'in.';

  @override
  String get removeAnnotation => 'Odeeffannoo caqasa olkaa\'ame haqi';

  @override
  String get bookSearchHint => 'Macaafota barbaadi';

  @override
  String get noBooksFound => 'Macaafonni wal-siman hin argamne.';

  @override
  String get chapters => 'Boqonnaawwan';

  @override
  String get allBooks => 'Hunda';

  @override
  String get oldTestament => 'Kakuu Moofaa';

  @override
  String get newTestament => 'Kakuu Haaraa';

  @override
  String get selectChapter => 'Boqonnaa filadhu';

  @override
  String get chapter => 'Boqonnaa';

  @override
  String get previousChapter => 'Boqonnaa duraa';

  @override
  String get nextChapter => 'Boqonnaa itti aanu';

  @override
  String get searchBible => 'Macaafa Qulqulluu barbaadi';

  @override
  String get searchBibleHint => 'Hiika kana keessatti jechoota barbaadi';

  @override
  String get searchBibleNoResults => 'Caqasoonni wal-siman hin argamne.';

  @override
  String get searchBibleError =>
      'Barbaacha Macaafa Qulqulluu xumuruun hin danda\'amne.';

  @override
  String get searchingBible => 'Hiika kana keessatti barbaadaa jira…';

  @override
  String get readingSettings => 'Qindaa\'ina dubbisaa';

  @override
  String get fontSize => 'Hammamtaa barruu';

  @override
  String get lineSpacing => 'Fageenya sararaa';

  @override
  String get verseActions => 'Filannoowwan caqasa';

  @override
  String get bookmarkVerse => 'Caqasa mallattoo godhi';

  @override
  String get removeVerseBookmark => 'Mallattoo haqi';

  @override
  String get highlightVerse => 'Caqasa halluu itti dabali';

  @override
  String get removeVerseHighlight => 'Halluu haqi';

  @override
  String get personalVerseNote => 'Yaadannoo dhuunfaa';

  @override
  String get copyVerse => 'Caqasa garagalchi';

  @override
  String get shareVerse => 'Caqasa qoodi';

  @override
  String get saveNote => 'Yaadannoo olkaa\'i';

  @override
  String get verseCopied => 'Caqasni garagalfameera';

  @override
  String get noteSaved => 'Yaadannoon olkaa\'ameera';

  @override
  String get bibleSyncPending =>
      'Bilbila kana irratti kuufameera; wal-simsiisuun eeggachaa jira.';

  @override
  String get latestRead => 'Dubbisuu itti fufi';

  @override
  String get bibleMissingVerseText =>
      'Caqasoonni kuusaa kenname keessaa tokko tokko barruu hin qaban; kanaaf dubbisa kana keessatti hin mul\'atan.';

  @override
  String bibleAssetsUnavailable(String translation) {
    return 'Faayiloonni Macaafa Qulqulluu kan offline $translation ijaarama kana keessatti hin argaman. Faayiloota JSON hayyamaman assets/bible/$translation/ keessa galchuun irra deebi\'ii ijaari.';
  }

  @override
  String get unableLoadBooks =>
      'Kitaabota Macaafa Qulqulluu fe\'uun hin danda\'amne';

  @override
  String get noBooksAvailable => 'Kitaabni hin jiru';

  @override
  String get appearance => 'Bifa';

  @override
  String get systemTheme => 'Sirna';

  @override
  String get lightTheme => 'Ifa';

  @override
  String get darkTheme => 'Dukkana';

  @override
  String get language => 'Afaan';

  @override
  String get systemDefault => 'Afaan sirnaa';

  @override
  String get english => 'English';

  @override
  String get amharic => 'አማርኛ';

  @override
  String get afaanOromo => 'Afaan Oromoo';

  @override
  String get dailyDevotionDescription =>
      'Yaadannoo, Caaffata Qulqullaa\'oo, hojii irra oolchuu fi kadhannaa';

  @override
  String get devotionScripture => 'Wabii Caaffata Qulqullaa\'oo';

  @override
  String get devotionReflection => 'Xiinxala';

  @override
  String get practicalApplication => 'Hojii irra oolmaa';

  @override
  String get reflectionQuestions => 'Gaaffilee xiinxalaa';

  @override
  String get yourReflection => 'Xiinxala dhuunfaa kee';

  @override
  String get saveReflection => 'Xiinxala olkaa\'i';

  @override
  String get reflectionSaved => 'Xiinxalli olkaa\'ameera';

  @override
  String get saveForLater => 'Boodaaf olkaa\'i';

  @override
  String get savedForLater => 'Boodaaf olkaa\'ameera';

  @override
  String get removeSaved => 'Wanta olkaa\'ame keessaa haqi';

  @override
  String get noDevotionalAvailable =>
      'Afaan kanaaf hanga ammaatti yaadannoon guyyaa hin maxxanfamne.';

  @override
  String get bibleStudy => 'Qo\'annoo Macaafa Qulqulluu';

  @override
  String get bibleStudyDescription => 'Qajeelfamaa fi qo\'annoo sirna qabu';

  @override
  String get christianLiving => 'Jireenya Kiristaanaa';

  @override
  String get christianLivingDescription =>
      'Amantii irratti hundaa\'an amala fi qajeelfama';

  @override
  String get readingPlans => 'Karoora dubbisaa';

  @override
  String get readingPlansDescription => 'Karoora dhuunfaa uumiitii hordofi';

  @override
  String get churchEvents => 'Mana amantii fi sagantaalee';

  @override
  String get churchEventsDescription =>
      'Sagantaalee naannoo fi walga\'ii hawaasaa';

  @override
  String get bethelAi => 'BETHEL AI';

  @override
  String get aiDescription => 'Walitti hidhiinsa AI hayyamame barbaada';

  @override
  String get aiWelcome =>
      'Waa\'ee Caaffata Qulqullaa\'oo, amantii ykn jireenya Kiristaanaa gaafadhu.';

  @override
  String get aiDisclaimer =>
      'Deebiin AI dogoggora qabaachuu danda\'a. Caaffata Qulqullaa\'oo mirkaneeffadhu; gorsa dhuunfaafis tiksee amanamaa mariisis.';

  @override
  String get aiMessageHint => 'Gaaffii kee barreessi';

  @override
  String get sendMessage => 'Ergaa ergi';

  @override
  String get aiSetupRequired =>
      'BETHEL AI ammallee sarvarii irratti hin qindaa\'in.';

  @override
  String get aiRequestFailed =>
      'Deebii argachuun hin danda\'amne. Gaaffiin kee irra deebi\'ee yaaluuf as jira.';

  @override
  String get bookmarksNotes => 'Mallattoolee fi yaadannoo';

  @override
  String get personalStudyTools => 'Meeshaalee qo\'annoo dhuunfaa';

  @override
  String get noBookmarksOrNotes =>
      'Yaadannoowwan dhuunfaa fi yaadachiisawwan kuufaman asitti ni mul\'atu.';

  @override
  String get churchesTab => 'Manni amantii';

  @override
  String get eventsTab => 'Sagantaalee';

  @override
  String get searchChurchesByCity => 'Mana amantii magaalaan barbaadi';

  @override
  String get searchEvents => 'Sagantaalee, mana amantii ykn magaalota barbaadi';

  @override
  String get clearSearch => 'Barbaacha qulqulleessi';

  @override
  String get noChurchesFound =>
      'Magaalaa kana keessatti mana amantii maxxanfame hin argamne.';

  @override
  String get noEventsFound => 'Ammaaf sagantaan dhufu hin jiru.';

  @override
  String get noLearningContent =>
      'Barnoonni amma iyyuu asitti hin maxxanfamne.';

  @override
  String get lessonNotFound => 'Barnoonni kun hin jiru.';

  @override
  String get studyNotes => 'Yaadannoo qo\'annoo kee';

  @override
  String get saveStudyNotes => 'Yaadannoo olkaa\'i';

  @override
  String get studyNotesSaved => 'Yaadannoon olkaa\'ameera';

  @override
  String get lessonCompleted => 'Barnoonni xumurameera';

  @override
  String get markLessonComplete => 'Barnoota xumurame jedhii mallattoo godhi';

  @override
  String get guestMode => 'Haala keessummaa';

  @override
  String get guestDescription =>
      'Daataan keessummaa seensa maqaa hin qabne fayyadama. Galmee wal-simsiifame argachuuf app kana hin haqin; bifa fi afaan bilbila kana irratti kuufamu.';
}
