import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_as.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_brx.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_kok.dart';
import 'app_localizations_ks.dart';
import 'app_localizations_mai.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mni.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sa.dart';
import 'app_localizations_sat.dart';
import 'app_localizations_sd.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('ar'),
    Locale('as'),
    Locale('bn'),
    Locale('brx'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('es', 'MX'),
    Locale('fr'),
    Locale('gu'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kn'),
    Locale('ko'),
    Locale('kok'),
    Locale('ks'),
    Locale('mai'),
    Locale('ml'),
    Locale('mni'),
    Locale('mr'),
    Locale('nb'),
    Locale('ne'),
    Locale('nl'),
    Locale('or'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ru'),
    Locale('sa'),
    Locale('sat'),
    Locale('sd'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh')
  ];

  /// App display name
  ///
  /// In en, this message translates to:
  /// **'One Baby'**
  String get appName;

  /// Title of the confirmation dialog shown when the user tries to exit the app from the home tab
  ///
  /// In en, this message translates to:
  /// **'Exit App?'**
  String get shellExitAppTitle;

  /// Body text of the exit-app confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit OneBaby?'**
  String get shellExitAppBody;

  /// Cancel button label on the exit-app confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get shellCancelButton;

  /// Confirm button label on the exit-app confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get shellExitButton;

  /// Bottom navigation shell tab label: Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get shellNavHome;

  /// Bottom navigation shell tab label: Cry analyzer
  ///
  /// In en, this message translates to:
  /// **'Cry'**
  String get shellNavCry;

  /// Bottom navigation shell tab label: Sleep prediction
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get shellNavSleep;

  /// Bottom navigation shell tab label: Reminders (abbreviated)
  ///
  /// In en, this message translates to:
  /// **'Remind'**
  String get shellNavRemind;

  /// Bottom navigation shell tab label: Profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get shellNavProfile;

  /// First word of the splash screen wordmark 'One Baby'
  ///
  /// In en, this message translates to:
  /// **'One '**
  String get splashWordmarkOne;

  /// Second word of the splash screen wordmark 'One Baby'
  ///
  /// In en, this message translates to:
  /// **'Baby'**
  String get splashWordmarkBaby;

  /// Splash screen tagline shown under the wordmark
  ///
  /// In en, this message translates to:
  /// **'AI BABY CARE FOR SMARTER PARENTING'**
  String get splashTagline;

  /// Loading indicator label on the splash screen
  ///
  /// In en, this message translates to:
  /// **'LOADING...'**
  String get splashLoading;

  /// Title of the Cry Analyzer tool card
  ///
  /// In en, this message translates to:
  /// **'Cry Analyzer'**
  String get toolCryAnalyzerTitle;

  /// Description of the Cry Analyzer tool card
  ///
  /// In en, this message translates to:
  /// **'Identify what your baby\'s cry means using AI.'**
  String get toolCryAnalyzerDescription;

  /// Title of the Sleep Prediction tool card
  ///
  /// In en, this message translates to:
  /// **'Sleep Prediction'**
  String get toolSleepPredictionTitle;

  /// Description of the Sleep Prediction tool card
  ///
  /// In en, this message translates to:
  /// **'AI-powered next sleep window prediction.'**
  String get toolSleepPredictionDescription;

  /// Title of the Tracker tool card
  ///
  /// In en, this message translates to:
  /// **'Tracker'**
  String get toolTrackerTitle;

  /// Description of the Tracker tool card
  ///
  /// In en, this message translates to:
  /// **'Feed, sleep, diaper, growth charts & summary.'**
  String get toolTrackerDescription;

  /// Title of the Vaccination Tracker tool card
  ///
  /// In en, this message translates to:
  /// **'Vaccination Tracker'**
  String get toolVaccinationTitle;

  /// Description of the Vaccination Tracker tool card
  ///
  /// In en, this message translates to:
  /// **'Immunization schedule and completion tracking.'**
  String get toolVaccinationDescription;

  /// Title of the Baby Diet Chart tool card
  ///
  /// In en, this message translates to:
  /// **'Baby Diet Chart'**
  String get toolDietChartTitle;

  /// Description of the Baby Diet Chart tool card
  ///
  /// In en, this message translates to:
  /// **'Age-appropriate food introductions and diet plans.'**
  String get toolDietChartDescription;

  /// Title of the Useful Tips tool card
  ///
  /// In en, this message translates to:
  /// **'Useful Tips'**
  String get toolUsefulTipsTitle;

  /// Description of the Useful Tips tool card
  ///
  /// In en, this message translates to:
  /// **'Evidence-based parenting tips organised by age.'**
  String get toolUsefulTipsDescription;

  /// Title of the Mythbusters tool card
  ///
  /// In en, this message translates to:
  /// **'Mythbusters'**
  String get toolMythbustersTitle;

  /// Description of the Mythbusters tool card
  ///
  /// In en, this message translates to:
  /// **'Debunk common myths about baby care.'**
  String get toolMythbustersDescription;

  /// Title of the Health Records tool card
  ///
  /// In en, this message translates to:
  /// **'Health Records'**
  String get toolHealthRecordsTitle;

  /// Description of the Health Records tool card
  ///
  /// In en, this message translates to:
  /// **'Electronic health records for your baby.'**
  String get toolHealthRecordsDescription;

  /// Title of the Reminders tool card
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get toolRemindersTitle;

  /// Description of the Reminders tool card
  ///
  /// In en, this message translates to:
  /// **'Schedule and manage baby reminders.'**
  String get toolRemindersDescription;

  /// Title of the Sounds tool card
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get toolSoundsTitle;

  /// Description of the Sounds tool card
  ///
  /// In en, this message translates to:
  /// **'Soothing white noise and lullabies for your baby.'**
  String get toolSoundsDescription;

  /// Title of the Community Chat tool card
  ///
  /// In en, this message translates to:
  /// **'Community Chat'**
  String get toolCommunityChatTitle;

  /// Description of the Community Chat tool card
  ///
  /// In en, this message translates to:
  /// **'Connect and share with other parents.'**
  String get toolCommunityChatDescription;

  /// Title of the Memories tool card
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get toolMemoriesTitle;

  /// Description of the Memories tool card
  ///
  /// In en, this message translates to:
  /// **'Capture milestones and cherished moments.'**
  String get toolMemoriesDescription;

  /// Title of the Milestones tool card
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get toolMilestonesTitle;

  /// Description of the Milestones tool card
  ///
  /// In en, this message translates to:
  /// **'Celebrate every little step (first smile, sit, crawl…).'**
  String get toolMilestonesDescription;

  /// Section header on the All Tools screen listing all available feature tools
  ///
  /// In en, this message translates to:
  /// **'Available Features'**
  String get allToolsAvailableFeaturesTitle;

  /// Count label showing number of tool modules on the All Tools screen
  ///
  /// In en, this message translates to:
  /// **'{count} Custom Modules'**
  String allToolsCustomModulesCount(int count);

  /// Empty state message when a search query on the All Tools screen matches no tools
  ///
  /// In en, this message translates to:
  /// **'No modules matched \"{query}\"'**
  String allToolsNoModulesMatched(String query);

  /// Title of the All Tools screen
  ///
  /// In en, this message translates to:
  /// **'All Tools'**
  String get allToolsScreenTitle;

  /// Subtitle shown under the title on the All Tools screen
  ///
  /// In en, this message translates to:
  /// **'Explore shortcuts & custom\nparenting features.'**
  String get allToolsScreenSubtitle;

  /// Hint text for the search field on the All Tools screen
  ///
  /// In en, this message translates to:
  /// **'Search shortcuts...'**
  String get allToolsSearchHint;

  /// Small tag label shown on each tool card in the All Tools list
  ///
  /// In en, this message translates to:
  /// **'UTILITY'**
  String get allToolsUtilityTag;

  /// Milestones screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestonesScreenTitle;

  /// Milestones screen app bar subtitle
  ///
  /// In en, this message translates to:
  /// **'Celebrate every little step ❤'**
  String get milestonesScreenSubtitle;

  /// Section heading above the milestone progress card
  ///
  /// In en, this message translates to:
  /// **'Milestone Progress'**
  String get milestoneProgressHeading;

  /// Hero card headline on the milestones screen
  ///
  /// In en, this message translates to:
  /// **'Track your baby\'s special moments'**
  String get milestonesHeroTitle;

  /// Count of milestones achieved out of total, e.g. '3 / 10'
  ///
  /// In en, this message translates to:
  /// **'{doneCount} / {total}'**
  String milestonesCountOfTotal(int doneCount, int total);

  /// Caption under the milestone achieved count
  ///
  /// In en, this message translates to:
  /// **'Milestones achieved'**
  String get milestonesAchievedLabel;

  /// Info tip card title on milestones screen
  ///
  /// In en, this message translates to:
  /// **'No need to type!'**
  String get milestonesNoNeedToTypeTitle;

  /// Info tip card body on milestones screen
  ///
  /// In en, this message translates to:
  /// **'Just tap when it happens. We\'ll have the date for you'**
  String get milestonesNoNeedToTypeBody;

  /// Baby's age in days only, e.g. '5d'
  ///
  /// In en, this message translates to:
  /// **'{days}d'**
  String milestoneAgeDaysOnly(int days);

  /// Baby's age in months and days, e.g. '3m 5d'
  ///
  /// In en, this message translates to:
  /// **'{months}m {days}d'**
  String milestoneAgeMonthsDays(int months, int days);

  /// Baby's age shown as 'N days old' when under a week — e.g. on the Home header, Profile, and stamped onto a Memory when it's added
  ///
  /// In en, this message translates to:
  /// **'{days, plural, one{1 day old} other{{days} days old}}'**
  String babyAgeDisplayDays(int days);

  /// Baby's age shown as 'N weeks old' when under a month
  ///
  /// In en, this message translates to:
  /// **'{weeks, plural, one{1 week old} other{{weeks} weeks old}}'**
  String babyAgeDisplayWeeks(int weeks);

  /// Baby's age shown as 'N months old' when under a year
  ///
  /// In en, this message translates to:
  /// **'{months, plural, one{1 month old} other{{months} months old}}'**
  String babyAgeDisplayMonths(int months);

  /// Baby's age shown as 'N years old' for a whole number of years, one or more, with no leftover months
  ///
  /// In en, this message translates to:
  /// **'{years, plural, one{1 year old} other{{years} years old}}'**
  String babyAgeDisplayYears(int years);

  /// Baby's age shown as 'N yr M mo old' for one or more years plus a leftover number of months, e.g. '2 yr 3 mo old'
  ///
  /// In en, this message translates to:
  /// **'{years, plural, one{1 yr} other{{years} yr}} {months, plural, one{1 mo} other{{months} mo}} old'**
  String babyAgeDisplayYearsMonths(int years, int months);

  /// Label shown for a milestone not yet expected at baby's current age
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get milestoneNotYetLabel;

  /// Button label to mark a milestone as achieved
  ///
  /// In en, this message translates to:
  /// **'Mark as done'**
  String get milestoneMarkAsDoneButton;

  /// Milestone title: first smile
  ///
  /// In en, this message translates to:
  /// **'First Smile'**
  String get milestoneFirstSmileTitle;

  /// Milestone subtitle: first smile
  ///
  /// In en, this message translates to:
  /// **'Smiling for the first time'**
  String get milestoneFirstSmileSubtitle;

  /// Milestone title: first laugh
  ///
  /// In en, this message translates to:
  /// **'First Laugh'**
  String get milestoneFirstLaughTitle;

  /// Milestone subtitle: first laugh
  ///
  /// In en, this message translates to:
  /// **'Laughing out loud'**
  String get milestoneFirstLaughSubtitle;

  /// Milestone title: rolling over
  ///
  /// In en, this message translates to:
  /// **'Rolling Over'**
  String get milestoneRollsOverTitle;

  /// Milestone subtitle: rolling over
  ///
  /// In en, this message translates to:
  /// **'Rolling from tummy to back'**
  String get milestoneRollsOverSubtitle;

  /// Milestone title: first sit
  ///
  /// In en, this message translates to:
  /// **'First Sit'**
  String get milestoneFirstSitTitle;

  /// Milestone subtitle: first sit
  ///
  /// In en, this message translates to:
  /// **'Sitting without support'**
  String get milestoneFirstSitSubtitle;

  /// Milestone title: first crawl
  ///
  /// In en, this message translates to:
  /// **'First Crawl'**
  String get milestoneFirstCrawlTitle;

  /// Milestone subtitle: first crawl
  ///
  /// In en, this message translates to:
  /// **'Crawling on hands and knees'**
  String get milestoneFirstCrawlSubtitle;

  /// Milestone title: first stand
  ///
  /// In en, this message translates to:
  /// **'First Stand'**
  String get milestoneFirstStandTitle;

  /// Milestone subtitle: first stand
  ///
  /// In en, this message translates to:
  /// **'Standing with support'**
  String get milestoneFirstStandSubtitle;

  /// Milestone title: wave bye bye
  ///
  /// In en, this message translates to:
  /// **'Wave Bye Bye'**
  String get milestoneWaveByeTitle;

  /// Milestone subtitle: wave bye bye
  ///
  /// In en, this message translates to:
  /// **'Waving bye bye'**
  String get milestoneWaveByeSubtitle;

  /// Milestone title: first clap
  ///
  /// In en, this message translates to:
  /// **'First Clap'**
  String get milestoneFirstClapTitle;

  /// Milestone subtitle: first clap
  ///
  /// In en, this message translates to:
  /// **'Clapping hands'**
  String get milestoneFirstClapSubtitle;

  /// Milestone title: first word
  ///
  /// In en, this message translates to:
  /// **'First Word'**
  String get milestoneFirstWordTitle;

  /// Milestone subtitle: first word
  ///
  /// In en, this message translates to:
  /// **'Saying your first word'**
  String get milestoneFirstWordSubtitle;

  /// Milestone title: first steps
  ///
  /// In en, this message translates to:
  /// **'First Steps'**
  String get milestoneFirstStepsTitle;

  /// Milestone subtitle: first steps
  ///
  /// In en, this message translates to:
  /// **'Walking without support'**
  String get milestoneFirstStepsSubtitle;

  /// Tracker screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Baby Tracker'**
  String get trackerAppBarTitle;

  /// Tracker screen app bar subtitle
  ///
  /// In en, this message translates to:
  /// **'Track  ·  Care  ·  Growth'**
  String get trackerAppBarSubtitle;

  /// Floating action button label to view tracker logs
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get trackerLogsButton;

  /// Undo button label on the tracker toast
  ///
  /// In en, this message translates to:
  /// **'UNDO'**
  String get trackerUndoButton;

  /// Section heading for the Feed section on the tracker screen
  ///
  /// In en, this message translates to:
  /// **'FEED'**
  String get trackerSectionFeed;

  /// Count of entries logged today within a tracker section header
  ///
  /// In en, this message translates to:
  /// **'{count} today'**
  String trackerCountToday(int count);

  /// Subheading above the breastfeeding tiles on the tracker screen
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding'**
  String get trackerBreastfeedingHeading;

  /// Heading of the bottle and solid food section on the Tracker screen
  ///
  /// In en, this message translates to:
  /// **'Bottle & Solid'**
  String get trackerBottleSolidHeading;

  /// Title of the blocking screen shown when the app version is no longer supported
  ///
  /// In en, this message translates to:
  /// **'Update One Baby'**
  String get updateRequiredTitle;

  /// Body text of the blocking update screen
  ///
  /// In en, this message translates to:
  /// **'This version is out of date. Please update to keep using One Baby — it only takes a moment.'**
  String get updateRequiredBody;

  /// Button on the blocking update screen that opens the app store
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateRequiredButton;

  /// Shown when the store could not be opened from the update screen
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the store. Please search for One Baby in Google Play.'**
  String get updateRequiredStoreError;

  /// Tile label for logging left-side breastfeeding
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding\nLeft'**
  String get trackerBreastfeedingLeft;

  /// Tile label for logging right-side breastfeeding
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding\nRight'**
  String get trackerBreastfeedingRight;

  /// Subtitle shown on an active timer tile prompting the user to tap to stop
  ///
  /// In en, this message translates to:
  /// **'Tap to stop'**
  String get trackerTapToStop;

  /// Subtitle shown on an inactive timer tile prompting the user to tap to start
  ///
  /// In en, this message translates to:
  /// **'Tap to start'**
  String get trackerTapToStart;

  /// Subtitle/placeholder prompting the user to tap a tile to log an entry
  ///
  /// In en, this message translates to:
  /// **'Tap to log'**
  String get trackerTapToLog;

  /// Label for a bottle feed entry
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get trackerLabelBottle;

  /// Label for a solid food feed entry
  ///
  /// In en, this message translates to:
  /// **'Solid Food'**
  String get trackerLabelSolidFood;

  /// Short label for the solid food option in the feed picker sheet
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get trackerLabelSolid;

  /// Label for a diaper change entry
  ///
  /// In en, this message translates to:
  /// **'Diaper'**
  String get trackerLabelDiaper;

  /// Label for a sleep entry
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get trackerLabelSleep;

  /// Label for a pump session entry
  ///
  /// In en, this message translates to:
  /// **'Pump'**
  String get trackerLabelPump;

  /// Label for a temperature entry
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get trackerLabelTemperature;

  /// Uppercase tile title for the pump quick-log tile when idle
  ///
  /// In en, this message translates to:
  /// **'PUMP'**
  String get trackerPumpUppercase;

  /// Uppercase tile title for the pump quick-log tile while a pump session is active
  ///
  /// In en, this message translates to:
  /// **'PUMPING…'**
  String get trackerPumpingInProgress;

  /// Uppercase tile title for the diaper quick-log tile
  ///
  /// In en, this message translates to:
  /// **'DIAPER'**
  String get trackerDiaperUppercase;

  /// Uppercase card title for the sleep card on the tracker screen
  ///
  /// In en, this message translates to:
  /// **'SLEEP'**
  String get trackerSleepUppercase;

  /// Status text shown on the sleep card when baby is awake
  ///
  /// In en, this message translates to:
  /// **'Awake'**
  String get trackerAwake;

  /// Status text shown on the sleep card while baby is sleeping
  ///
  /// In en, this message translates to:
  /// **'Sleeping...'**
  String get trackerSleepingEllipsis;

  /// Description text on the sleep card while baby is sleeping
  ///
  /// In en, this message translates to:
  /// **'Baby is sleeping now'**
  String get trackerBabyIsSleepingNow;

  /// Description text on the sleep card when baby is awake
  ///
  /// In en, this message translates to:
  /// **'Baby is currently awake'**
  String get trackerBabyIsCurrentlyAwake;

  /// Button label to start the sleep timer
  ///
  /// In en, this message translates to:
  /// **'Start Sleep'**
  String get trackerStartSleepButton;

  /// Button label to stop the active sleep timer
  ///
  /// In en, this message translates to:
  /// **'Stop Sleep'**
  String get trackerStopSleepButton;

  /// Uppercase card title for the growth card on the tracker screen
  ///
  /// In en, this message translates to:
  /// **'GROWTH'**
  String get trackerGrowthUppercase;

  /// Display label for the weight growth metric
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get trackerGrowthMetricWeight;

  /// Display label for the height growth metric
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get trackerGrowthMetricHeight;

  /// Short display label for the head-circumference growth metric (used in the metric picker)
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get trackerGrowthMetricHead;

  /// Full display label for the head-circumference growth metric card
  ///
  /// In en, this message translates to:
  /// **'Head Circumference'**
  String get trackerHeadCircumference;

  /// Caption shown under a growth metric value indicating it is the latest logged entry
  ///
  /// In en, this message translates to:
  /// **'Latest entry'**
  String get trackerLatestEntry;

  /// Uppercase card title for the temperature card on the tracker screen
  ///
  /// In en, this message translates to:
  /// **'TEMPERATURE'**
  String get trackerTemperatureUppercase;

  /// Status chip label for a low body temperature reading
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get trackerTempStatusLow;

  /// Status chip label for a high body temperature reading
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get trackerTempStatusHigh;

  /// Status chip label for a normal body temperature reading
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get trackerTempStatusNormal;

  /// Diaper change kind: wet
  ///
  /// In en, this message translates to:
  /// **'Wet'**
  String get trackerDiaperWet;

  /// Diaper change kind: dirty
  ///
  /// In en, this message translates to:
  /// **'Dirty'**
  String get trackerDiaperDirty;

  /// Diaper change kind: mixed
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get trackerDiaperMixed;

  /// Toast message shown after logging a tracker entry that has a note, e.g. 'Bottle · 120 ml'
  ///
  /// In en, this message translates to:
  /// **'{label} · {note}'**
  String trackerLabelWithNote(String label, String note);

  /// Toast message shown after logging a tracker entry with no note, e.g. 'Diaper logged'
  ///
  /// In en, this message translates to:
  /// **'{label} logged'**
  String trackerLabelLogged(String label);

  /// Toast message when a sleep session under one minute is discarded instead of logged
  ///
  /// In en, this message translates to:
  /// **'Too short to log — sleep discarded'**
  String get trackerSleepDiscardedTooShort;

  /// Toast shown when a tracker entry (feed, sleep, diaper, growth, etc.) is kept locally but the server could not be reached, so it will not appear in the Growth Chart or other devices until it syncs
  ///
  /// In en, this message translates to:
  /// **'Saved on this device only — check your connection and try again to sync it.'**
  String get trackerLogSyncFailedError;

  /// Toast message shown when the sleep timer starts
  ///
  /// In en, this message translates to:
  /// **'Sleep started'**
  String get trackerSleepStarted;

  /// Toast message shown when the pump timer starts
  ///
  /// In en, this message translates to:
  /// **'Pump started'**
  String get trackerPumpStarted;

  /// Toast message shown when a breastfeeding timer starts, side is 'L' or 'R'
  ///
  /// In en, this message translates to:
  /// **'Breast {side} started'**
  String trackerBreastSideStarted(String side);

  /// Label for a breastfeeding entry/timer, side is 'L' or 'R'
  ///
  /// In en, this message translates to:
  /// **'Breast {side}'**
  String trackerBreastSideLabel(String side);

  /// Label shown on the active-timer pill while a pump session is running
  ///
  /// In en, this message translates to:
  /// **'Pump Session'**
  String get trackerPumpSessionLabel;

  /// Label shown on the active-timer pill while a sleep session is running
  ///
  /// In en, this message translates to:
  /// **'Sleep Stream'**
  String get trackerSleepStreamLabel;

  /// Button label to stop the currently active timer
  ///
  /// In en, this message translates to:
  /// **'STOP'**
  String get trackerStopButton;

  /// Title of the feed-type picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Log a Feed'**
  String get trackerLogAFeedTitle;

  /// Subtitle of the feed-type picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Pick a logging category'**
  String get trackerPickLoggingCategory;

  /// Meta caption on the left-breastfeeding option in the feed picker sheet
  ///
  /// In en, this message translates to:
  /// **'Start Left'**
  String get trackerStartLeft;

  /// Meta caption on the right-breastfeeding option in the feed picker sheet
  ///
  /// In en, this message translates to:
  /// **'Start Right'**
  String get trackerStartRight;

  /// Meta caption on the bottle option in the feed picker sheet
  ///
  /// In en, this message translates to:
  /// **'Enter volume'**
  String get trackerEnterVolume;

  /// Meta caption on the solid food option in the feed picker sheet
  ///
  /// In en, this message translates to:
  /// **'Food name'**
  String get trackerFoodName;

  /// Title of the bottle feed volume entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Bottle Feed'**
  String get trackerBottleFeedTitle;

  /// Subtitle of the bottle feed volume entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'How much did baby drink?'**
  String get trackerHowMuchDidBabyDrink;

  /// Cancel button label used across tracker bottom sheets
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get trackerCancelButton;

  /// Title of the manual-entry sheet opened by long-pressing a breastfeeding tile
  ///
  /// In en, this message translates to:
  /// **'Add a feed'**
  String get trackerManualFeedTitle;

  /// Subtitle of the manual feed entry sheet
  ///
  /// In en, this message translates to:
  /// **'Log a feed that already happened'**
  String get trackerManualFeedSubtitle;

  /// Subtitle of the sheet asking whether to run a live timer or type the entry in by hand
  ///
  /// In en, this message translates to:
  /// **'How do you want to record this?'**
  String get trackerStartOrManualSubtitle;

  /// Option that starts a live running timer for a feed, sleep or pump
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get trackerStartTimerLabel;

  /// One-line hint under the Start timer option
  ///
  /// In en, this message translates to:
  /// **'Track it live from now'**
  String get trackerStartTimerHint;

  /// Option that opens the manual entry sheet to record something that already happened
  ///
  /// In en, this message translates to:
  /// **'Enter manually'**
  String get trackerEnterManuallyLabel;

  /// One-line hint under the Enter manually option
  ///
  /// In en, this message translates to:
  /// **'Already happened — set the time'**
  String get trackerEnterManuallyHint;

  /// Title of the manual-entry sheet opened by long-pressing the pump tile
  ///
  /// In en, this message translates to:
  /// **'Add a pump'**
  String get trackerManualPumpTitle;

  /// Subtitle of the manual pump entry sheet
  ///
  /// In en, this message translates to:
  /// **'Log a pumping session that already happened'**
  String get trackerManualPumpSubtitle;

  /// Title of the manual-entry sheet opened by long-pressing the sleep button
  ///
  /// In en, this message translates to:
  /// **'Add a sleep'**
  String get trackerManualSleepTitle;

  /// Subtitle of the manual sleep entry sheet
  ///
  /// In en, this message translates to:
  /// **'Log a nap that already happened'**
  String get trackerManualSleepSubtitle;

  /// Row showing the chosen start time in the manual entry sheet, e.g. 'Started Today 14:30'
  ///
  /// In en, this message translates to:
  /// **'Started {time}'**
  String trackerManualStartedAt(String time);

  /// Word used in the manual entry sheet when the chosen start time falls on the current day
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get trackerManualToday;

  /// Short suffix for the duration field in the manual entry sheet (minutes)
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get trackerManualMinutesSuffix;

  /// Confirm button in the manual entry sheet that saves the back-dated feed or sleep
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get trackerManualLogButton;

  /// Validation error when the manual entry duration is missing, zero, negative or over 24 hours
  ///
  /// In en, this message translates to:
  /// **'Enter a duration between 1 and 1440 minutes'**
  String get trackerManualDurationError;

  /// Save button label on the bottle feed bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Save Data'**
  String get trackerSaveDataButton;

  /// Validation error shown when an entered ml volume is out of range
  ///
  /// In en, this message translates to:
  /// **'Enter a volume between 1 and 500 ml'**
  String get trackerEnterVolumeRangeError;

  /// Title of the solid food entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Solid Food'**
  String get trackerSolidFoodTitle;

  /// Subtitle of the solid food entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'What did baby eat?'**
  String get trackerWhatDidBabyEat;

  /// Hint text for the solid food name text field
  ///
  /// In en, this message translates to:
  /// **'e.g. Mashed banana, porridge'**
  String get trackerSolidFoodHint;

  /// Save button label on the solid food bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Save Log'**
  String get trackerSaveLogButton;

  /// Title of the diaper change type picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Diaper Change'**
  String get trackerDiaperChangeTitle;

  /// Subtitle of the diaper change type picker bottom sheet
  ///
  /// In en, this message translates to:
  /// **'What kind was it?'**
  String get trackerWhatKindWasIt;

  /// Title of the pump volume entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Pumping Session Complete'**
  String get trackerPumpingSessionCompleteTitle;

  /// Subtitle of the pump volume entry bottom sheet, includes the session duration e.g. '5 min'
  ///
  /// In en, this message translates to:
  /// **'How much did you pump? · {duration}'**
  String trackerHowMuchDidYouPump(String duration);

  /// Button label to skip entering pump volume
  ///
  /// In en, this message translates to:
  /// **'Skip Volume'**
  String get trackerSkipVolumeButton;

  /// Save button label on the pump volume bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Confirm Save'**
  String get trackerConfirmSaveButton;

  /// Title of the growth measurement entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Log Growth'**
  String get trackerLogGrowthTitle;

  /// Subtitle of the growth measurement entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Which measurement are you adding?'**
  String get trackerWhichMeasurementAreYouAdding;

  /// Generic Save button label used in tracker bottom sheets
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get trackerSaveButton;

  /// Validation error shown when an entered growth measurement is out of range, e.g. 'Enter a Weight between 0.5 and 30.0 kg'
  ///
  /// In en, this message translates to:
  /// **'Enter a {metric} between {lo} and {hi} {unit}'**
  String trackerGrowthRangeError(
      String metric, String lo, String hi, String unit);

  /// Title of the temperature entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Log Temperature'**
  String get trackerLogTemperatureTitle;

  /// Subtitle of the temperature entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'What\'s baby\'s temperature?'**
  String get trackerWhatsBabysTemperature;

  /// Save button label on the temperature entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Log Temperature'**
  String get trackerLogTemperatureButton;

  /// Validation error shown when an entered temperature is out of clinical range
  ///
  /// In en, this message translates to:
  /// **'Enter a temperature between {lo} and {hi} °{unit}'**
  String trackerTemperatureRangeError(double lo, double hi, String unit);

  /// Title of the Cry Analyzer hero carousel slide on the home screen
  ///
  /// In en, this message translates to:
  /// **'Cry Analyzer'**
  String get homeSlideCryAnalyzerTitle;

  /// Subtitle of the Cry Analyzer hero carousel slide on the home screen
  ///
  /// In en, this message translates to:
  /// **'Understand your baby\'s cries with AI insights'**
  String get homeSlideCryAnalyzerSubtitle;

  /// CTA button label on the Cry Analyzer hero carousel slide
  ///
  /// In en, this message translates to:
  /// **'Analyze Now'**
  String get homeSlideCryAnalyzerButton;

  /// Title of the Baby Health Record hero carousel slide (image-only card, title used for semantics)
  ///
  /// In en, this message translates to:
  /// **'Baby Health Record'**
  String get homeSlideHealthRecordTitle;

  /// Title of the Baby Tracker hero carousel slide (image-only card, title used for semantics)
  ///
  /// In en, this message translates to:
  /// **'Baby Tracker'**
  String get homeSlideTrackerTitle;

  /// Label for the Diet Chart smart-tool shortcut on the home screen
  ///
  /// In en, this message translates to:
  /// **'Diet Chart'**
  String get homeQuickToolDietChart;

  /// Label for the Sounds smart-tool shortcut on the home screen
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get homeQuickToolSounds;

  /// Label for the Vaccination smart-tool shortcut on the home screen
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get homeQuickToolVaccination;

  /// Label for the Community smart-tool shortcut on the home screen
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get homeQuickToolCommunity;

  /// Label for the Milestones smart-tool shortcut on the home screen
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get homeQuickToolMilestones;

  /// Label for the Memories smart-tool shortcut on the home screen
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get homeQuickToolMemories;

  /// Greeting shown above the baby's name on the home screen header
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get homeGreetingHello;

  /// Fallback baby name shown on the home screen when no baby name is set
  ///
  /// In en, this message translates to:
  /// **'Your Baby'**
  String get homeDefaultBabyName;

  /// Fallback greeting shown in place of baby age when age is unknown
  ///
  /// In en, this message translates to:
  /// **'Welcome 👋'**
  String get homeWelcomeGreeting;

  /// Title of the sleep prediction card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Sleep Prediction'**
  String get homeSleepPredictionTitle;

  /// Default prompt text on the home screen sleep prediction card when no live sleep window data is available
  ///
  /// In en, this message translates to:
  /// **'Predict your baby\'s next sleep window with accuracy.'**
  String get homeSleepPredictionPromptDefault;

  /// Button label on the home screen sleep prediction card
  ///
  /// In en, this message translates to:
  /// **'View Sleep Prediction'**
  String get homeViewSleepPredictionButton;

  /// Section header title for the Smart Tools grid on the home screen
  ///
  /// In en, this message translates to:
  /// **'SMART TOOLS'**
  String get homeSmartToolsSectionTitle;

  /// Link label to view all items in a home screen section
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get homeSectionViewAll;

  /// Title of the Today's Rhythm activity band card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Today\'s Rhythm'**
  String get homeTodaysRhythmTitle;

  /// Time axis label for 12 AM on the Today's Rhythm activity band
  ///
  /// In en, this message translates to:
  /// **'12 AM'**
  String get homeTimeAxis12Am;

  /// Time axis label for 6 AM on the Today's Rhythm activity band
  ///
  /// In en, this message translates to:
  /// **'6 AM'**
  String get homeTimeAxis6Am;

  /// Time axis label for 12 PM on the Today's Rhythm activity band
  ///
  /// In en, this message translates to:
  /// **'12 PM'**
  String get homeTimeAxis12Pm;

  /// Time axis label for 6 PM on the Today's Rhythm activity band
  ///
  /// In en, this message translates to:
  /// **'6 PM'**
  String get homeTimeAxis6Pm;

  /// Section title for the Quick Log card on the home screen
  ///
  /// In en, this message translates to:
  /// **'QUICK LOG'**
  String get homeQuickLogSectionTitle;

  /// Title of the Feed quick-log card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get homeQuickLogFeedTitle;

  /// Title of the Sleep quick-log card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get homeQuickLogSleepTitle;

  /// Title of the Pump quick-log card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Pump'**
  String get homeQuickLogPumpTitle;

  /// Title of the Diaper quick-log card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Diaper'**
  String get homeQuickLogDiaperTitle;

  /// Count of times an activity was logged today, e.g. '1 time' or '3 times'
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 time} other{{count} times}}'**
  String homeQuickLogTimesCount(int count);

  /// Count of naps logged today on the home screen sleep quick-log card
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 nap} other{{count} naps}}'**
  String homeQuickLogNapsCount(int count);

  /// Title of the tip-of-the-day card on the home screen
  ///
  /// In en, this message translates to:
  /// **'Tip of the Day'**
  String get homeTipOfTheDayTitle;

  /// Button label to navigate to the full tracker screen from a home screen quick-log bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Open full tracker →'**
  String get homeOpenFullTrackerButton;

  /// Title of the quick-log feed bottom sheet on the home screen
  ///
  /// In en, this message translates to:
  /// **'Log a feed'**
  String get homeLogAFeedSheetTitle;

  /// Option label to log left-side breastfeeding in the quick feed sheet
  ///
  /// In en, this message translates to:
  /// **'Breastfeed — Left'**
  String get homeFeedOptionBreastLeft;

  /// Logged entry label for left-side breastfeeding
  ///
  /// In en, this message translates to:
  /// **'Breast Left'**
  String get homeFeedLabelBreastLeft;

  /// Option label to log right-side breastfeeding in the quick feed sheet
  ///
  /// In en, this message translates to:
  /// **'Breastfeed — Right'**
  String get homeFeedOptionBreastRight;

  /// Logged entry label for right-side breastfeeding
  ///
  /// In en, this message translates to:
  /// **'Breast Right'**
  String get homeFeedLabelBreastRight;

  /// Option label to log a bottle feed by entering ml in the quick feed sheet
  ///
  /// In en, this message translates to:
  /// **'Bottle — enter ml'**
  String get homeFeedOptionBottle;

  /// Title of the bottle feed amount entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Bottle feed'**
  String get homeBottleFeedSheetTitle;

  /// Logged entry label for a bottle feed
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get homeFeedLabelBottle;

  /// Option label to log solid food by entering a name in the quick feed sheet
  ///
  /// In en, this message translates to:
  /// **'Solid food — enter name'**
  String get homeFeedOptionSolid;

  /// Title of the solid food name entry bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Solid food'**
  String get homeSolidFoodSheetTitle;

  /// Hint text for the solid food name text field on the home screen quick-log sheet
  ///
  /// In en, this message translates to:
  /// **'e.g. Mashed banana'**
  String get homeSolidFoodHint;

  /// Logged entry label for a solid food feed
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get homeFeedLabelSolid;

  /// Title of the pump amount entry bottom sheet on the home screen
  ///
  /// In en, this message translates to:
  /// **'Log pumping'**
  String get homeLogPumpingSheetTitle;

  /// Logged entry label for a pump session
  ///
  /// In en, this message translates to:
  /// **'Pump'**
  String get homePumpLabel;

  /// Title of the diaper change type bottom sheet on the home screen
  ///
  /// In en, this message translates to:
  /// **'Log a diaper change'**
  String get homeLogDiaperSheetTitle;

  /// Diaper change kind option: wet
  ///
  /// In en, this message translates to:
  /// **'Wet'**
  String get homeDiaperKindWet;

  /// Diaper change kind option: dirty
  ///
  /// In en, this message translates to:
  /// **'Dirty'**
  String get homeDiaperKindDirty;

  /// Diaper change kind option: mixed
  ///
  /// In en, this message translates to:
  /// **'Mixed'**
  String get homeDiaperKindMixed;

  /// Logged entry label for a diaper change
  ///
  /// In en, this message translates to:
  /// **'Diaper'**
  String get homeDiaperLabel;

  /// Validation error when the entered ml amount is out of range in a home screen quick-log sheet
  ///
  /// In en, this message translates to:
  /// **'Enter a volume between 1 and 500 ml'**
  String get homeAmountVolumeError;

  /// Generic Save button label used in home screen quick-log bottom sheets
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get homeGenericSaveButton;

  /// Snackbar message shown after logging a home-screen quick-log entry that has a note, e.g. 'Bottle · 120 ml logged'
  ///
  /// In en, this message translates to:
  /// **'{label} · {note} logged'**
  String homeEntryLoggedWithNote(String label, String note);

  /// Snackbar message shown after logging a home-screen quick-log entry with no note, e.g. 'Diaper logged'
  ///
  /// In en, this message translates to:
  /// **'{label} logged'**
  String homeEntryLogged(String label);

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Follow a bedtime routine to help your baby sleep faster.'**
  String get homeTipDailyRoutine;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Tummy time while awake builds strong neck and shoulder muscles.'**
  String get homeTipTummyTime;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Respond to early hunger cues — rooting and hand-sucking come before crying.'**
  String get homeTipHungerCues;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'A calm, dim room at night helps your baby learn day from night.'**
  String get homeTipDimRoom;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Talk and sing to your baby often — it builds language from day one.'**
  String get homeTipTalkSing;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Burp your baby halfway through and after every feed to reduce gas.'**
  String get homeTipBurping;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Watch wake windows: an overtired baby finds it harder to fall asleep.'**
  String get homeTipWakeWindows;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Skin-to-skin contact soothes your baby and helps regulate temperature.'**
  String get homeTipSkinToSkin;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Sterilise bottles and wash hands before preparing every feed.'**
  String get homeTipSterilise;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Track wet diapers — 6 or more a day usually means baby is feeding well.'**
  String get homeTipWetDiapers;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Never add cereal to a bottle unless your paediatrician advises it.'**
  String get homeTipCereal;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Read to your baby daily — even newborns love the rhythm of your voice.'**
  String get homeTipReadDaily;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Offer one new food at a time and wait 3 days before the next.'**
  String get homeTipOneFoodAtATime;

  /// Daily parenting tip shown on the home screen tip-of-the-day card
  ///
  /// In en, this message translates to:
  /// **'Keep the crib bare: no pillows, blankets or toys for safe sleep.'**
  String get homeTipBareCrib;

  /// Bottom navigation bar item label: Home
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get bottomNavHome;

  /// Bottom navigation bar item label: Cry (cry analyzer)
  ///
  /// In en, this message translates to:
  /// **'Cry'**
  String get bottomNavCry;

  /// Bottom navigation bar item label: Quick Log
  ///
  /// In en, this message translates to:
  /// **'Quick Log'**
  String get bottomNavQuickLog;

  /// Bottom navigation bar item label: Reminders
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get bottomNavReminders;

  /// Bottom navigation bar item label: Profile
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get bottomNavProfile;

  /// Validation error shown when the entered phone number is not 10 digits on the phone OTP login screen
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit mobile number'**
  String get phoneOtpInvalidNumber;

  /// Confirmation snackbar shown after an OTP code is sent to the given phone number
  ///
  /// In en, this message translates to:
  /// **'Code sent to +91 {phone}'**
  String phoneOtpCodeSentTo(String phone);

  /// Screen title shown during the OTP entry stage of phone login
  ///
  /// In en, this message translates to:
  /// **'Enter the code'**
  String get phoneOtpEnterCodeTitle;

  /// Screen title shown during the phone number entry stage of phone login
  ///
  /// In en, this message translates to:
  /// **'Login with phone'**
  String get phoneOtpLoginTitle;

  /// Subtitle shown during the OTP entry stage, confirming the phone number the code was sent to
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to +91 {phone}'**
  String phoneOtpSentCodeSubtitle(String phone);

  /// Subtitle shown during the phone number entry stage of phone login
  ///
  /// In en, this message translates to:
  /// **'We\'ll text you a 6-digit code to verify your number.'**
  String get phoneOtpLoginSubtitle;

  /// Hint text for the phone number text field on the phone OTP login screen
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get phoneOtpMobileNumberHint;

  /// Button label to send the OTP code to the entered phone number
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get phoneOtpSendCodeButton;

  /// Button label to verify the entered OTP code and continue
  ///
  /// In en, this message translates to:
  /// **'Verify & Continue'**
  String get phoneOtpVerifyContinueButton;

  /// Countdown label shown while the resend-code cooldown is active
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String phoneOtpResendCodeInSeconds(int seconds);

  /// Button label to resend the OTP code once the cooldown has expired
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get phoneOtpResendCodeButton;

  /// Button label to go back and change the entered phone number
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get phoneOtpChangeNumberButton;

  /// Snackbar message shown when the user taps Forgot password without entering an email first
  ///
  /// In en, this message translates to:
  /// **'Enter your email above, then tap Forgot password.'**
  String get authEnterEmailFirst;

  /// Snackbar message shown after requesting a password reset, deliberately generic to avoid leaking account existence
  ///
  /// In en, this message translates to:
  /// **'If an account exists for that email, a reset link has been sent.'**
  String get authResetLinkSentIfExists;

  /// Snackbar message shown when the forgot-password request fails
  ///
  /// In en, this message translates to:
  /// **'Could not send reset email. Please try again.'**
  String get authResetEmailFailed;

  /// Label/hint for the name field on the sign-up form
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get authYourNameLabel;

  /// Example placeholder hint for the name field on the sign-up form
  ///
  /// In en, this message translates to:
  /// **'e.g. Priya Sharma'**
  String get authYourNameHint;

  /// Validation error shown when the name field is left empty on sign-up
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get authNameRequiredError;

  /// Label/hint for the email field on the auth form
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get authEmailAddressLabel;

  /// Example placeholder hint for the email field on the auth form
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get authEmailAddressHint;

  /// Validation error shown when the email field is left empty
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get authEmailRequiredError;

  /// Validation error shown when the entered email does not contain an @ symbol
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get authEmailInvalidError;

  /// Label/hint for the password field on the auth form
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPasswordLabel;

  /// Example placeholder hint for the password field on the auth form
  ///
  /// In en, this message translates to:
  /// **'Min. 6 characters'**
  String get authPasswordHint;

  /// Validation error shown when the password field is left empty
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get authPasswordRequiredError;

  /// Validation error shown when the entered password is shorter than 8 characters
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get authPasswordTooShortError;

  /// Validation error shown when the entered password lacks both a letter and a number
  ///
  /// In en, this message translates to:
  /// **'Password must contain a letter and a number'**
  String get authPasswordComplexityError;

  /// Tappable link label to trigger the forgot-password flow on the sign-in form
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPasswordLink;

  /// Primary CTA button label / toggle label for signing in
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get authSignInButton;

  /// Primary CTA button label / toggle label for signing up
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get authSignUpButton;

  /// Divider label shown between the primary auth form and the social login row
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get authOrContinueWith;

  /// Label under the Google social login button
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get authSocialGoogle;

  /// Label under the Phone social login button
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get authSocialPhone;

  /// Label under the Apple social login button
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get authSocialApple;

  /// Prompt text shown when in sign-in mode, followed by a Sign Up link
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get authNoAccountPrompt;

  /// Prompt text shown when in sign-up mode, followed by a Sign In link
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get authHaveAccountPrompt;

  /// Tappable link label to continue with a demo login (debug builds only)
  ///
  /// In en, this message translates to:
  /// **'Continue as Demo'**
  String get authContinueAsDemo;

  /// Snackbar message shown when Google sign-in returns no ID token due to missing configuration
  ///
  /// In en, this message translates to:
  /// **'Google sign-in unavailable — missing configuration.'**
  String get authGoogleSignInUnavailable;

  /// Snackbar message shown when Google sign-in fails unexpectedly
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again.'**
  String get authGoogleSignInFailed;

  /// Snackbar message shown when Apple sign-in fails
  ///
  /// In en, this message translates to:
  /// **'Apple sign-in failed. Please try again.'**
  String get authAppleSignInFailed;

  /// Toast shown when the baby photo picker fails to open on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Could not open photo picker'**
  String get babyDetailsPhotoPickerError;

  /// Validation error shown when submitting the baby details form without a date of birth
  ///
  /// In en, this message translates to:
  /// **'Please select your baby date of birth'**
  String get babyDetailsSelectDobError;

  /// Validation error shown when submitting the baby details form without a gender
  ///
  /// In en, this message translates to:
  /// **'Please select your baby gender'**
  String get babyDetailsSelectGenderError;

  /// Fallback baby name used when the user leaves the baby name field blank on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Your Baby'**
  String get babyDetailsDefaultBabyName;

  /// Toast shown when saving the baby details form fails unexpectedly
  ///
  /// In en, this message translates to:
  /// **'Could not save. Please try again.'**
  String get babyDetailsSaveError;

  /// App bar title on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Tell us about your baby'**
  String get babyDetailsAppBarTitle;

  /// App bar subtitle on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Let\'s personalize your little one\'s journey'**
  String get babyDetailsAppBarSubtitle;

  /// Field label for the baby name input on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Baby name (optional)'**
  String get babyDetailsNameLabel;

  /// Hint text for the baby name input on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Mila'**
  String get babyDetailsNameHint;

  /// Field label for the birth date picker on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Birth date'**
  String get babyDetailsBirthDateLabel;

  /// Placeholder shown before a birth date is selected on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get babyDetailsSelectDatePlaceholder;

  /// Section heading for the gender selector on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get babyDetailsGenderLabel;

  /// Gender option label: boy
  ///
  /// In en, this message translates to:
  /// **'Boy'**
  String get babyDetailsGenderBoy;

  /// Gender option label: girl
  ///
  /// In en, this message translates to:
  /// **'Girl'**
  String get babyDetailsGenderGirl;

  /// Section heading for the optional twins toggle on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Twins'**
  String get babyDetailsTwinsLabel;

  /// Helper text under the Twins heading explaining what the toggle means
  ///
  /// In en, this message translates to:
  /// **'Is your baby a twin?'**
  String get babyDetailsTwinsQuestion;

  /// Twins option: yes, this baby is a twin
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get babyDetailsTwinsYes;

  /// Twins option: no, this baby is not a twin
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get babyDetailsTwinsNo;

  /// Section heading for the optional blood group picker on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get babyDetailsBloodGroupLabel;

  /// Placeholder shown in the blood group picker when no blood group has been chosen
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get babyDetailsBloodGroupPlaceholder;

  /// Option in the blood group picker that clears a previously selected blood group
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get babyDetailsBloodGroupNotSet;

  /// Section heading for the dimensions (height/weight/head) fields on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Dimensions'**
  String get babyDetailsDimensionsLabel;

  /// Tag shown next to the Dimensions heading indicating the section is optional
  ///
  /// In en, this message translates to:
  /// **'(optional)'**
  String get babyDetailsOptionalTag;

  /// Field title for the height input on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get babyDetailsHeightLabel;

  /// Field title for the weight input on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get babyDetailsWeightLabel;

  /// Field title for the head circumference input on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Head circumference'**
  String get babyDetailsHeadCircumferenceLabel;

  /// Unit label for centimetres on the baby details screen dimension fields
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get babyDetailsUnitCm;

  /// Unit label for kilograms in the weight-unit dropdown on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get babyDetailsUnitKg;

  /// Unit label for pounds in the weight-unit dropdown on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'lbs'**
  String get babyDetailsUnitLbs;

  /// Placeholder hint text for empty dimension (height/weight/head) input fields on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'--'**
  String get babyDetailsDimensionPlaceholder;

  /// Label of the primary save button on the baby details screen
  ///
  /// In en, this message translates to:
  /// **'Save all details'**
  String get babyDetailsSaveButton;

  /// Label of the button to skip filling in baby details
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get babyDetailsSkipButton;

  /// Heading on the language selection screen
  ///
  /// In en, this message translates to:
  /// **'Choose Your Language'**
  String get languageChooseYourLanguageTitle;

  /// Subtitle under the heading on the language selection screen
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in Settings.'**
  String get languageChangeAnytimeInSettings;

  /// Hint text for the language search field
  ///
  /// In en, this message translates to:
  /// **'Search languages'**
  String get languageSearchHint;

  /// Empty state title when a language search matches nothing
  ///
  /// In en, this message translates to:
  /// **'No languages found'**
  String get languageNoLanguagesFound;

  /// Empty state subtitle when a language search matches nothing
  ///
  /// In en, this message translates to:
  /// **'Try searching with different keywords'**
  String get languageTrySearchingDifferentKeywords;

  /// Section header for the recommended language on the language selection screen
  ///
  /// In en, this message translates to:
  /// **'RECOMMENDED'**
  String get languageRecommendedSectionTitle;

  /// Section header for Indian languages on the language selection screen
  ///
  /// In en, this message translates to:
  /// **'INDIAN LANGUAGES'**
  String get languageIndianLanguagesSectionTitle;

  /// Count label showing number of Indian languages available
  ///
  /// In en, this message translates to:
  /// **'{count} languages'**
  String languageCountLanguages(int count);

  /// Section header for country languages on the language selection screen
  ///
  /// In en, this message translates to:
  /// **'COUNTRY LANGUAGES'**
  String get languageCountryLanguagesSectionTitle;

  /// Count label showing number of country languages available
  ///
  /// In en, this message translates to:
  /// **'{count} countries'**
  String languageCountCountries(int count);

  /// Toggle label to collapse an expanded language list
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get languageShowLess;

  /// Toggle label to expand and show more Indian languages
  ///
  /// In en, this message translates to:
  /// **'+{count} more languages'**
  String languageMoreLanguagesCount(int count);

  /// Subtitle shown on the 'more Indian languages' toggle row
  ///
  /// In en, this message translates to:
  /// **'Indian Languages'**
  String get languageIndianLanguagesLabel;

  /// Toggle label to expand and show more country languages
  ///
  /// In en, this message translates to:
  /// **'+{count} more countries'**
  String languageMoreCountriesCount(int count);

  /// Subtitle shown on the 'more country languages' toggle row
  ///
  /// In en, this message translates to:
  /// **'Country Languages'**
  String get languageCountryLanguagesLabel;

  /// Button label to confirm the selected language and continue
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get languageContinueButton;

  /// Title of the dialog shown when tapping to see more Indian languages
  ///
  /// In en, this message translates to:
  /// **'More Indian Languages'**
  String get languageMoreIndianLanguagesDialogTitle;

  /// Body text of the more-Indian-languages dialog
  ///
  /// In en, this message translates to:
  /// **'Additional Indian languages will be available soon!'**
  String get languageMoreIndianLanguagesDialogBody;

  /// Title of the dialog shown when tapping to see more countries
  ///
  /// In en, this message translates to:
  /// **'More Countries'**
  String get languageMoreCountriesDialogTitle;

  /// Body text of the more-countries dialog
  ///
  /// In en, this message translates to:
  /// **'Additional countries will be available soon!'**
  String get languageMoreCountriesDialogBody;

  /// OK button label used in the language screen dialogs
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get languageOkButton;

  /// Admin screen tab label: Dashboard
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get adminTabDashboard;

  /// Admin screen tab label: Users
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminTabUsers;

  /// Admin screen tab label: Messages
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get adminTabMessages;

  /// Admin screen tab label: Prompts
  ///
  /// In en, this message translates to:
  /// **'Prompts'**
  String get adminTabPrompts;

  /// Admin screen tab label: Samples
  ///
  /// In en, this message translates to:
  /// **'Samples'**
  String get adminTabSamples;

  /// Admin screen tab label: Tools
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get adminTabTools;

  /// App bar title on the admin screen
  ///
  /// In en, this message translates to:
  /// **'Admin Panel'**
  String get adminPanelTitle;

  /// Title shown when a non-admin user opens the admin screen
  ///
  /// In en, this message translates to:
  /// **'No Access'**
  String get adminNoAccessTitle;

  /// Body text shown when a non-admin user opens the admin screen
  ///
  /// In en, this message translates to:
  /// **'Admin access required'**
  String get adminAccessRequiredBody;

  /// Dashboard stat card label: total users
  ///
  /// In en, this message translates to:
  /// **'Total Users'**
  String get adminStatTotalUsers;

  /// Dashboard stat card label: active users
  ///
  /// In en, this message translates to:
  /// **'Active Users'**
  String get adminStatActiveUsers;

  /// Dashboard stat card label: messages
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get adminStatMessages;

  /// Dashboard stat card label: cry analyses
  ///
  /// In en, this message translates to:
  /// **'Cry Analyses'**
  String get adminStatCryAnalyses;

  /// Dashboard stat card label: prompts
  ///
  /// In en, this message translates to:
  /// **'Prompts'**
  String get adminStatPrompts;

  /// Dashboard stat card label: cry samples
  ///
  /// In en, this message translates to:
  /// **'Cry Samples'**
  String get adminStatCrySamples;

  /// Heading on the admin dashboard hero card
  ///
  /// In en, this message translates to:
  /// **'Admin Dashboard'**
  String get adminDashboardHeading;

  /// Subtitle on the admin dashboard hero card
  ///
  /// In en, this message translates to:
  /// **'One Baby Platform Overview'**
  String get adminPlatformOverviewSubtitle;

  /// Section heading above the admin dashboard stat grid
  ///
  /// In en, this message translates to:
  /// **'Platform Stats'**
  String get adminPlatformStatsHeading;

  /// Hint text for the search field on the admin Users tab
  ///
  /// In en, this message translates to:
  /// **'Search users…'**
  String get adminSearchUsersHint;

  /// Role filter chip label: all users
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get adminFilterAll;

  /// Role filter chip label: admins only
  ///
  /// In en, this message translates to:
  /// **'Admins'**
  String get adminFilterAdmins;

  /// Role filter chip label: regular users only
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminFilterUsers;

  /// Role filter chip label: banned users only
  ///
  /// In en, this message translates to:
  /// **'Banned'**
  String get adminFilterBanned;

  /// Empty state message on the admin Users tab
  ///
  /// In en, this message translates to:
  /// **'No users found'**
  String get adminNoUsersFound;

  /// Snackbar message shown when an admin action fails, includes the raw error text
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String adminErrorWithMessage(String message);

  /// Title of the confirm-delete-user dialog
  ///
  /// In en, this message translates to:
  /// **'Delete User'**
  String get adminDeleteUserTitle;

  /// Body of the confirm-delete-user dialog, includes the user's display name or email
  ///
  /// In en, this message translates to:
  /// **'Delete {name}? This cannot be undone.'**
  String adminDeleteUserBody(String name);

  /// Cancel button label used across admin screen dialogs
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get adminCancelButton;

  /// Delete button label used across admin screen dialogs and menus
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get adminDeleteButton;

  /// Fallback label shown when a user or sample has no known name/label
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get adminUnknownLabel;

  /// Badge label shown on a user card for admin users
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminBadgeAdmin;

  /// Badge label shown on a user card for banned users
  ///
  /// In en, this message translates to:
  /// **'Banned'**
  String get adminBadgeBanned;

  /// Popup menu action to promote a user to admin
  ///
  /// In en, this message translates to:
  /// **'Make Admin'**
  String get adminMakeAdminAction;

  /// Popup menu action to demote an admin to regular user
  ///
  /// In en, this message translates to:
  /// **'Remove Admin'**
  String get adminRemoveAdminAction;

  /// Popup menu action to unban a banned user
  ///
  /// In en, this message translates to:
  /// **'Unban User'**
  String get adminUnbanUserAction;

  /// Popup menu action to ban a user
  ///
  /// In en, this message translates to:
  /// **'Ban User'**
  String get adminBanUserAction;

  /// Count label shown in the messages tab select-mode bar
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String adminSelectedCount(int count);

  /// Count label showing total messages on the admin Messages tab
  ///
  /// In en, this message translates to:
  /// **'{count} messages'**
  String adminMessagesCount(int count);

  /// Button label to enter multi-select mode on the admin Messages tab
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get adminSelectAction;

  /// Empty state message on the admin Messages tab
  ///
  /// In en, this message translates to:
  /// **'No messages'**
  String get adminNoMessages;

  /// Title of the confirm-delete-message dialog
  ///
  /// In en, this message translates to:
  /// **'Delete Message'**
  String get adminDeleteMessageTitle;

  /// Body of the confirm-delete-message dialog
  ///
  /// In en, this message translates to:
  /// **'Delete this message? This cannot be undone.'**
  String get adminDeleteMessageBody;

  /// Title of the confirm-bulk-delete-messages dialog
  ///
  /// In en, this message translates to:
  /// **'Delete Messages'**
  String get adminDeleteMessagesTitle;

  /// Body of the confirm-bulk-delete-messages dialog
  ///
  /// In en, this message translates to:
  /// **'Delete {count} messages?'**
  String adminDeleteMessagesBody(int count);

  /// Badge label shown on a message card for assistant messages
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get adminBadgeAi;

  /// Badge label shown on a message card for user messages
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get adminBadgeUser;

  /// Count label showing total prompts on the admin Prompts tab
  ///
  /// In en, this message translates to:
  /// **'{count} prompts'**
  String adminPromptsCount(int count);

  /// Button label to create a new prompt or cry sample on the admin screen
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get adminNewButton;

  /// Empty state message on the admin Prompts tab
  ///
  /// In en, this message translates to:
  /// **'No prompts'**
  String get adminNoPrompts;

  /// Title of the edit-prompt dialog
  ///
  /// In en, this message translates to:
  /// **'Edit Prompt'**
  String get adminEditPromptTitle;

  /// Title of the create-prompt dialog
  ///
  /// In en, this message translates to:
  /// **'New Prompt'**
  String get adminNewPromptTitle;

  /// Label for the prompt name text field
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminNameFieldLabel;

  /// Label for the prompt content text field
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get adminContentFieldLabel;

  /// Generic Save button label used across admin screen dialogs
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get adminSaveButton;

  /// Title of the confirm-delete-prompt dialog
  ///
  /// In en, this message translates to:
  /// **'Delete Prompt'**
  String get adminDeletePromptTitle;

  /// Body of the confirm-delete-prompt dialog, includes the prompt's name
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"?'**
  String adminDeletePromptBody(String name);

  /// Fallback text used in place of a prompt's name when it has none, in the delete confirmation body
  ///
  /// In en, this message translates to:
  /// **'this prompt'**
  String get adminThisPromptFallback;

  /// Fallback name shown on a prompt card when the prompt has no name
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get adminUntitledLabel;

  /// Badge label shown on a prompt card when the prompt is active
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get adminBadgeActive;

  /// Count label showing total cry samples on the admin Samples tab
  ///
  /// In en, this message translates to:
  /// **'{count} samples'**
  String adminSamplesCount(int count);

  /// Empty state message on the admin Samples tab
  ///
  /// In en, this message translates to:
  /// **'No cry samples'**
  String get adminNoCrySamples;

  /// Title of the edit-cry-sample dialog
  ///
  /// In en, this message translates to:
  /// **'Edit Sample'**
  String get adminEditSampleTitle;

  /// Title of the create-cry-sample dialog
  ///
  /// In en, this message translates to:
  /// **'New Cry Sample'**
  String get adminNewCrySampleTitle;

  /// Label for the cry sample label text field
  ///
  /// In en, this message translates to:
  /// **'Label (e.g. Hunger)'**
  String get adminLabelFieldHint;

  /// Label for the cry sample audio URL text field
  ///
  /// In en, this message translates to:
  /// **'Audio URL'**
  String get adminAudioUrlFieldLabel;

  /// Label for the cry sample notes text field
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get adminNotesFieldLabel;

  /// Title of the confirm-delete-cry-sample dialog
  ///
  /// In en, this message translates to:
  /// **'Delete Sample'**
  String get adminDeleteSampleTitle;

  /// Body of the confirm-delete-cry-sample dialog, includes the sample's label
  ///
  /// In en, this message translates to:
  /// **'Delete \"{label}\"?'**
  String adminDeleteSampleBody(String label);

  /// Fallback text used in place of a cry sample's label when it has none, in the delete confirmation body
  ///
  /// In en, this message translates to:
  /// **'this sample'**
  String get adminThisSampleFallback;

  /// Description text on the admin Tools tab explaining the tool visibility toggles
  ///
  /// In en, this message translates to:
  /// **'Toggle tool visibility for all users'**
  String get adminToggleToolVisibilityBody;

  /// Snackbar message shown after successfully saving hidden tool visibility settings
  ///
  /// In en, this message translates to:
  /// **'Hidden tools saved'**
  String get adminHiddenToolsSaved;

  /// Snackbar message shown when saving hidden tool visibility settings fails, includes the raw error text
  ///
  /// In en, this message translates to:
  /// **'Failed to save hidden tools: {message}'**
  String adminSaveHiddenToolsFailed(String message);

  /// Default tool label on the admin Tools tab: Cry Analyzer
  ///
  /// In en, this message translates to:
  /// **'Cry Analyzer'**
  String get adminDefaultToolCryAnalyzer;

  /// Default tool label on the admin Tools tab: Sleep Tracker
  ///
  /// In en, this message translates to:
  /// **'Sleep Tracker'**
  String get adminDefaultToolSleepTracker;

  /// Default tool label on the admin Tools tab: Daily Tracker
  ///
  /// In en, this message translates to:
  /// **'Daily Tracker'**
  String get adminDefaultToolDailyTracker;

  /// Default tool label on the admin Tools tab: Vaccination
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get adminDefaultToolVaccination;

  /// Default tool label on the admin Tools tab: Reminders
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get adminDefaultToolReminders;

  /// Default tool label on the admin Tools tab: Memories
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get adminDefaultToolMemories;

  /// Default tool label on the admin Tools tab: Community
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get adminDefaultToolCommunity;

  /// Default tool label on the admin Tools tab: Soothing Sounds
  ///
  /// In en, this message translates to:
  /// **'Soothing Sounds'**
  String get adminDefaultToolSoothingSounds;

  /// Default tool label on the admin Tools tab: Tips & Advice
  ///
  /// In en, this message translates to:
  /// **'Tips & Advice'**
  String get adminDefaultToolTipsAdvice;

  /// Default tool label on the admin Tools tab: Water Tracker
  ///
  /// In en, this message translates to:
  /// **'Water Tracker'**
  String get adminDefaultToolWaterTracker;

  /// App bar title on the notifications screen
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsScreenTitle;

  /// Relative time label shown for a notification created less than a minute ago
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get notificationsTimeJustNow;

  /// Relative time label shown for a notification created a number of minutes ago
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String notificationsTimeMinutesAgo(int minutes);

  /// Relative time label shown for a notification created a number of hours ago
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String notificationsTimeHoursAgo(int hours);

  /// Relative time label shown for a notification created exactly one day ago
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get notificationsTimeYesterday;

  /// Relative time label shown for a notification created a number of days ago
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String notificationsTimeDaysAgo(int days);

  /// Relative time label shown for a notification created a number of weeks ago
  ///
  /// In en, this message translates to:
  /// **'{weeks}w ago'**
  String notificationsTimeWeeksAgo(int weeks);

  /// Title shown on the notifications screen empty state
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notificationsEmptyTitle;

  /// Body text shown on the notifications screen empty state
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up! We\'ll notify you about reminders, milestones, and helpful tips.'**
  String get notificationsEmptyBody;

  /// Button label on the notifications screen empty state to navigate to the reminders screen
  ///
  /// In en, this message translates to:
  /// **'Set a Reminder'**
  String get notificationsSetReminderButton;

  /// Title shown on the notifications screen error state
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load notifications'**
  String get notificationsErrorTitle;

  /// Body text shown on the notifications screen error state
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again.'**
  String get notificationsErrorBody;

  /// Button label on the notifications screen error state to retry loading
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get notificationsTryAgainButton;

  /// App bar title on the community screen
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get communityScreenTitle;

  /// Community screen category tab label: 0-3 months
  ///
  /// In en, this message translates to:
  /// **'0–3 months'**
  String get communityCategoryZeroToThreeMonths;

  /// Community screen category tab label: 3-6 months
  ///
  /// In en, this message translates to:
  /// **'3–6 months'**
  String get communityCategoryThreeToSixMonths;

  /// Community screen category tab label: 6-12 months
  ///
  /// In en, this message translates to:
  /// **'6–12 months'**
  String get communityCategorySixToTwelveMonths;

  /// Community screen category tab label: Sleep
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get communityCategorySleep;

  /// Error message shown on the community screen when posts fail to load
  ///
  /// In en, this message translates to:
  /// **'Could not load community'**
  String get communityLoadError;

  /// Hint text for the post composer text field on the community screen
  ///
  /// In en, this message translates to:
  /// **'Type something...'**
  String get communityComposerHint;

  /// Snackbar message shown when posting a community message fails
  ///
  /// In en, this message translates to:
  /// **'Could not post — try again'**
  String get communityPostFailed;

  /// Toggle label to collapse expanded replies on a community post
  ///
  /// In en, this message translates to:
  /// **'Hide replies'**
  String get communityHideReplies;

  /// Toggle label to expand and view additional replies on a community post
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{View 1 more reply} other{View {count} more replies}}'**
  String communityViewMoreReplies(int count);

  /// Name shown on a community post when the author has no public name
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get communityAnonymousName;

  /// Post menu item that deletes the viewer's own community post
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get communityMenuDelete;

  /// Post menu item that reports someone else's community post
  ///
  /// In en, this message translates to:
  /// **'Report post'**
  String get communityMenuReport;

  /// Post menu item that hides all posts from that post's author
  ///
  /// In en, this message translates to:
  /// **'Block this user'**
  String get communityMenuBlock;

  /// Title of the dialog confirming deletion of a community post
  ///
  /// In en, this message translates to:
  /// **'Delete this post?'**
  String get communityDeleteConfirmTitle;

  /// Snackbar shown after reporting a community post
  ///
  /// In en, this message translates to:
  /// **'Thanks for reporting. We\'ll review this post.'**
  String get communityReportedToast;

  /// Snackbar shown after blocking a community user
  ///
  /// In en, this message translates to:
  /// **'You won\'t see posts from this user anymore.'**
  String get communityBlockedToast;

  /// Title of the community rules dialog shown before a user posts for the first time
  ///
  /// In en, this message translates to:
  /// **'Community rules'**
  String get communityRulesTitle;

  /// Community rules the user must accept before posting (App Store guideline 1.2: no objectionable content)
  ///
  /// In en, this message translates to:
  /// **'This is a kind, supportive space for parents. By posting, you agree not to share abusive, hateful, sexual or harassing content, or spam. Posts that break these rules are removed, and you can report or block anyone who breaks them.'**
  String get communityRulesBody;

  /// Button accepting the community rules
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get communityRulesAgree;

  /// Shown when the server's content filter rejects a community post; the text is kept so the user can edit it
  ///
  /// In en, this message translates to:
  /// **'Your post contains language that isn\'t allowed here. Please edit it and try again.'**
  String get communityPostRejected;

  /// Button to retry loading the community feed after it failed
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get communityRetryButton;

  /// Shown when a community tab has no posts yet
  ///
  /// In en, this message translates to:
  /// **'No posts here yet. Be the first to say hello!'**
  String get communityEmptyState;

  /// Hint text for the search field on the global search screen
  ///
  /// In en, this message translates to:
  /// **'Search tools, tips, screens…'**
  String get searchScreenHint;

  /// Title shown on the search screen before the user has typed a query
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get searchEmptyStateTitle;

  /// Subtitle shown on the search screen before the user has typed a query
  ///
  /// In en, this message translates to:
  /// **'Search tools, screens, and helpful tips all in one place.'**
  String get searchEmptyStateSubtitle;

  /// Suggested search keyword chip: Sleep
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get searchSuggestionSleep;

  /// Suggested search keyword chip: Feed
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get searchSuggestionFeed;

  /// Suggested search keyword chip: Cry
  ///
  /// In en, this message translates to:
  /// **'Cry'**
  String get searchSuggestionCry;

  /// Suggested search keyword chip: Vaccine
  ///
  /// In en, this message translates to:
  /// **'Vaccine'**
  String get searchSuggestionVaccine;

  /// Suggested search keyword chip: Sounds
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get searchSuggestionSounds;

  /// Suggested search keyword chip: Tips
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get searchSuggestionTips;

  /// Title shown on the search screen when no results match the entered query
  ///
  /// In en, this message translates to:
  /// **'No results for \"{query}\"'**
  String searchNoResultsForQuery(String query);

  /// Subtitle shown on the search screen when no results match the entered query
  ///
  /// In en, this message translates to:
  /// **'Try different keywords or browse All Tools.'**
  String get searchNoResultsHint;

  /// Button label to navigate to the All Tools screen from the no-results state
  ///
  /// In en, this message translates to:
  /// **'Browse All Tools'**
  String get searchBrowseAllToolsButton;

  /// Title of the Cry Analyzer entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Cry Analyzer'**
  String get searchItemCryAnalyzerTitle;

  /// Subtitle of the Cry Analyzer entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Identify what your baby\'s cry means'**
  String get searchItemCryAnalyzerSubtitle;

  /// Title of the Sleep Tracker entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Sleep Tracker'**
  String get searchItemSleepTrackerTitle;

  /// Subtitle of the Sleep Tracker entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Log and monitor every sleep session'**
  String get searchItemSleepTrackerSubtitle;

  /// Title of the Sleep Analysis entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Sleep Analysis'**
  String get searchItemSleepAnalysisTitle;

  /// Subtitle of the Sleep Analysis entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Charts and insights from your sleep data'**
  String get searchItemSleepAnalysisSubtitle;

  /// Title of the Sleep Prediction entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Sleep Prediction'**
  String get searchItemSleepPredictionTitle;

  /// Subtitle of the Sleep Prediction entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'AI-powered next sleep window prediction'**
  String get searchItemSleepPredictionSubtitle;

  /// Title of the Feed Tracker entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Feed Tracker'**
  String get searchItemFeedTrackerTitle;

  /// Subtitle of the Feed Tracker entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Track bottle feeds, solids and water'**
  String get searchItemFeedTrackerSubtitle;

  /// Title of the Breastfeeding entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding'**
  String get searchItemBreastfeedingTitle;

  /// Subtitle of the Breastfeeding entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Time and log breastfeeding sessions'**
  String get searchItemBreastfeedingSubtitle;

  /// Title of the Water Tracker entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Water Tracker'**
  String get searchItemWaterTrackerTitle;

  /// Subtitle of the Water Tracker entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Monitor your daily water and hydration'**
  String get searchItemWaterTrackerSubtitle;

  /// Title of the Vaccination entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get searchItemVaccinationTitle;

  /// Subtitle of the Vaccination entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Immunization schedule and tracking'**
  String get searchItemVaccinationSubtitle;

  /// Title of the Diet Chart entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Diet Chart'**
  String get searchItemDietChartTitle;

  /// Subtitle of the Diet Chart entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Age-appropriate food introductions'**
  String get searchItemDietChartSubtitle;

  /// Title of the Memories entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get searchItemMemoriesTitle;

  /// Subtitle of the Memories entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Capture milestones and cherished moments'**
  String get searchItemMemoriesSubtitle;

  /// Title of the Sounds entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get searchItemSoundsTitle;

  /// Subtitle of the Sounds entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'White noise and lullabies for your baby'**
  String get searchItemSoundsSubtitle;

  /// Title of the Tips & Help entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Tips & Help'**
  String get searchItemTipsHelpTitle;

  /// Subtitle of the Tips & Help entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Evidence-based parenting tips by age'**
  String get searchItemTipsHelpSubtitle;

  /// Title of the Myth Busters entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Myth Busters'**
  String get searchItemMythBustersTitle;

  /// Subtitle of the Myth Busters entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Debunk common myths about baby care'**
  String get searchItemMythBustersSubtitle;

  /// Title of the Helpful Videos entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Helpful Videos'**
  String get searchItemHelpfulVideosTitle;

  /// Subtitle of the Helpful Videos entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Curated videos on feeding, sleep and more'**
  String get searchItemHelpfulVideosSubtitle;

  /// Title of the Reassurance entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Reassurance'**
  String get searchItemReassuranceTitle;

  /// Subtitle of the Reassurance entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Gentle reminders for first-time parents'**
  String get searchItemReassuranceSubtitle;

  /// Title of the Community entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get searchItemCommunityTitle;

  /// Subtitle of the Community entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Connect and share with other parents'**
  String get searchItemCommunitySubtitle;

  /// Title of the Reminders entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get searchItemRemindersTitle;

  /// Subtitle of the Reminders entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Set custom alerts for feeding and meds'**
  String get searchItemRemindersSubtitle;

  /// Title of the Health Records entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Health Records'**
  String get searchItemHealthRecordsTitle;

  /// Subtitle of the Health Records entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Encrypted electronic health records for your baby'**
  String get searchItemHealthRecordsSubtitle;

  /// Title of the Milestones entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get searchItemMilestonesTitle;

  /// Subtitle of the Milestones entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Celebrate every little step (first smile, sit, crawl…)'**
  String get searchItemMilestonesSubtitle;

  /// Title of the Profile entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get searchItemProfileTitle;

  /// Subtitle of the Profile entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'View and update your account settings'**
  String get searchItemProfileSubtitle;

  /// Title of the Notifications entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get searchItemNotificationsTitle;

  /// Subtitle of the Notifications entry in the global search index
  ///
  /// In en, this message translates to:
  /// **'See all your recent app notifications'**
  String get searchItemNotificationsSubtitle;

  /// EHR category filter chip: All
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get ehrCategoryAll;

  /// EHR record category: Doctor visit
  ///
  /// In en, this message translates to:
  /// **'Doctor visit'**
  String get ehrCategoryDoctorVisit;

  /// EHR record category: Prescription
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get ehrCategoryPrescription;

  /// EHR record category: Allergy
  ///
  /// In en, this message translates to:
  /// **'Allergy'**
  String get ehrCategoryAllergy;

  /// EHR record category: Lab results
  ///
  /// In en, this message translates to:
  /// **'Lab results'**
  String get ehrCategoryLabResults;

  /// App bar title on the health records (EHR) screen
  ///
  /// In en, this message translates to:
  /// **'Health Records'**
  String get ehrScreenTitle;

  /// App bar subtitle on the health records (EHR) screen
  ///
  /// In en, this message translates to:
  /// **'Manage and securely access your health information'**
  String get ehrScreenSubtitle;

  /// Floating action button label to add a new health record
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get ehrAddButton;

  /// Privacy pill banner shown at the top of the health records screen
  ///
  /// In en, this message translates to:
  /// **'Your data is protected and encrypted'**
  String get ehrDataProtectedBanner;

  /// Title of the privacy footer card on the health records screen
  ///
  /// In en, this message translates to:
  /// **'Your privacy, our priority'**
  String get ehrPrivacyFooterTitle;

  /// Body text of the privacy footer card on the health records screen
  ///
  /// In en, this message translates to:
  /// **'We use industry-standard encryption to keep your health information private and secure.'**
  String get ehrPrivacyFooterBody;

  /// Title of the confirmation dialog shown when deleting a health record
  ///
  /// In en, this message translates to:
  /// **'Delete record?'**
  String get ehrDeleteRecordTitle;

  /// Body text of the delete-record confirmation dialog, includes the record title
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\"? This cannot be undone.'**
  String ehrDeleteRecordBody(String title);

  /// Confirm button label in the delete-record confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get ehrDeleteButton;

  /// Fallback label for an EHR record's attachment when it has no filename
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get ehrAttachmentFallback;

  /// Title of the native save-file dialog when downloading an EHR record's attachment
  ///
  /// In en, this message translates to:
  /// **'Save attachment'**
  String get ehrDownloadDialogTitle;

  /// Snackbar shown after successfully downloading an EHR record's attachment
  ///
  /// In en, this message translates to:
  /// **'Attachment saved'**
  String get ehrDownloadSuccess;

  /// Snackbar shown when downloading an EHR record's attachment fails
  ///
  /// In en, this message translates to:
  /// **'Could not save the attachment. Please try again.'**
  String get ehrDownloadFailed;

  /// Empty state title on the health records screen when a category filter matches nothing
  ///
  /// In en, this message translates to:
  /// **'No matching records'**
  String get ehrNoMatchingRecordsTitle;

  /// Empty state title on the health records screen when there are no records at all
  ///
  /// In en, this message translates to:
  /// **'No health records yet'**
  String get ehrNoRecordsYetTitle;

  /// Empty state body shown when a category filter matches no records
  ///
  /// In en, this message translates to:
  /// **'Try selecting a different category filter.'**
  String get ehrTryDifferentFilterBody;

  /// Empty state body shown when there are no health records at all
  ///
  /// In en, this message translates to:
  /// **'Add doctor visits, prescriptions, allergies, and lab results so they\'re handy at the next appointment.'**
  String get ehrEmptyStateBody;

  /// Button label to add the first health record from the empty state
  ///
  /// In en, this message translates to:
  /// **'Add your first record'**
  String get ehrAddFirstRecordButton;

  /// Snackbar error shown when the photo gallery fails to open on the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Could not open gallery — check photo permission'**
  String get ehrGalleryPermissionError;

  /// Snackbar error shown when an attached document exceeds the 5 MB size limit
  ///
  /// In en, this message translates to:
  /// **'File too large — max 5 MB'**
  String get ehrFileTooLargeError;

  /// Snackbar error shown when the document picker fails on the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Could not pick a document'**
  String get ehrPickDocumentError;

  /// Snackbar validation error shown when saving an EHR record without a title
  ///
  /// In en, this message translates to:
  /// **'Please add a title'**
  String get ehrTitleRequiredError;

  /// Snackbar validation error shown when saving a Prescription/Lab results record without an attachment
  ///
  /// In en, this message translates to:
  /// **'Please attach a document or photo for {category}'**
  String ehrAttachmentRequiredError(String category);

  /// Title of the record editor dialog when adding a new health record
  ///
  /// In en, this message translates to:
  /// **'New health record'**
  String get ehrNewRecordTitle;

  /// Title of the record editor dialog when editing an existing health record
  ///
  /// In en, this message translates to:
  /// **'Edit record'**
  String get ehrEditRecordTitle;

  /// Label for the title text field in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get ehrTitleFieldLabel;

  /// Hint text for the title text field in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'e.g. Pediatric checkup'**
  String get ehrTitleFieldHint;

  /// Label for the category dropdown in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get ehrCategoryFieldLabel;

  /// Label for the date picker field in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ehrDateFieldLabel;

  /// Label for the details text field in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get ehrDetailsFieldLabel;

  /// Hint text for the details text field in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Notes, dosage, doctor name, etc.'**
  String get ehrDetailsFieldHint;

  /// Section heading for the attachment picker when an attachment is required (Prescription/Lab results)
  ///
  /// In en, this message translates to:
  /// **'Attachment (required)'**
  String get ehrAttachmentRequiredLabel;

  /// Section heading for the attachment picker when an attachment is optional
  ///
  /// In en, this message translates to:
  /// **'Attachment (optional)'**
  String get ehrAttachmentOptionalLabel;

  /// Fallback label for the currently attached file preview when it has no filename
  ///
  /// In en, this message translates to:
  /// **'Attached file'**
  String get ehrAttachedFileFallback;

  /// Button label to attach a photo from the gallery in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get ehrPhotoButton;

  /// Button label to attach a document file in the EHR record editor
  ///
  /// In en, this message translates to:
  /// **'Document'**
  String get ehrDocumentButton;

  /// App bar subtitle on the Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'Record a cry and understand what your baby needs.'**
  String get cryAnalyzerAppBarSubtitle;

  /// Title of the AI consent dialog shown before the first cry recording
  ///
  /// In en, this message translates to:
  /// **'AI-Powered Cry Analysis'**
  String get cryAnalyzerConsentTitle;

  /// Body text of the AI consent dialog explaining how cry audio is processed
  ///
  /// In en, this message translates to:
  /// **'We record a short audio clip and send it to our secure server, which uses OpenAI to analyze the cry.\n\n• Audio is processed in memory and never saved\n• Only the result (e.g. \"Hungry\") is kept in your history\n• You can delete history entries anytime'**
  String get cryAnalyzerConsentBody;

  /// Button label to decline the AI consent dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cryAnalyzerConsentCancelButton;

  /// Button label to accept the AI consent dialog and proceed to recording
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get cryAnalyzerConsentContinueButton;

  /// Snackbar confirmation shown after quick-logging a feed from a cry analysis result
  ///
  /// In en, this message translates to:
  /// **'Feed logged ✓'**
  String get cryAnalyzerFeedLoggedConfirmation;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Hungry'**
  String get cryLabelHungry;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Sleepy'**
  String get cryLabelSleepy;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Discomfort'**
  String get cryLabelDiscomfort;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Needs to burp'**
  String get cryLabelBurp;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Possible colic'**
  String get cryLabelColic;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Possible pain'**
  String get cryLabelPain;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Overstimulated'**
  String get cryLabelOverstimulated;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Maybe unwell'**
  String get cryLabelIllness;

  /// Cry analysis result label — baby wants comfort/company (v1 class 'attention')
  ///
  /// In en, this message translates to:
  /// **'Seeking attention'**
  String get cryLabelAttention;

  /// Cry analysis result label — physical distress; covers gas/burp, colic, teething, pain (v1 class 'pain_discomfort')
  ///
  /// In en, this message translates to:
  /// **'Pain or discomfort'**
  String get cryLabelPainDiscomfort;

  /// Cry analysis result label
  ///
  /// In en, this message translates to:
  /// **'Teething'**
  String get cryLabelTeething;

  /// Cry analysis result label when the model could not classify the cry
  ///
  /// In en, this message translates to:
  /// **'Not sure yet'**
  String get cryLabelUncertain;

  /// Snackbar shown when quick-logging a feed/sleep from a cry analysis result fails to save
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that. Please try again.'**
  String get cryAnalyzerQuickLogFailedError;

  /// Cry Analyzer "What to do now" step 1 for a hungry cry
  ///
  /// In en, this message translates to:
  /// **'Offer a feed — breast or bottle, whatever your baby usually has.'**
  String get cryStepsHungry1;

  /// Cry Analyzer "What to do now" step 2 for a hungry cry
  ///
  /// In en, this message translates to:
  /// **'Watch for hunger cues like rooting or sucking on hands.'**
  String get cryStepsHungry2;

  /// Cry Analyzer "What to do now" step 3 for a hungry cry
  ///
  /// In en, this message translates to:
  /// **'Burp your baby partway through and after the feed.'**
  String get cryStepsHungry3;

  /// Cry Analyzer "What to do now" step 1 for a sleepy cry
  ///
  /// In en, this message translates to:
  /// **'Dim the lights and keep the room calm and quiet.'**
  String get cryStepsSleepy1;

  /// Cry Analyzer "What to do now" step 2 for a sleepy cry
  ///
  /// In en, this message translates to:
  /// **'Hold your baby close and rock or sway gently.'**
  String get cryStepsSleepy2;

  /// Cry Analyzer "What to do now" step 3 for a sleepy cry
  ///
  /// In en, this message translates to:
  /// **'Lay your baby down on their back while drowsy but still awake.'**
  String get cryStepsSleepy3;

  /// Cry Analyzer "What to do now" step 1 for a pain or discomfort cry
  ///
  /// In en, this message translates to:
  /// **'Check the diaper and change it if it\'s wet or dirty.'**
  String get cryStepsPain1;

  /// Cry Analyzer "What to do now" step 2 for a pain or discomfort cry
  ///
  /// In en, this message translates to:
  /// **'Hold your baby upright to burp, or gently rub their tummy.'**
  String get cryStepsPain2;

  /// Cry Analyzer "What to do now" step 3 for a pain or discomfort cry
  ///
  /// In en, this message translates to:
  /// **'Make sure they\'re not too hot or cold and clothes aren\'t tight.'**
  String get cryStepsPain3;

  /// Cry Analyzer "What to do now" step 1 for a cry for attention or comfort
  ///
  /// In en, this message translates to:
  /// **'Pick your baby up and hold them close.'**
  String get cryStepsAttention1;

  /// Cry Analyzer "What to do now" step 2 for a cry for attention or comfort
  ///
  /// In en, this message translates to:
  /// **'Talk or sing softly and make gentle eye contact.'**
  String get cryStepsAttention2;

  /// Cry Analyzer "What to do now" step 3 for a cry for attention or comfort
  ///
  /// In en, this message translates to:
  /// **'If it\'s busy or loud, move to a calmer, quieter room.'**
  String get cryStepsAttention3;

  /// Cry Analyzer "What to do now" step 1 for a result the analyzer is not sure about
  ///
  /// In en, this message translates to:
  /// **'Hold your baby close and try gentle soothing.'**
  String get cryStepsUncertain1;

  /// Cry Analyzer "What to do now" step 2 for a result the analyzer is not sure about
  ///
  /// In en, this message translates to:
  /// **'Check the basics: diaper, last feed and temperature.'**
  String get cryStepsUncertain2;

  /// Cry Analyzer "What to do now" step 3 for a result the analyzer is not sure about
  ///
  /// In en, this message translates to:
  /// **'If the cry sounds unusual for your baby, call your pediatrician.'**
  String get cryStepsUncertain3;

  /// Error message shown when the recorded audio exceeds the server's upload size limit
  ///
  /// In en, this message translates to:
  /// **'That recording was too large to upload. Please try a shorter clip.'**
  String get cryAnalyzerClipTooLargeError;

  /// Error message shown when the server's AI analysis backend is unreachable or not configured
  ///
  /// In en, this message translates to:
  /// **'The analysis service is unavailable right now. Please try again shortly.'**
  String get cryAnalyzerServiceUnavailableError;

  /// Error message shown when microphone permission has been permanently denied
  ///
  /// In en, this message translates to:
  /// **'Microphone access is turned off. Enable it in Settings to record a cry.'**
  String get cryAnalyzerMicPermissionOffError;

  /// Error message shown when microphone permission was denied (not permanently)
  ///
  /// In en, this message translates to:
  /// **'Microphone permission is required.'**
  String get cryAnalyzerMicPermissionRequiredError;

  /// Error message shown when starting the audio recorder fails unexpectedly
  ///
  /// In en, this message translates to:
  /// **'Could not start recording. Please try again.'**
  String get cryAnalyzerCouldNotStartRecordingError;

  /// Error message shown when a recording is stopped before the minimum duration
  ///
  /// In en, this message translates to:
  /// **'That was too short. Record at least a few seconds of crying.'**
  String get cryAnalyzerRecordingTooShortError;

  /// Error message shown when the recorded audio never reached the minimum loudness for a cry
  ///
  /// In en, this message translates to:
  /// **'I couldn\'t hear a cry — move closer to your baby and try again.'**
  String get cryAnalyzerNoCryHeardError;

  /// Generic error message shown when analyzing a cry recording fails
  ///
  /// In en, this message translates to:
  /// **'Something went wrong analyzing the cry. Please try again.'**
  String get cryAnalyzerAnalysisFailedError;

  /// Fallback error message shown on the error card when no specific error code is set
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get cryAnalyzerGenericError;

  /// Error shown when the recorded audio file is missing right before upload
  ///
  /// In en, this message translates to:
  /// **'No recording found. Please try again.'**
  String get cryAnalyzerNoRecordingFoundError;

  /// Error shown when the server responds successfully but without a usable result
  ///
  /// In en, this message translates to:
  /// **'The analysis came back empty. Please try again.'**
  String get cryAnalyzerEmptyResponseError;

  /// Error shown when the user has hit the daily cry-analysis usage cap (HTTP 429), used only when the server doesn't supply its own message
  ///
  /// In en, this message translates to:
  /// **'Daily analysis limit reached. Try again tomorrow.'**
  String get cryAnalyzerDailyLimitError;

  /// Error shown when the cry-analysis request fails because the user isn't authenticated (HTTP 401)
  ///
  /// In en, this message translates to:
  /// **'Please log in to use the cry analyzer.'**
  String get cryAnalyzerNotLoggedInError;

  /// Error shown when the analyze endpoint isn't available yet server-side (HTTP 404), phrased so it doesn't read like the app itself is broken
  ///
  /// In en, this message translates to:
  /// **'Cry analysis is being upgraded on our servers — please try again later.'**
  String get cryAnalyzerServiceUpgradingError;

  /// Generic fallback error for any other network failure while analyzing a cry recording
  ///
  /// In en, this message translates to:
  /// **'Could not reach the analysis service. Check your internet and try again.'**
  String get cryAnalyzerNetworkError;

  /// Status label shown on the mic orb while a cry recording is being analyzed
  ///
  /// In en, this message translates to:
  /// **'Analyzing…'**
  String get cryAnalyzerAnalyzingEllipsis;

  /// Status label shown on the mic orb when idle, prompting the user to start recording
  ///
  /// In en, this message translates to:
  /// **'Tap to Record'**
  String get cryAnalyzerTapToRecord;

  /// Elapsed vs. maximum recording time shown under the progress meter while recording, e.g. '3.2 s / 15 s'
  ///
  /// In en, this message translates to:
  /// **'{elapsed} s / {max} s'**
  String cryAnalyzerElapsedOfMaxSeconds(String elapsed, int max);

  /// Tagline shown next to the illustration on the idle Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'We\'re here to help you understand your baby better.'**
  String get cryAnalyzerHelpTagline;

  /// Title of the Private feature card on the Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get cryAnalyzerFeaturePrivateTitle;

  /// Subtitle of the Private feature card on the Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'Your data stays safe and secure'**
  String get cryAnalyzerFeaturePrivateSubtitle;

  /// Title of the Trusted feature card on the Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'Trusted'**
  String get cryAnalyzerFeatureTrustedTitle;

  /// Subtitle of the Trusted feature card on the Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'Used and loved by parents'**
  String get cryAnalyzerFeatureTrustedSubtitle;

  /// Caption showing remaining daily cry analyses on the idle Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'{count} analyses left today'**
  String cryAnalyzerAnalysesLeftToday(int count);

  /// Section heading above the recent cry analysis history list
  ///
  /// In en, this message translates to:
  /// **'Recent analyses'**
  String get cryAnalyzerRecentAnalysesHeading;

  /// Confidence percentage suffix appended to the result eyebrow label, e.g. '· 82% SURE'
  ///
  /// In en, this message translates to:
  /// **'· {percent}% SURE'**
  String cryAnalyzerConfidenceSurePercent(int percent);

  /// Eyebrow label on the result card when the cry classification is uncertain
  ///
  /// In en, this message translates to:
  /// **'HMM…'**
  String get cryAnalyzerResultHmm;

  /// Eyebrow label on the result card for a low-confidence 'best guess' result, confidenceSuffix may be empty or e.g. '· 30% SURE'
  ///
  /// In en, this message translates to:
  /// **'BEST GUESS {confidenceSuffix}'**
  String cryAnalyzerResultBestGuess(String confidenceSuffix);

  /// Eyebrow label on the result card for a normal-confidence result, confidenceSuffix may be empty or e.g. '· 82% SURE'
  ///
  /// In en, this message translates to:
  /// **'BABY SEEMS {confidenceSuffix}'**
  String cryAnalyzerResultBabySeems(String confidenceSuffix);

  /// Disclaimer shown under the eyebrow label when the result is a low-confidence best guess
  ///
  /// In en, this message translates to:
  /// **'The cry wasn\'t clear enough to be sure — treat this as a starting point and trust your instincts.'**
  String get cryAnalyzerBestGuessDisclaimer;

  /// Pill label showing the second-most-likely cry classification on the result card
  ///
  /// In en, this message translates to:
  /// **'Could also be: {secondLabel}'**
  String cryAnalyzerCouldAlsoBe(String secondLabel);

  /// Warning shown on the result card when the analysis flags a potential red-flag cry
  ///
  /// In en, this message translates to:
  /// **'If this cry continues or feels unusual for your baby, trust your instinct and contact your pediatrician.'**
  String get cryAnalyzerRedFlagWarning;

  /// Button on the red-flag warning banner that opens the phone dialer
  ///
  /// In en, this message translates to:
  /// **'Call for help'**
  String get cryAnalyzerRedFlagCallButton;

  /// Shown when tapping the red-flag call button fails to open the device dialer
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the phone dialer.'**
  String get cryAnalyzerCouldNotOpenDialerError;

  /// Section heading above the numbered action steps on the result card
  ///
  /// In en, this message translates to:
  /// **'What to do now'**
  String get cryAnalyzerWhatToDoNowHeading;

  /// Quick-action button label to log a feed from a hunger/burp cry result
  ///
  /// In en, this message translates to:
  /// **'Log the feed that follows'**
  String get cryAnalyzerLogFeedThatFollowsButton;

  /// Quick-action button label to open the tracker and start a sleep session from a sleepy cry result
  ///
  /// In en, this message translates to:
  /// **'Start sleep in tracker'**
  String get cryAnalyzerStartSleepInTrackerButton;

  /// Message shown on the result card after the user submits thumbs up/down feedback
  ///
  /// In en, this message translates to:
  /// **'Thanks for the feedback!'**
  String get cryAnalyzerFeedbackThanks;

  /// Prompt shown on the result card asking the user to rate the cry classification
  ///
  /// In en, this message translates to:
  /// **'Was this right?'**
  String get cryAnalyzerFeedbackWasThisRight;

  /// Button label on the result card to record and analyze another cry
  ///
  /// In en, this message translates to:
  /// **'Listen again'**
  String get cryAnalyzerListenAgainButton;

  /// Button label on the result card to dismiss the result and return to idle
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get cryAnalyzerDoneButton;

  /// Footer disclaimer on the result card including remaining daily analyses count
  ///
  /// In en, this message translates to:
  /// **'This is guidance, not a medical diagnosis.  ·  {count} left today'**
  String cryAnalyzerGuidanceDisclaimerWithUsage(int count);

  /// Footer disclaimer on the result card when the remaining daily analyses count is unknown
  ///
  /// In en, this message translates to:
  /// **'This is guidance, not a medical diagnosis.'**
  String get cryAnalyzerGuidanceDisclaimer;

  /// Button label on the error card to retry after a cry analysis error
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get cryAnalyzerTryAgainButton;

  /// Button label on the error card to open device Settings when microphone permission is permanently denied
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get cryAnalyzerOpenSettingsButton;

  /// Relative timestamp shown on a history tile for an analysis less than a minute ago
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get cryAnalyzerTimeAgoJustNow;

  /// Relative timestamp shown on a history tile, e.g. '5m ago'
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String cryAnalyzerTimeAgoMinutes(int minutes);

  /// Relative timestamp shown on a history tile, e.g. '3h ago'
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String cryAnalyzerTimeAgoHours(int hours);

  /// Relative timestamp shown on a history tile, e.g. '2d ago'
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String cryAnalyzerTimeAgoDays(int days);

  /// Label preceding the 'last fed' time pill selector on the idle Cry Analyzer screen
  ///
  /// In en, this message translates to:
  /// **'Last fed:'**
  String get cryAnalyzerLastFedLabel;

  /// App bar title on the Memories screen
  ///
  /// In en, this message translates to:
  /// **'Memories'**
  String get memoriesScreenTitle;

  /// App bar subtitle on the Memories screen
  ///
  /// In en, this message translates to:
  /// **'Cherish every little moment ⭐'**
  String get memoriesScreenSubtitle;

  /// Floating action button label to open the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Add Memory'**
  String get memoriesAddMemoryButton;

  /// Title of the confirmation dialog shown before deleting a memory
  ///
  /// In en, this message translates to:
  /// **'Delete memory?'**
  String get memoriesDeleteConfirmTitle;

  /// Body text of the delete-memory confirmation dialog, includes the memory's title
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\"? This cannot be undone.'**
  String memoriesDeleteConfirmBody(String title);

  /// Cancel button label on the delete-memory confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get memoriesCancelButton;

  /// Confirm button label on the delete-memory confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get memoriesDeleteButton;

  /// Snackbar message shown after successfully deleting a memory
  ///
  /// In en, this message translates to:
  /// **'Memory deleted'**
  String get memoriesDeletedToast;

  /// Snackbar message shown when deleting a memory fails
  ///
  /// In en, this message translates to:
  /// **'Failed to delete memory'**
  String get memoriesDeleteFailedToast;

  /// Snackbar message shown after successfully saving a new memory
  ///
  /// In en, this message translates to:
  /// **'Memory beautifully saved!'**
  String get memoriesSavedToast;

  /// Snackbar message shown when saving a new memory fails
  ///
  /// In en, this message translates to:
  /// **'Could not save — check your connection and try again'**
  String get memoriesSaveFailedToast;

  /// Button label to retry loading memories after an error
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get memoriesRetryButton;

  /// Empty state message shown when there are no memories
  ///
  /// In en, this message translates to:
  /// **'No memories captured yet. Tap below to start!'**
  String get memoriesNoMemoriesYet;

  /// Error message shown when the photo gallery fails to open due to a denied permission
  ///
  /// In en, this message translates to:
  /// **'Could not open gallery — check photo permission'**
  String get memoriesGalleryPermissionError;

  /// Option in the add-memory photo chooser that opens the camera
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get memoriesTakePhoto;

  /// Option in the add-memory photo chooser that opens the photo gallery
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get memoriesChooseFromGallery;

  /// Shown when the camera could not be opened while adding a memory photo
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the camera. You can choose a photo from your gallery instead.'**
  String get memoriesCameraError;

  /// Validation error shown when submitting the add-memory sheet without a title
  ///
  /// In en, this message translates to:
  /// **'Please add a title for this memory'**
  String get memoriesTitleRequiredError;

  /// Title of the add-memory bottom sheet
  ///
  /// In en, this message translates to:
  /// **'Add New Memory'**
  String get memoriesAddNewMemoryTitle;

  /// Hint text shown inside the photo picker frame on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Tap to add a photo'**
  String get memoriesTapToAddPhoto;

  /// Privacy disclosure text shown below the photo picker on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Photos are stored securely with your account and visible only to you. Avoid photos with sensitive information.'**
  String get memoriesPhotoPrivacyNotice;

  /// Label for the required title field on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Title *'**
  String get memoriesTitleFieldLabel;

  /// Hint text for the title field on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'e.g., First smile, First steps…'**
  String get memoriesTitleFieldHint;

  /// Label for the optional note field on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get memoriesNoteFieldLabel;

  /// Hint text for the note field on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Describe this special moment…'**
  String get memoriesNoteFieldHint;

  /// Submit button label on the add-memory sheet
  ///
  /// In en, this message translates to:
  /// **'Save Memory'**
  String get memoriesSaveMemoryButton;

  /// Headline on the memories empty-state card
  ///
  /// In en, this message translates to:
  /// **'Add your first memory'**
  String get memoriesEmptyTitle;

  /// Body text on the memories empty-state card
  ///
  /// In en, this message translates to:
  /// **'Tap the + button above to add\na photo.'**
  String get memoriesEmptyBody;

  /// Title of the 'private & secure' feature highlight on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'Private & Secure'**
  String get memoriesFeaturePrivateTitle;

  /// Subtitle of the 'private & secure' feature highlight on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'Only you can see your memories.'**
  String get memoriesFeaturePrivateSubtitle;

  /// Title of the 'auto backup' feature highlight on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'Auto Backup'**
  String get memoriesFeatureBackupTitle;

  /// Subtitle of the 'auto backup' feature highlight on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'Your memories are safe with us.'**
  String get memoriesFeatureBackupSubtitle;

  /// Title of the 'moments timeline' feature highlight on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'Moments Timeline'**
  String get memoriesFeatureTimelineTitle;

  /// Subtitle of the 'moments timeline' feature highlight on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'See your baby grow day by day.'**
  String get memoriesFeatureTimelineSubtitle;

  /// Title of the security footer card on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'Your memories are safe'**
  String get memoriesSafeFooterTitle;

  /// Body text of the security footer card on the memories empty state
  ///
  /// In en, this message translates to:
  /// **'We keep your memories private and secure.'**
  String get memoriesSafeFooterBody;

  /// Snackbar message shown after the user profile is saved successfully
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully!'**
  String get userProfileUpdatedSuccess;

  /// App bar title on the edit user profile screen
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get userProfileEditTitle;

  /// Caption under the avatar picker on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Tap to change photo'**
  String get userProfileTapToChangePhoto;

  /// Field label for the display name input on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get userProfileDisplayNameLabel;

  /// Hint text for the display name text field on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get userProfileYourNameHint;

  /// Field label for the read-only email field on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get userProfileEmailLabel;

  /// Field label for the read-only verified mobile number on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get userProfilePhoneLabel;

  /// Primary button label to save changes on the edit profile screen
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get userProfileSaveChangesButton;

  /// Validation error shown when saving the profile with an empty display name
  ///
  /// In en, this message translates to:
  /// **'Display name cannot be empty'**
  String get userProfileEmptyNameError;

  /// Error message shown when saving the user profile fails unexpectedly
  ///
  /// In en, this message translates to:
  /// **'Failed to save profile. Please try again.'**
  String get userProfileSaveFailedError;

  /// Snackbar message shown when the user tries to pick a profile photo before any baby details exist
  ///
  /// In en, this message translates to:
  /// **'Set up baby details first'**
  String get profileSetUpBabyDetailsFirst;

  /// Snackbar message shown after successfully updating the baby's profile photo
  ///
  /// In en, this message translates to:
  /// **'Photo updated'**
  String get profilePhotoUpdated;

  /// Snackbar message shown when updating the baby's profile photo fails
  ///
  /// In en, this message translates to:
  /// **'Could not update photo'**
  String get profilePhotoUpdateFailed;

  /// Metric name used in the update-metric dialog title on the profile screen: weight
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get profileMetricWeight;

  /// Metric name used in the update-metric dialog title on the profile screen: height
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get profileMetricHeight;

  /// Metric name used in the update-metric dialog title on the profile screen: head circumference
  ///
  /// In en, this message translates to:
  /// **'Head Circumference'**
  String get profileMetricHeadCircumference;

  /// Hint text for the weight input field in the update-metric dialog
  ///
  /// In en, this message translates to:
  /// **'e.g. 5.2'**
  String get profileWeightHint;

  /// Hint text for the height input field in the update-metric dialog
  ///
  /// In en, this message translates to:
  /// **'e.g. 62.0'**
  String get profileHeightHint;

  /// Hint text for the head circumference input field in the update-metric dialog
  ///
  /// In en, this message translates to:
  /// **'e.g. 40.0'**
  String get profileHeadHint;

  /// Title of the dialog to update a baby growth metric (weight/height/head circumference), e.g. 'Update Weight'
  ///
  /// In en, this message translates to:
  /// **'Update {metric}'**
  String profileUpdateMetricTitle(String metric);

  /// Title of the sign-out confirmation dialog on the profile screen
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOutTitle;

  /// Body text of the sign-out confirmation dialog on the profile screen
  ///
  /// In en, this message translates to:
  /// **'Are you sure?'**
  String get profileSignOutConfirmBody;

  /// Confirm button label in the sign-out confirmation dialog on the profile screen
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get profileSignOutButton;

  /// Uppercase label under the weight stat tile on the profile screen
  ///
  /// In en, this message translates to:
  /// **'WEIGHT'**
  String get profileWeightLabel;

  /// Uppercase label under the height stat tile on the profile screen
  ///
  /// In en, this message translates to:
  /// **'HEIGHT'**
  String get profileHeightLabel;

  /// Uppercase label under the head-circumference stat tile on the profile screen
  ///
  /// In en, this message translates to:
  /// **'HEAD CIRC.'**
  String get profileHeadCircLabel;

  /// List row label on the profile screen to edit baby details
  ///
  /// In en, this message translates to:
  /// **'Edit baby details'**
  String get profileEditBabyDetails;

  /// List row subtitle under Edit baby details on the profile screen
  ///
  /// In en, this message translates to:
  /// **'Name, birthday, measurements'**
  String get profileEditBabyDetailsSubtitle;

  /// List row label on the profile screen to open notification settings
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// List row subtitle under Notifications on the profile screen
  ///
  /// In en, this message translates to:
  /// **'Alerts & sounds'**
  String get profileNotificationsSubtitle;

  /// List row label on the profile screen to open language settings
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// List row subtitle under Language on the profile screen, shows the current language
  ///
  /// In en, this message translates to:
  /// **'English (US)'**
  String get profileLanguageSubtitle;

  /// List row label on the profile screen to open app settings
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileSettings;

  /// List row subtitle under Settings on the profile screen
  ///
  /// In en, this message translates to:
  /// **'General preferences'**
  String get profileSettingsSubtitle;

  /// App bar title on the Add Reminder screen
  ///
  /// In en, this message translates to:
  /// **'Add Reminder'**
  String get addReminderScreenTitle;

  /// App bar subtitle on the Add Reminder screen
  ///
  /// In en, this message translates to:
  /// **'What would you like to add?'**
  String get addReminderScreenSubtitle;

  /// Title of the Medicine reminder category card
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get addReminderCategoryMedicineTitle;

  /// Subtitle of the Medicine reminder category card
  ///
  /// In en, this message translates to:
  /// **'Set medicine reminders'**
  String get addReminderCategoryMedicineSubtitle;

  /// Title of the Feed reminder category card
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get addReminderCategoryFeedTitle;

  /// Subtitle of the Feed reminder category card
  ///
  /// In en, this message translates to:
  /// **'Set feeding reminders'**
  String get addReminderCategoryFeedSubtitle;

  /// Title of the Sleep reminder category card
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get addReminderCategorySleepTitle;

  /// Subtitle of the Sleep reminder category card
  ///
  /// In en, this message translates to:
  /// **'Set sleep time reminders'**
  String get addReminderCategorySleepSubtitle;

  /// Title of the Doctor Appointment reminder category card
  ///
  /// In en, this message translates to:
  /// **'Doctor Appointment'**
  String get addReminderCategoryDoctorTitle;

  /// Subtitle of the Doctor Appointment reminder category card
  ///
  /// In en, this message translates to:
  /// **'Set doctor visit reminders'**
  String get addReminderCategoryDoctorSubtitle;

  /// Title of the Custom reminder category card
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get addReminderCategoryCustomTitle;

  /// Subtitle of the Custom reminder category card
  ///
  /// In en, this message translates to:
  /// **'Create a custom reminder'**
  String get addReminderCategoryCustomSubtitle;

  /// Default title passed to the reminder dialog when opened from the Custom category (title field left blank for user to fill in)
  ///
  /// In en, this message translates to:
  /// **'Custom Reminder'**
  String get addReminderCategoryCustomDialogTitle;

  /// Heading shown at the top of the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Add Reminder'**
  String get addReminderDialogTitle;

  /// Label for the title text field shown only for custom reminders in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Schedule Title'**
  String get addReminderScheduleTitleLabel;

  /// Validation error shown when the reminder title field is left empty
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get addReminderTitleRequiredError;

  /// Label on the date picker card in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get addReminderDateLabel;

  /// Label on the time picker card in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get addReminderTimeLabel;

  /// Label for the optional note text field in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Custom Note (Optional)'**
  String get addReminderCustomNoteLabel;

  /// Example hint text for the optional note text field in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Give medicine after food'**
  String get addReminderCustomNoteHint;

  /// Label for the repeat-frequency dropdown in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get addReminderRepeatLabel;

  /// Label beside the switch that turns on a repeating reminder
  ///
  /// In en, this message translates to:
  /// **'Repeat Schedule'**
  String get addReminderRepeatScheduleLabel;

  /// Label of the dropdown choosing how often a reminder repeats
  ///
  /// In en, this message translates to:
  /// **'Repeat Type'**
  String get addReminderRepeatTypeLabel;

  /// Repeat dropdown option: never repeats
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get addReminderRepeatNever;

  /// Repeat dropdown option: repeats daily
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get addReminderRepeatDaily;

  /// Repeat dropdown option: repeats weekly
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get addReminderRepeatWeekly;

  /// Repeat dropdown option: repeats monthly
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get addReminderRepeatMonthly;

  /// Label of the primary save button in the add-reminder dialog
  ///
  /// In en, this message translates to:
  /// **'Save Reminder'**
  String get addReminderSaveButton;

  /// Snackbar shown when saving a non-repeating reminder scheduled in the past
  ///
  /// In en, this message translates to:
  /// **'That time has already passed — pick a future time'**
  String get addReminderPastTimeError;

  /// Snackbar shown after a reminder is saved successfully
  ///
  /// In en, this message translates to:
  /// **'Reminder saved'**
  String get addReminderSavedMessage;

  /// Snackbar shown when saving a reminder fails
  ///
  /// In en, this message translates to:
  /// **'Could not save reminder — check your connection and try again.'**
  String get addReminderSaveFailedError;

  /// App bar title on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsScreenTitle;

  /// App bar subtitle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Configure layouts, preferences & accounts.'**
  String get settingsAppBarSubtitle;

  /// Section header title on the settings screen: Appearance
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsSectionAppearance;

  /// Label for the dark mode toggle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get settingsDarkModeLabel;

  /// Subtitle for the dark mode toggle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Reduce eye strain in low-light environments.'**
  String get settingsDarkModeSubtitle;

  /// Snackbar message shown when dark mode is enabled from the settings screen
  ///
  /// In en, this message translates to:
  /// **'Dark mode on'**
  String get settingsDarkModeOnToast;

  /// Snackbar message shown when dark mode is disabled from the settings screen
  ///
  /// In en, this message translates to:
  /// **'Dark mode off'**
  String get settingsDarkModeOffToast;

  /// Section header title on the settings screen: Language & Region
  ///
  /// In en, this message translates to:
  /// **'Language & Region'**
  String get settingsSectionLanguageRegion;

  /// Label for the app language navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get settingsAppLanguageLabel;

  /// Subtitle for the app language navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Change localization and regional formats.'**
  String get settingsAppLanguageSubtitle;

  /// Section header title on the settings screen: Preferences
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get settingsSectionPreferences;

  /// Label for the notifications toggle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotificationsLabel;

  /// Subtitle for the notifications toggle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Get milestones and configuration updates.'**
  String get settingsNotificationsSubtitle;

  /// Label for the metric units toggle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Metric Units'**
  String get settingsMetricUnitsLabel;

  /// Subtitle for the metric units toggle on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Display structural tracking details in (kg / cm).'**
  String get settingsMetricUnitsSubtitle;

  /// Section header title on the settings screen: About App
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get settingsSectionAboutApp;

  /// Label for the app version info row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'App Version'**
  String get settingsAppVersionLabel;

  /// Subtitle for the app version info row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Current build metadata version tracking.'**
  String get settingsAppVersionSubtitle;

  /// Fallback app version text shown if fetching the real version fails
  ///
  /// In en, this message translates to:
  /// **'v1.0.0'**
  String get settingsAppVersionFallback;

  /// Label for the privacy policy navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get settingsPrivacyPolicyLabel;

  /// Subtitle for the privacy policy navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'How we handle your baby\'s data.'**
  String get settingsPrivacyPolicySubtitle;

  /// Label for the terms of use navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get settingsTermsOfUseLabel;

  /// Subtitle for the terms of use navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Acceptable usage agreement.'**
  String get settingsTermsOfUseSubtitle;

  /// Section header title on the settings screen: Danger Zone
  ///
  /// In en, this message translates to:
  /// **'Danger Zone'**
  String get settingsSectionDangerZone;

  /// Label for the logout navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get settingsLogoutLabel;

  /// Subtitle for the logout navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Logout form this device'**
  String get settingsLogoutSubtitle;

  /// Label for the delete account navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get settingsDeleteAccountLabel;

  /// Subtitle for the delete account navigation row on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Permanently remove account details and matching logs.'**
  String get settingsDeleteAccountSubtitle;

  /// Snackbar message shown when a settings screen link (privacy/terms) fails to open in the browser
  ///
  /// In en, this message translates to:
  /// **'Could not open {url}'**
  String settingsCouldNotOpenUrl(String url);

  /// Title of the confirm-logout dialog on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get settingsLogoutDialogTitle;

  /// Body text of the confirm-logout dialog on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Are you sure, you want to logout.'**
  String get settingsLogoutDialogBody;

  /// Confirm button label in the logout dialog on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get settingsLogoutButton;

  /// Cancel button label used across settings screen dialogs
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get settingsCancelButton;

  /// Title of the confirm-delete-account dialog on the settings screen
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get settingsDeleteAccountDialogTitle;

  /// Body text of the confirm-delete-account dialog on the settings screen
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete your account and all your data. This action cannot be undone.'**
  String get settingsDeleteAccountDialogBody;

  /// Delete button label used across settings screen dialogs
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get settingsDeleteButton;

  /// Snackbar message shown when the delete-account request fails
  ///
  /// In en, this message translates to:
  /// **'Could not delete account. Check your connection and try again.'**
  String get settingsDeleteAccountFailedError;

  /// Title of the dialog asking the user to confirm their password before deleting their account
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get settingsConfirmPasswordDialogTitle;

  /// Body text of the confirm-password dialog shown when a previously entered password was wrong
  ///
  /// In en, this message translates to:
  /// **'That password was incorrect. Please try again.'**
  String get settingsWrongPasswordError;

  /// Body text of the confirm-password dialog on first prompt
  ///
  /// In en, this message translates to:
  /// **'Enter your account password to permanently delete your account.'**
  String get settingsConfirmPasswordBody;

  /// Hint text for the password text field in the confirm-password dialog
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get settingsPasswordFieldHint;

  /// Small trailing label shown on the right side of a settings section header
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get settingsOptionsLabel;

  /// Logs screen large title in the header
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get logsScreenTitle;

  /// Logs screen subtitle shown under the title in the header
  ///
  /// In en, this message translates to:
  /// **'All your baby\'s daily logs'**
  String get logsScreenSubtitle;

  /// Label for the Calendar (daily) view toggle tab on the Logs screen
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get logsCalendarTab;

  /// Label for the Weekly view toggle tab on the Logs screen
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get logsWeeklyTab;

  /// Label for the feeding stat in the Logs screen daily/weekly summary card
  ///
  /// In en, this message translates to:
  /// **'Feeding'**
  String get logsSummaryFeeding;

  /// Label for the 'other' (pump) stat in the Logs screen daily summary card
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get logsSummaryMore;

  /// Per-day average suffix shown under a weekly stat count on the Logs screen, e.g. '1.4/day'
  ///
  /// In en, this message translates to:
  /// **'{value}/day'**
  String logsPerDaySuffix(String value);

  /// Per-day average sleep duration shown under the weekly sleep stat on the Logs screen, e.g. '1h 30m/day'
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m/day'**
  String logsPerDayDurationSuffix(String hours, String minutes);

  /// Section heading above the per-day list on the Logs screen weekly view
  ///
  /// In en, this message translates to:
  /// **'Daily Logs'**
  String get logsDailyLogsHeading;

  /// Trailing label next to the Daily Logs heading on the Logs screen weekly view
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get logsSevenDaysLabel;

  /// Small badge shown next to the current day in the Logs screen weekly per-day list
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get logsTodayBadge;

  /// AM period label shown under a log entry's time on the Logs screen timeline
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get logsAmLabel;

  /// PM period label shown under a log entry's time on the Logs screen timeline
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get logsPmLabel;

  /// Title shown on a log card / add-log sheet option for a diaper change entry
  ///
  /// In en, this message translates to:
  /// **'Diaper Change'**
  String get logsKindDiaperChange;

  /// Title shown on a log card / add-log sheet option for a bottle feed entry
  ///
  /// In en, this message translates to:
  /// **'Feeding (Bottle)'**
  String get logsKindFeedingBottle;

  /// Title shown on a log card for a solid food feed entry
  ///
  /// In en, this message translates to:
  /// **'Solid Food'**
  String get logsKindSolidFood;

  /// Title shown on a log card for a left-side breastfeeding entry
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding (L)'**
  String get logsKindBreastfeedingLeft;

  /// Title shown on a log card for a right-side breastfeeding entry
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding (R)'**
  String get logsKindBreastfeedingRight;

  /// Snackbar shown when saving an edited log entry fails on the server
  ///
  /// In en, this message translates to:
  /// **'Could not update that entry. Please try again.'**
  String get logsEditFailedError;

  /// Snackbar confirming an edited log entry's time was saved
  ///
  /// In en, this message translates to:
  /// **'Time updated'**
  String get logsEditSavedMessage;

  /// Title of the dialog confirming deletion of a log entry
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get logsDeleteConfirmTitle;

  /// Body of the dialog confirming deletion of a log entry
  ///
  /// In en, this message translates to:
  /// **'This log will be removed permanently. This can\'t be undone.'**
  String get logsDeleteConfirmBody;

  /// Destructive confirm button in the delete-log dialog
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get logsDeleteConfirmAction;

  /// Snackbar shown when deleting a log entry fails on the server
  ///
  /// In en, this message translates to:
  /// **'Could not delete that entry. Please try again.'**
  String get logsDeleteFailedError;

  /// Row title in the logs list for a growth measurement entry (weight, height or head circumference)
  ///
  /// In en, this message translates to:
  /// **'Growth'**
  String get logsKindGrowth;

  /// Fallback title shown on a log card for an unrecognised entry type
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get logsKindGeneric;

  /// Volume subtitle shown on a bottle/pump log card, e.g. '120 ml'
  ///
  /// In en, this message translates to:
  /// **'{ml} ml'**
  String logsVolumeMl(num ml);

  /// Sleep duration subtitle shown on a log card when the duration is an hour or more, e.g. '1h 30m'
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String logsDurationHoursMinutes(int hours, int minutes);

  /// Sleep duration subtitle shown on a log card when the duration is under an hour, e.g. '45m'
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String logsDurationMinutes(int minutes);

  /// Button label to open the add-log type picker sheet, also used as that sheet's title
  ///
  /// In en, this message translates to:
  /// **'Add New Log'**
  String get logsAddNewLogButton;

  /// Empty state message shown on the Logs screen daily view when there are no entries for the selected day
  ///
  /// In en, this message translates to:
  /// **'No logs yet for this day'**
  String get logsEmptyStateForDay;

  /// Header title on the Sleep Tracker screen when no sleep session is active
  ///
  /// In en, this message translates to:
  /// **'Sleep Tracker'**
  String get sleepTrackerTitle;

  /// Header subtitle on the Sleep Tracker screen when no sleep session is active
  ///
  /// In en, this message translates to:
  /// **'Log and monitor every\nbaby sleep window.'**
  String get sleepTrackerHeaderSubtitle;

  /// Header subtitle on the Sleep Tracker screen while a sleep session is active, showing the start time e.g. '3:45 PM'
  ///
  /// In en, this message translates to:
  /// **'Started at {time}'**
  String sleepTrackerStartedAt(String time);

  /// Button label on the Sleep Tracker screen while a sleep entry is being saved
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get sleepTrackerSavingEllipsis;

  /// Button label on the Sleep Tracker screen to stop an active sleep session
  ///
  /// In en, this message translates to:
  /// **'Stop Tracking'**
  String get sleepTrackerStopTracking;

  /// Button label on the Sleep Tracker screen to start a new sleep session
  ///
  /// In en, this message translates to:
  /// **'Start Sleep Logging'**
  String get sleepTrackerStartLogging;

  /// Snackbar message shown after a sleep session is successfully saved, e.g. 'Sleep logged: 45m'
  ///
  /// In en, this message translates to:
  /// **'Sleep logged: {minutes}m'**
  String sleepTrackerLoggedMinutes(int minutes);

  /// Snackbar message shown when saving a sleep session fails
  ///
  /// In en, this message translates to:
  /// **'Could not save sleep — check your connection and try again.'**
  String get sleepTrackerSaveFailed;

  /// Caption under the total sleep duration on the Sleep Tracker screen summary card
  ///
  /// In en, this message translates to:
  /// **'Total tracked sleep today'**
  String get sleepTrackerTotalTrackedToday;

  /// Count of sleep log entries shown as a pill on the Sleep Tracker screen summary card
  ///
  /// In en, this message translates to:
  /// **'{count} Logs'**
  String sleepTrackerLogsCount(int count);

  /// Section header above the list of today's sleep sessions on the Sleep Tracker screen
  ///
  /// In en, this message translates to:
  /// **'Today\'s Sleep History'**
  String get sleepTrackerTodaysHistory;

  /// Empty state message shown on the Sleep Tracker screen when no sleep sessions have been logged today
  ///
  /// In en, this message translates to:
  /// **'No sleep entries recorded today'**
  String get sleepTrackerNoEntriesToday;

  /// Error message shown on the Sleep Tracker screen when fetching sleep history fails
  ///
  /// In en, this message translates to:
  /// **'Error loading data sync pipeline'**
  String get sleepTrackerErrorLoadingData;

  /// App bar title on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Sleep Analysis'**
  String get sleepAnalysisTitle;

  /// App bar subtitle on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Track your baby\'s sleep patterns'**
  String get sleepAnalysisSubtitle;

  /// Empty state title on the Sleep Analysis screen when there is no sleep data
  ///
  /// In en, this message translates to:
  /// **'No sleep data yet'**
  String get sleepAnalysisEmptyTitle;

  /// Empty state subtitle on the Sleep Analysis screen when there is no sleep data
  ///
  /// In en, this message translates to:
  /// **'Log a nap to see your patterns'**
  String get sleepAnalysisEmptySubtitle;

  /// Section header title above the bar chart on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Sleep per Day'**
  String get sleepAnalysisPerDayTitle;

  /// Section header subtitle above the bar chart on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get sleepAnalysisLast7Days;

  /// Section header title above the daily breakdown list on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Daily Breakdown'**
  String get sleepAnalysisDailyBreakdownTitle;

  /// Section header subtitle above the daily breakdown list on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Track your sleep patterns'**
  String get sleepAnalysisTrackPatternsSubtitle;

  /// Stat card label for the average sleep hours per day on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Avg/Day'**
  String get sleepAnalysisAvgPerDayLabel;

  /// Stat card label for the total number of naps on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Total Naps'**
  String get sleepAnalysisTotalNapsLabel;

  /// Stat card label for the longest single sleep session on the Sleep Analysis screen
  ///
  /// In en, this message translates to:
  /// **'Longest'**
  String get sleepAnalysisLongestLabel;

  /// Label shown in place of the date for today's row in the Sleep Analysis daily breakdown list
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get sleepAnalysisTodayLabel;

  /// Count of naps shown on a day row in the Sleep Analysis daily breakdown list
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 nap} other{{count} naps}}'**
  String sleepAnalysisNapsCount(int count);

  /// Title shown on the Reminders screen when the reminders list fails to load from the server
  ///
  /// In en, this message translates to:
  /// **'No reminders synced'**
  String get remindersSyncErrorTitle;

  /// Body text shown on the Reminders screen error state, reassuring the user they can still add reminders offline
  ///
  /// In en, this message translates to:
  /// **'You can still add reminders — tap + to create one.'**
  String get remindersSyncErrorBody;

  /// Button label to retry loading reminders after a sync error
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get remindersRetryButton;

  /// Button label to add a reminder, shown on the Reminders screen error state
  ///
  /// In en, this message translates to:
  /// **'Add reminder'**
  String get remindersAddReminderButton;

  /// Small caption label above the next upcoming reminder's title on the Reminders screen
  ///
  /// In en, this message translates to:
  /// **'Next Reminder'**
  String get remindersNextReminderLabel;

  /// Snackbar message shown when marking the next reminder as done fails
  ///
  /// In en, this message translates to:
  /// **'Could not mark done'**
  String get remindersCouldNotMarkDone;

  /// Button label to mark the next reminder as done on the Reminders screen
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get remindersDoneButton;

  /// Section heading for today's reminders on the Reminders screen
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get remindersTodaySectionTitle;

  /// Title shown on the Reminders screen when there are no reminders at all
  ///
  /// In en, this message translates to:
  /// **'No reminders yet'**
  String get remindersEmptyStateTitle;

  /// Body text shown on the Reminders screen empty state suggesting reminder categories
  ///
  /// In en, this message translates to:
  /// **'Add feeds, sleep, meds & doctor visits'**
  String get remindersEmptyStateBody;

  /// Button label to add the first reminder, shown on the Reminders screen empty state
  ///
  /// In en, this message translates to:
  /// **'Add your first reminder'**
  String get remindersAddFirstReminderButton;

  /// Snackbar message shown when toggling a reminder's done state fails
  ///
  /// In en, this message translates to:
  /// **'Could not update reminder'**
  String get remindersCouldNotUpdate;

  /// Section heading for upcoming (future) reminders on the Reminders screen
  ///
  /// In en, this message translates to:
  /// **'Upcoming Schedule'**
  String get remindersUpcomingScheduleHeading;

  /// Section heading for completed reminders on the Reminders screen
  ///
  /// In en, this message translates to:
  /// **'Completed tasks'**
  String get remindersCompletedTasksHeading;

  /// Title of the confirmation dialog shown when deleting a reminder
  ///
  /// In en, this message translates to:
  /// **'Delete reminder?'**
  String get remindersDeleteDialogTitle;

  /// Button label to confirm deleting a reminder in the delete confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get remindersDeleteButton;

  /// Reminder time label when the reminder occurs later today, e.g. 'Today • 05:30 PM'
  ///
  /// In en, this message translates to:
  /// **'Today • {time}'**
  String reminderTimeTodayAt(String time);

  /// Reminder time label when the reminder occurs tomorrow, e.g. 'Tomorrow • 05:30 PM'
  ///
  /// In en, this message translates to:
  /// **'Tomorrow • {time}'**
  String reminderTimeTomorrowAt(String time);

  /// Reminder time label showing a full date and time, e.g. '27 Jul 2026 • 05:30 PM'
  ///
  /// In en, this message translates to:
  /// **'{date} • {time}'**
  String reminderTimeDateAt(String date, String time);

  /// App bar title on the diet chart screen
  ///
  /// In en, this message translates to:
  /// **'Baby Diet Chart'**
  String get dietChartAppBarTitle;

  /// App bar subtitle on the diet chart screen
  ///
  /// In en, this message translates to:
  /// **'Healthy meals for every stage'**
  String get dietChartAppBarSubtitle;

  /// Age range label for the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'0–4 months'**
  String get dietChartStage0To4Label;

  /// Title of the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Milk only'**
  String get dietChartStage0To4Title;

  /// What-to-feed bullet on the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Breast milk on demand'**
  String get dietChartStage0To4Feed1;

  /// What-to-feed bullet on the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Formula on demand'**
  String get dietChartStage0To4Feed2;

  /// What-to-feed bullet on the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Feed 8 to 12 times in 24 hours'**
  String get dietChartStage0To4Feed3;

  /// Tip text on the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Newborns have tiny tummies. Frequent feeds help them grow and stay satisfied.'**
  String get dietChartStage0To4Tip;

  /// Age range label for the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'4–6 months'**
  String get dietChartStage4To6Label;

  /// Title of the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Watch for solid\nreadiness'**
  String get dietChartStage4To6Title;

  /// What-to-feed bullet on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Breast milk or formula remains the main food'**
  String get dietChartStage4To6Feed1;

  /// What-to-feed bullet on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'You may start introducing single-ingredient foods'**
  String get dietChartStage4To6Feed2;

  /// What-to-feed bullet on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Offer small amounts, 1 to 2 times a day'**
  String get dietChartStage4To6Feed3;

  /// Avoid-list item on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Cereals before readiness'**
  String get dietChartStage4To6AvoidCereals;

  /// Avoid-list item on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Cow milk'**
  String get dietChartStage4To6AvoidCowMilk;

  /// Tip text on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Look for signs: good head control, sits with support, shows interest in food.'**
  String get dietChartStage4To6Tip;

  /// Age range label for the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'6–8 months'**
  String get dietChartStage6To8Label;

  /// Title of the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Start first foods'**
  String get dietChartStage6To8Title;

  /// What-to-feed bullet on the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Mashed fruits and vegetables'**
  String get dietChartStage6To8Feed1;

  /// What-to-feed bullet on the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Iron-rich foods like dal or cereals'**
  String get dietChartStage6To8Feed2;

  /// What-to-feed bullet on the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Continue breast milk or formula'**
  String get dietChartStage6To8Feed3;

  /// Tip text on the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Introduce one food at a time and wait 3 days before trying another.'**
  String get dietChartStage6To8Tip;

  /// Age range label for the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'8–12 months'**
  String get dietChartStage8To12Label;

  /// Title of the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Finger foods'**
  String get dietChartStage8To12Title;

  /// What-to-feed bullet on the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Soft finger foods'**
  String get dietChartStage8To12Feed1;

  /// What-to-feed bullet on the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Eggs, yogurt, paneer'**
  String get dietChartStage8To12Feed2;

  /// What-to-feed bullet on the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Family foods without spice'**
  String get dietChartStage8To12Feed3;

  /// Tip text on the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Encourage self-feeding to improve motor skills.'**
  String get dietChartStage8To12Tip;

  /// What-to-feed bullet on the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Watch for hunger cues rather than the clock'**
  String get dietChartStage0To4Feed4;

  /// What-to-feed bullet on the 0-4 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Vitamin D drops if your doctor recommends them'**
  String get dietChartStage0To4Feed5;

  /// What-to-feed bullet on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Smooth single purees — carrot, pumpkin, or apple'**
  String get dietChartStage4To6Feed4;

  /// What-to-feed bullet on the 4-6 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Iron-fortified baby cereal thinned with milk'**
  String get dietChartStage4To6Feed5;

  /// What-to-feed bullet on the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Mashed khichdi or soft rice'**
  String get dietChartStage6To8Feed4;

  /// What-to-feed bullet on the 6-8 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Plain yogurt and mashed banana'**
  String get dietChartStage6To8Feed5;

  /// What-to-feed bullet on the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Small soft pieces of fruit and cooked vegetables'**
  String get dietChartStage8To12Feed4;

  /// What-to-feed bullet on the 8-12 months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Well-cooked dal, khichdi, or soft roti pieces'**
  String get dietChartStage8To12Feed5;

  /// Age range label for the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'12+ months'**
  String get dietChartStage12PlusLabel;

  /// Title of the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Family foods'**
  String get dietChartStage12PlusTitle;

  /// What-to-feed bullet on the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Three meals plus 1 to 2 healthy snacks a day'**
  String get dietChartStage12PlusFeed1;

  /// What-to-feed bullet on the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Soft family meals — rice, roti, dal, and sabzi'**
  String get dietChartStage12PlusFeed2;

  /// What-to-feed bullet on the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Whole milk, yogurt, paneer, and cheese'**
  String get dietChartStage12PlusFeed3;

  /// What-to-feed bullet on the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'A variety of fruits, vegetables, and proteins'**
  String get dietChartStage12PlusFeed4;

  /// What-to-feed bullet on the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Let your child self-feed with a spoon and cup'**
  String get dietChartStage12PlusFeed5;

  /// Tip text on the 12+ months diet stage card
  ///
  /// In en, this message translates to:
  /// **'Your toddler can now share most family meals — just softer, less spicy, and cut into small pieces.'**
  String get dietChartStage12PlusTip;

  /// Avoid-list item: water
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get dietChartAvoidWater;

  /// Avoid-list item: juice
  ///
  /// In en, this message translates to:
  /// **'Juice'**
  String get dietChartAvoidJuice;

  /// Avoid-list item: solids
  ///
  /// In en, this message translates to:
  /// **'Solids'**
  String get dietChartAvoidSolids;

  /// Avoid-list item: honey
  ///
  /// In en, this message translates to:
  /// **'Honey'**
  String get dietChartAvoidHoney;

  /// Avoid-list item: salt
  ///
  /// In en, this message translates to:
  /// **'Salt'**
  String get dietChartAvoidSalt;

  /// Avoid-list item: sugar
  ///
  /// In en, this message translates to:
  /// **'Sugar'**
  String get dietChartAvoidSugar;

  /// Avoid-list item: whole nuts
  ///
  /// In en, this message translates to:
  /// **'Whole nuts'**
  String get dietChartAvoidWholeNuts;

  /// Avoid-list item: popcorn
  ///
  /// In en, this message translates to:
  /// **'Popcorn'**
  String get dietChartAvoidPopcorn;

  /// Avoid-list item: whole grapes
  ///
  /// In en, this message translates to:
  /// **'Whole grapes'**
  String get dietChartAvoidWholeGrapes;

  /// Avoid-list item: hard foods
  ///
  /// In en, this message translates to:
  /// **'Hard foods'**
  String get dietChartAvoidHardFoods;

  /// Title of the meal planner card on the diet chart screen
  ///
  /// In en, this message translates to:
  /// **'Meal Planner'**
  String get dietChartMealPlannerTitle;

  /// Subtitle of the meal planner card on the diet chart screen
  ///
  /// In en, this message translates to:
  /// **'Plan meals & feeding'**
  String get dietChartMealPlannerSubtitle;

  /// Toggle option label to view the daily meal plan
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dietChartToggleDaily;

  /// Toggle option label to view the weekly meal plan
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get dietChartToggleWeekly;

  /// Meal planner table column header: time
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get dietChartColumnTime;

  /// Meal planner table column header: meal
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get dietChartColumnMeal;

  /// Meal planner table column header: food
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get dietChartColumnFood;

  /// Meal planner table column header: quantity
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get dietChartColumnQuantity;

  /// Meal planner table column header: action
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get dietChartColumnAction;

  /// Button label to add a new meal entry to the meal planner
  ///
  /// In en, this message translates to:
  /// **'Add Meal'**
  String get dietChartAddMealButton;

  /// Footer link at the bottom of the meal planner card that opens the full planner
  ///
  /// In en, this message translates to:
  /// **'View full planner'**
  String get dietChartViewFullPlanner;

  /// Default meal name: breakfast
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get dietChartMealBreakfast;

  /// Default meal name: snack
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get dietChartMealSnack;

  /// Default meal name: lunch
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get dietChartMealLunch;

  /// Default meal name: dinner
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get dietChartMealDinner;

  /// Default meal planner food item: banana puree
  ///
  /// In en, this message translates to:
  /// **'Banana Puree'**
  String get dietChartFoodBananaPuree;

  /// Default meal planner food item: apple puree
  ///
  /// In en, this message translates to:
  /// **'Apple Puree'**
  String get dietChartFoodApplePuree;

  /// Default meal planner food item: rice cereal
  ///
  /// In en, this message translates to:
  /// **'Rice Cereal'**
  String get dietChartFoodRiceCereal;

  /// Default meal planner food item: pear puree
  ///
  /// In en, this message translates to:
  /// **'Pear Puree'**
  String get dietChartFoodPearPuree;

  /// Default meal planner food item: mashed vegetables
  ///
  /// In en, this message translates to:
  /// **'Mashed Vegetables'**
  String get dietChartFoodMashedVegetables;

  /// Default meal planner quantity: 2 tablespoons
  ///
  /// In en, this message translates to:
  /// **'2 tbsp'**
  String get dietChartQty2Tbsp;

  /// Default meal planner quantity: 3 tablespoons
  ///
  /// In en, this message translates to:
  /// **'3 tbsp'**
  String get dietChartQty3Tbsp;

  /// Title of the add/edit meal dialog when adding a new meal
  ///
  /// In en, this message translates to:
  /// **'Add meal'**
  String get dietChartAddMealTitle;

  /// Title of the add/edit meal dialog when editing an existing meal
  ///
  /// In en, this message translates to:
  /// **'Edit meal'**
  String get dietChartEditMealTitle;

  /// Label for the time text field in the add/edit meal dialog
  ///
  /// In en, this message translates to:
  /// **'Time (e.g. 09:00 AM)'**
  String get dietChartTimeFieldLabel;

  /// Label for the meal name text field in the add/edit meal dialog
  ///
  /// In en, this message translates to:
  /// **'Meal (e.g. Snack)'**
  String get dietChartMealFieldLabel;

  /// Label for the food text field in the add/edit meal dialog
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get dietChartFoodFieldLabel;

  /// Label for the quantity text field in the add/edit meal dialog
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get dietChartQuantityFieldLabel;

  /// App bar title on the 3-in-1 growth chart screen
  ///
  /// In en, this message translates to:
  /// **'Growth Chart'**
  String get growthChartTitle;

  /// App bar subtitle on the growth chart screen
  ///
  /// In en, this message translates to:
  /// **'Length, head circumference and weight over time'**
  String get growthChartSubtitle;

  /// Panel title for the length/height growth curve
  ///
  /// In en, this message translates to:
  /// **'Length / Height'**
  String get growthChartMetricHeight;

  /// Panel title for the head circumference growth curve
  ///
  /// In en, this message translates to:
  /// **'Head circumference'**
  String get growthChartMetricHead;

  /// Panel title for the weight growth curve
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get growthChartMetricWeight;

  /// Label on the age-range selector, e.g. '24 mo'
  ///
  /// In en, this message translates to:
  /// **'{months} mo'**
  String growthChartRangeMonths(int months);

  /// Compact month label on the chart's age axis, e.g. '6m'
  ///
  /// In en, this message translates to:
  /// **'{months}m'**
  String growthChartAxisMonthShort(int months);

  /// Most recent measurement shown in a growth panel header
  ///
  /// In en, this message translates to:
  /// **'Latest {value} {unit}'**
  String growthChartLatestValue(String value, String unit);

  /// Empty state when no growth measurements exist at all
  ///
  /// In en, this message translates to:
  /// **'No measurements logged yet. Add your baby\'s weight, length or head circumference to start the chart.'**
  String get growthChartEmpty;

  /// Button that opens the tracker to log a growth measurement
  ///
  /// In en, this message translates to:
  /// **'Log a measurement'**
  String get growthChartLogMeasurement;

  /// Shown in a growth panel that has no measurements
  ///
  /// In en, this message translates to:
  /// **'Nothing logged for this measurement yet.'**
  String get growthChartNoDataForMetric;

  /// Shown in a growth panel with a single measurement, too few to draw a line
  ///
  /// In en, this message translates to:
  /// **'One measurement so far — log another to see a curve.'**
  String get growthChartNeedTwoPoints;

  /// Shown when the baby has no birth date, which the chart's age axis needs
  ///
  /// In en, this message translates to:
  /// **'Add your baby\'s birth date so measurements can be plotted against their age.'**
  String get growthChartNoBirthDate;

  /// Button that opens baby details to set the birth date
  ///
  /// In en, this message translates to:
  /// **'Add birth date'**
  String get growthChartAddBirthDate;

  /// Error shown when growth data fails to load
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the growth measurements.'**
  String get growthChartLoadError;

  /// Note explaining that WHO percentile bands are not drawn yet, so a bare curve is not read as a clinical judgement
  ///
  /// In en, this message translates to:
  /// **'This chart shows your baby\'s own measurements. WHO percentile ranges aren\'t shown yet — talk to your pediatrician about how your baby\'s growth compares.'**
  String get growthChartBandsPending;

  /// WHO attribution plus a non-diagnostic disclaimer, shown under the growth chart
  ///
  /// In en, this message translates to:
  /// **'The shaded band shows the 15th to 85th percentiles from the WHO Child Growth Standards (2006) — most babies fall within it. This is a tracking tool, not a diagnosis — your pediatrician is the best guide to your baby\'s growth.'**
  String get growthChartBandsAttribution;

  /// Shown when the baby's sex is unset, which is required to pick the correct WHO reference table
  ///
  /// In en, this message translates to:
  /// **'Add your baby\'s sex to see the WHO percentile ranges — the standards differ for boys and girls, so we don\'t show a blended curve.'**
  String get growthChartBandsNeedSex;

  /// Button that opens baby details to set the baby's sex
  ///
  /// In en, this message translates to:
  /// **'Add sex'**
  String get growthChartSetSex;

  /// Label for the recommended-starting-age text field in the add/edit meal dialog
  ///
  /// In en, this message translates to:
  /// **'From age (e.g. 6+ months)'**
  String get dietChartAgeFieldLabel;

  /// Recommended starting age shown next to a meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'4+ months'**
  String get dietChartAge4PlusMonths;

  /// Recommended starting age shown next to a meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'6+ months'**
  String get dietChartAge6PlusMonths;

  /// Age label for toddler meal-planner items
  ///
  /// In en, this message translates to:
  /// **'1–2 years'**
  String get dietChartAge1To2Years;

  /// Meal name for the toddler evening milk
  ///
  /// In en, this message translates to:
  /// **'Evening milk'**
  String get dietChartMealEveningMilk;

  /// Toddler meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'Oatmeal / porridge'**
  String get dietChartFoodOatmeal;

  /// Toddler meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'Soft fruit pieces'**
  String get dietChartFoodSoftFruit;

  /// Toddler meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'Roti with dal'**
  String get dietChartFoodRotiDal;

  /// Toddler meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'Curd rice'**
  String get dietChartFoodCurdRice;

  /// Toddler meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get dietChartFoodMilk;

  /// Toddler meal-planner food item
  ///
  /// In en, this message translates to:
  /// **'Veg khichdi'**
  String get dietChartFoodVegKhichdi;

  /// Toddler portion size
  ///
  /// In en, this message translates to:
  /// **'½ cup'**
  String get dietChartQtyHalfCup;

  /// Toddler portion size
  ///
  /// In en, this message translates to:
  /// **'1 small bowl'**
  String get dietChartQty1SmallBowl;

  /// Toddler portion size
  ///
  /// In en, this message translates to:
  /// **'1 small roti'**
  String get dietChartQty1Roti;

  /// Toddler portion size
  ///
  /// In en, this message translates to:
  /// **'1 glass'**
  String get dietChartQty1Glass;

  /// Fallback meal name used when the user leaves the meal name field blank in the add/edit meal dialog
  ///
  /// In en, this message translates to:
  /// **'Meal'**
  String get dietChartDefaultMealName;

  /// Snackbar message shown after deleting a meal planner entry
  ///
  /// In en, this message translates to:
  /// **'Removed {meal} — {food}'**
  String dietChartMealRemovedMessage(String meal, String food);

  /// Snackbar action button label to undo a meal deletion
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get dietChartUndoButton;

  /// Badge label shown on the diet stage card matching the baby's current age
  ///
  /// In en, this message translates to:
  /// **'NOW'**
  String get dietChartNowBadge;

  /// Section heading on a diet stage card listing what to feed
  ///
  /// In en, this message translates to:
  /// **'What to feed'**
  String get dietChartWhatToFeedLabel;

  /// Section heading on a diet stage card listing foods to avoid
  ///
  /// In en, this message translates to:
  /// **'Avoid'**
  String get dietChartAvoidLabel;

  /// Title of the closing note card on the diet chart screen
  ///
  /// In en, this message translates to:
  /// **'Every baby is unique'**
  String get dietChartUniqueBabyTitle;

  /// Body text of the closing note card on the diet chart screen
  ///
  /// In en, this message translates to:
  /// **'Follow your baby\'s cues and consult your pediatrician.'**
  String get dietChartUniqueBabyBody;

  /// App bar title on the Sounds screen
  ///
  /// In en, this message translates to:
  /// **'Sounds & Lullabies'**
  String get soundsAppBarTitle;

  /// App bar subtitle on the Sounds screen
  ///
  /// In en, this message translates to:
  /// **'Calm your baby. Gently.'**
  String get soundsAppBarSubtitle;

  /// Tab label to show all sounds on the Sounds screen
  ///
  /// In en, this message translates to:
  /// **'All Sounds'**
  String get soundsTabAllSounds;

  /// Tab label to show only favorited sounds on the Sounds screen
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get soundsTabFavorites;

  /// Empty state message shown on the Favorites tab of the Sounds screen when no sounds are favorited
  ///
  /// In en, this message translates to:
  /// **'No favorites added yet.'**
  String get soundsNoFavoritesYet;

  /// Snackbar message shown when a sound fails to play
  ///
  /// In en, this message translates to:
  /// **'Could not play {name}'**
  String soundsCouldNotPlay(String name);

  /// Subtitle shown under the sound name on the mini player, describing the audio category
  ///
  /// In en, this message translates to:
  /// **'Ambient Audio'**
  String get soundsAmbientAudioLabel;

  /// Label above the sleep timer chip row on the mini player
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get soundsSleepTimerLabel;

  /// Sleep timer chip label meaning no auto-stop timer is set
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get soundsSleepChipOff;

  /// Sleep timer chip label showing the auto-stop duration in minutes, e.g. '30m'
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String soundsSleepChipMinutes(int minutes);

  /// Button label to stop the currently playing sound
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get soundsStopButton;

  /// Name of the ABCD Song track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'ABCD Song'**
  String get soundNameAbcdSong;

  /// Name of the Baa Baa Black Sheep track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Baa Baa Black Sheep'**
  String get soundNameBaaBaaBlackSheep;

  /// Name of the Bingo track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Bingo'**
  String get soundNameBingo;

  /// Name of the Brahms Lullaby track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Brahms Lullaby'**
  String get soundNameBrahmsLullaby;

  /// Name of the Calming Rain track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Calming Rain'**
  String get soundNameCalmingRain;

  /// Name of the Head Shoulders (Knees and Toes) track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Head Shoulders'**
  String get soundNameHeadShoulders;

  /// Name of the Heartbeat track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Heartbeat'**
  String get soundNameHeartbeat;

  /// Name of the Hey Diddle Diddle track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Hey Diddle'**
  String get soundNameHeyDiddle;

  /// Name of the Hickory Dickory Dock track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Hickory Dickory'**
  String get soundNameHickoryDickory;

  /// Name of the Humming track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Humming'**
  String get soundNameHumming;

  /// Name of the Hush Little Baby track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Hush Little Baby'**
  String get soundNameHushLittleBaby;

  /// Name of the I Am A Little Teapot track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'I Am A Little Teapot'**
  String get soundNameIAmALittleTeapot;

  /// Name of the If You're Happy And You Know It track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'If You\'re Happy'**
  String get soundNameIfYoureHappy;

  /// Name of the Incy Wincy Spider track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Incy Wincy Spider'**
  String get soundNameIncyWincySpider;

  /// Name of the Low Pink Noise track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Low Pink Noise'**
  String get soundNameLowPinkNoise;

  /// Name of the Lullaby (Baby Sleep Music) track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Lullaby'**
  String get soundNameLullaby;

  /// Name of the Mary Had A Little Lamb track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Mary Had A Little Lamb'**
  String get soundNameMaryHadALittleLamb;

  /// Name of the Old MacDonald Had A Farm track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Old MacDonald'**
  String get soundNameOldMacDonald;

  /// Name of the One Two Buckle My Shoe track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'One Two Buckle My Shoe'**
  String get soundNameOneTwoBuckleMyShoe;

  /// Name of the Pat-a-Cake track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Pat-a-Cake'**
  String get soundNamePatACake;

  /// Name of the Peace Relax Rain And Thunder track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Peace Relax Rain'**
  String get soundNamePeaceRelaxRain;

  /// Name of the Rock-a-bye Baby track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Rock-a-bye Baby'**
  String get soundNameRockABye;

  /// Name of the Row Row Row Your Boat track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Row Row Row Your Boat'**
  String get soundNameRowRowRowYourBoat;

  /// Name of the Soft Brown Noise track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Soft Brown Noise'**
  String get soundNameSoftBrownNoise;

  /// Name of the Soft Lullaby in Spanish track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Soft Lullaby (Spanish)'**
  String get soundNameSoftLullabySpanish;

  /// Name of the Soothing Ocean Waves track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Soothing Ocean Waves'**
  String get soundNameSoothingOceanWaves;

  /// Name of the The Forest Is Dreaming Lullaby track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'The Forest Is Dreaming'**
  String get soundNameTheForestIsDreaming;

  /// Name of the Twinkle Twinkle Little Star track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Twinkle Twinkle'**
  String get soundNameTwinkleTwinkle;

  /// Name of the Wheels On The Bus track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'Wheels On The Bus'**
  String get soundNameWheelsOnTheBus;

  /// Name of the White Noise track in the Sounds library
  ///
  /// In en, this message translates to:
  /// **'White Noise'**
  String get soundNameWhiteNoise;

  /// Snackbar message on the Sleep Prediction screen when a sub-minute sleep session is discarded instead of logged
  ///
  /// In en, this message translates to:
  /// **'Too short to log — sleep discarded'**
  String get sleepPredictionDiscardedTooShort;

  /// Snackbar message on the Sleep Prediction screen after logging a completed sleep session, e.g. 'Sleep logged · 45m'
  ///
  /// In en, this message translates to:
  /// **'Sleep logged · {minutes}m'**
  String sleepPredictionLoggedMinutes(int minutes);

  /// PM time-of-day suffix used when formatting a time on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get sleepPredictionPm;

  /// AM time-of-day suffix used when formatting a time on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get sleepPredictionAm;

  /// Sweet-spot label on the Sleep Prediction screen while a sleep timer is running, showing when it started
  ///
  /// In en, this message translates to:
  /// **'started at {time}'**
  String sleepPredictionStartedAt(String time);

  /// Sweet-spot label on the Sleep Prediction screen shown when the predicted sleep window has already passed
  ///
  /// In en, this message translates to:
  /// **'window passed — offer sleep now'**
  String get sleepPredictionWindowPassed;

  /// Uppercase nap-card title shown on the Sleep Prediction screen while a sleep timer is running
  ///
  /// In en, this message translates to:
  /// **'SLEEPING NOW'**
  String get sleepPredictionSleepingNowLabel;

  /// Uppercase nap-card title shown on the Sleep Prediction screen when the prediction is for bedtime rather than a nap
  ///
  /// In en, this message translates to:
  /// **'BEDTIME'**
  String get sleepPredictionBedtimeLabel;

  /// Uppercase nap-card title shown on the Sleep Prediction screen for a regular predicted nap; also reused in title case as 'Next Nap' label for the hero section
  ///
  /// In en, this message translates to:
  /// **'NEXT NAP'**
  String get sleepPredictionNextNapLabel;

  /// Compact minutes value shown on the Sleep Prediction hero card while a sleep timer is running, e.g. '12m'
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String sleepPredictionMinutesShort(int minutes);

  /// Caption on the Sleep Prediction hero card showing minutes remaining until the predicted nap, e.g. 'in 20 min'
  ///
  /// In en, this message translates to:
  /// **'in {minutes} min'**
  String sleepPredictionInMinutes(int minutes);

  /// Pill label on the Sleep Prediction hero card showing the best predicted sleep window text
  ///
  /// In en, this message translates to:
  /// **'Best window: {window}'**
  String sleepPredictionBestWindow(String window);

  /// Header title of the sleep schedule card on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'Sleep Schedule'**
  String get sleepPredictionScheduleTitle;

  /// Confidence badge label on the Sleep Prediction screen when the prediction engine is still learning the baby's pattern
  ///
  /// In en, this message translates to:
  /// **'Learning…'**
  String get sleepPredictionLearningEllipsis;

  /// Confidence badge label on the Sleep Prediction screen showing the prediction confidence level, e.g. 'High confidence'
  ///
  /// In en, this message translates to:
  /// **'{confidence} confidence'**
  String sleepPredictionConfidenceLabel(String confidence);

  /// Title of the subscription paywall screen
  ///
  /// In en, this message translates to:
  /// **'OneBaby Premium'**
  String get premiumTitle;

  /// One-line subtitle under the paywall title
  ///
  /// In en, this message translates to:
  /// **'Unlock the smart tools and your baby\'s full history.'**
  String get premiumSubtitle;

  /// Paywall bullet for the AI cry analysis feature
  ///
  /// In en, this message translates to:
  /// **'Cry Analyzer — understand what your baby needs'**
  String get premiumFeatureCry;

  /// Paywall bullet for the sleep prediction feature
  ///
  /// In en, this message translates to:
  /// **'Sleep Prediction — know the next nap window'**
  String get premiumFeatureSleep;

  /// Paywall bullet for growth charts
  ///
  /// In en, this message translates to:
  /// **'Growth charts on WHO standards'**
  String get premiumFeatureGrowth;

  /// Paywall bullet for the health records feature
  ///
  /// In en, this message translates to:
  /// **'Health Records — prescriptions and lab results'**
  String get premiumFeatureRecords;

  /// Paywall bullet for unlimited history; free accounts keep {days} days
  ///
  /// In en, this message translates to:
  /// **'Unlimited history and data export'**
  String get premiumFeatureHistory;

  /// Explains the free-tier history window on the paywall
  ///
  /// In en, this message translates to:
  /// **'Free accounts keep the last {days} days.'**
  String premiumFreeHistoryNote(int days);

  /// Label for the monthly subscription plan
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get premiumPlanMonthly;

  /// Label for the annual subscription plan
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get premiumPlanAnnual;

  /// Badge on the annual plan
  ///
  /// In en, this message translates to:
  /// **'Best value'**
  String get premiumBestValue;

  /// Primary button that starts the store purchase flow
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get premiumSubscribeButton;

  /// Button that re-reads existing purchases from the store
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get premiumRestoreButton;

  /// Shown on the paywall when the user already subscribes
  ///
  /// In en, this message translates to:
  /// **'Premium is active'**
  String get premiumActiveTitle;

  /// Next renewal date for an auto-renewing subscription
  ///
  /// In en, this message translates to:
  /// **'Renews on {date}'**
  String premiumRenewsOn(String date);

  /// End date shown when auto-renew has been turned off
  ///
  /// In en, this message translates to:
  /// **'Access ends on {date}'**
  String premiumEndsOn(String date);

  /// Tells the user where to cancel, as both stores require
  ///
  /// In en, this message translates to:
  /// **'Manage or cancel any time in your store account.'**
  String get premiumManageNote;

  /// Shown when the billing service cannot be reached
  ///
  /// In en, this message translates to:
  /// **'The store isn\'t reachable right now. Please try again shortly.'**
  String get premiumStoreUnavailable;

  /// Shown when the store charged the user but our server verification has not completed
  ///
  /// In en, this message translates to:
  /// **'Your purchase went through, but we couldn\'t confirm it yet. It will unlock automatically — pull to refresh.'**
  String get premiumVerificationPending;

  /// Title on the locked-feature placeholder
  ///
  /// In en, this message translates to:
  /// **'A Premium feature'**
  String get premiumLockedTitle;

  /// Button on a locked feature that opens the paywall
  ///
  /// In en, this message translates to:
  /// **'See Premium'**
  String get premiumLockedCta;

  /// Shown in Logs when a free account scrolls past its history window
  ///
  /// In en, this message translates to:
  /// **'Older entries are part of Premium.'**
  String get premiumHistoryLockedNote;

  /// Medical disclaimer shown on the Sleep Prediction screen beneath the predicted window, matching the disclaimer the Cry Analyzer carries
  ///
  /// In en, this message translates to:
  /// **'Guidance, not medical advice. Every baby is different — follow your baby\'s cues, and talk to your pediatrician about sleep concerns.'**
  String get sleepPredictionGuidanceDisclaimer;

  /// Confidence badge on the Sleep Prediction screen when the prediction is personalized to this baby and at least 5 days have sleep logs
  ///
  /// In en, this message translates to:
  /// **'High confidence'**
  String get sleepConfidenceHighBadge;

  /// Confidence badge on the Sleep Prediction screen when the prediction is personalized to this baby but fewer than 5 days have sleep logs
  ///
  /// In en, this message translates to:
  /// **'Medium confidence'**
  String get sleepConfidenceMediumBadge;

  /// Home screen banner showing the predicted daytime nap window, e.g. 'Next nap window: 1:40 PM – 2:05 PM'
  ///
  /// In en, this message translates to:
  /// **'Next nap window: {start} – {end}'**
  String sleepBannerNapWindow(String start, String end);

  /// Home screen banner showing the predicted bedtime window, e.g. 'Bedtime window: 7:10 PM – 7:30 PM'
  ///
  /// In en, this message translates to:
  /// **'Bedtime window: {start} – {end}'**
  String sleepBannerBedtimeWindow(String start, String end);

  /// Push notification title sent ~10 minutes before the predicted nap window opens
  ///
  /// In en, this message translates to:
  /// **'Nap window soon 😴'**
  String get sleepReminderNapTitle;

  /// Push notification title sent ~10 minutes before the predicted bedtime window opens
  ///
  /// In en, this message translates to:
  /// **'Bedtime window soon 🌙'**
  String get sleepReminderBedtimeTitle;

  /// Push notification body for the sleep-window heads-up, where {time} is the localized start of the predicted window
  ///
  /// In en, this message translates to:
  /// **'Baby\'s sleep window opens around {time} — start winding down.'**
  String sleepReminderBody(String time);

  /// Wake-window pill text on the Sleep Prediction schedule card while a sleep timer is running
  ///
  /// In en, this message translates to:
  /// **'Sleeping {minutes}m 😴'**
  String sleepPredictionSleepingEmoji(int minutes);

  /// Wake-window pill text on the Sleep Prediction schedule card when the prediction is personalized to the baby's own logged data
  ///
  /// In en, this message translates to:
  /// **'{elapsed} / {window} min wake window (personalized)'**
  String sleepPredictionWakeWindowPersonalized(int elapsed, int window);

  /// Wake-window pill text on the Sleep Prediction schedule card when the prediction uses age-based norms only
  ///
  /// In en, this message translates to:
  /// **'{elapsed} / {window} min wake window'**
  String sleepPredictionWakeWindow(int elapsed, int window);

  /// Timeline tile title on the Sleep Prediction screen for the most recent sleep end
  ///
  /// In en, this message translates to:
  /// **'Last wake'**
  String get sleepPredictionLastWakeTitle;

  /// Timeline tile subtitle on the Sleep Prediction screen for a completed sleep session
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get sleepPredictionCompletedLabel;

  /// Timeline tile title on the Sleep Prediction screen when the next prediction is bedtime
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get sleepPredictionBedtimeTileTitle;

  /// Timeline tile title on the Sleep Prediction screen when the next prediction is a nap
  ///
  /// In en, this message translates to:
  /// **'Next nap'**
  String get sleepPredictionNextNapTileTitle;

  /// Timeline tile subtitle/time on the Sleep Prediction screen indicating the predicted moment is now
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get sleepPredictionNowLabel;

  /// Timeline tile subtitle on the Sleep Prediction screen showing minutes remaining until the next nap, e.g. 'In 15 min'
  ///
  /// In en, this message translates to:
  /// **'In {minutes} min'**
  String sleepPredictionInMinutesShort(int minutes);

  /// Timeline tile title on the Sleep Prediction screen for the rough projected nap after the next one
  ///
  /// In en, this message translates to:
  /// **'Following nap'**
  String get sleepPredictionFollowingNapTitle;

  /// Timeline tile subtitle on the Sleep Prediction screen for a rough estimated future time
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get sleepPredictionEstimatedLabel;

  /// Coaching tip on the Sleep Prediction screen shown when there are fewer than 3 days of logged data
  ///
  /// In en, this message translates to:
  /// **'Based on age norms for now — log naps for 3–5 days and this prediction personalizes to your baby.'**
  String get sleepPredictionAgeNormsTip;

  /// Coaching tip on the Sleep Prediction screen shown once there are at least 3 days of logged data
  ///
  /// In en, this message translates to:
  /// **'Treat this like a weather forecast — also watch for sleepy cues: eye rubbing, yawning, zoning out.'**
  String get sleepPredictionWeatherForecastTip;

  /// Title of the awake-time progress card on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'Awake Time'**
  String get sleepPredictionAwakeTimeTitle;

  /// Subtitle on the awake-time progress card shown while a sleep timer is running
  ///
  /// In en, this message translates to:
  /// **'Sleeping — awake timer paused'**
  String get sleepPredictionAwakeTimerPaused;

  /// Subtitle on the awake-time progress card showing elapsed vs. total wake-window minutes, e.g. '30 min of 90 min'
  ///
  /// In en, this message translates to:
  /// **'{elapsed} min of {window} min'**
  String sleepPredictionMinOfMin(int elapsed, int window);

  /// Status message on the awake-time card shown while a sleep timer is running
  ///
  /// In en, this message translates to:
  /// **'Baby is sleeping — tap Stop below when they wake'**
  String get sleepPredictionStatusSleepingNow;

  /// Status message on the awake-time card shown when there is no sleep log yet
  ///
  /// In en, this message translates to:
  /// **'Log a sleep to start tracking awake time'**
  String get sleepPredictionStatusNoLogYet;

  /// Status message on the awake-time card shown when the baby is past the predicted wake window
  ///
  /// In en, this message translates to:
  /// **'Past the window — baby may be overtired'**
  String get sleepPredictionStatusOvertired;

  /// Status message on the awake-time card shown when the baby is at 70%+ of the wake window
  ///
  /// In en, this message translates to:
  /// **'Baby may become sleepy soon'**
  String get sleepPredictionStatusSleepySoon;

  /// Status message on the awake-time card shown when the baby is well within the wake window
  ///
  /// In en, this message translates to:
  /// **'Baby should be comfortably awake'**
  String get sleepPredictionStatusComfortablyAwake;

  /// Title of the today's-timeline card on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'Today\'s Timeline'**
  String get sleepPredictionTodaysTimelineTitle;

  /// Empty state message on the today's-timeline card when no sleep has been logged today
  ///
  /// In en, this message translates to:
  /// **'No sleep logged today yet — start a nap to build your timeline.'**
  String get sleepPredictionNoSleepLoggedToday;

  /// Timeline item label for a numbered nap entry on the Sleep Prediction screen, e.g. 'Nap 2'
  ///
  /// In en, this message translates to:
  /// **'Nap {number}'**
  String sleepPredictionNapNumber(int number);

  /// Timeline item label on the Sleep Prediction screen marking when the baby woke from a logged nap
  ///
  /// In en, this message translates to:
  /// **'Awake'**
  String get sleepPredictionAwakeLabel;

  /// Timeline item label on the Sleep Prediction screen for the predicted next nap entry
  ///
  /// In en, this message translates to:
  /// **'Next Nap (Predicted)'**
  String get sleepPredictionNextNapPredictedLabel;

  /// Sleep tip card body on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'Watch for yawning, eye rubbing and fussiness — the real signal is the baby, not the clock.'**
  String get sleepPredictionWatchForCuesTip;

  /// Second sleep tip card body on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'Log more naps to improve accuracy'**
  String get sleepPredictionLogMoreNapsTip;

  /// Sticky bottom CTA button label on the Sleep Prediction screen
  ///
  /// In en, this message translates to:
  /// **'Log a Sleep'**
  String get sleepPredictionLogASleepButton;

  /// Bottom nav bar sleep-toggle button label on the Sleep Prediction screen while a sleep timer is running
  ///
  /// In en, this message translates to:
  /// **'Sleeping {minutes}m — tap to stop & log'**
  String sleepPredictionTapToStopAndLog(int minutes);

  /// Bottom nav bar sleep-toggle button label on the Sleep Prediction screen when no sleep timer is running
  ///
  /// In en, this message translates to:
  /// **'Start sleep now'**
  String get sleepPredictionStartSleepNow;

  /// Error state message on the Sleep Prediction screen when the sleep logs fail to load
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get sleepPredictionSomethingWentWrong;

  /// App bar title on the breastfeeding tracker screen
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding'**
  String get bfScreenTitle;

  /// App bar subtitle on the breastfeeding screen while a session timer is running
  ///
  /// In en, this message translates to:
  /// **'Session in progress...'**
  String get bfSessionInProgress;

  /// App bar subtitle on the breastfeeding screen when no session is active
  ///
  /// In en, this message translates to:
  /// **'Track nursing sessions.'**
  String get bfTrackNursingSessions;

  /// Button label to stop and log the current breastfeeding session
  ///
  /// In en, this message translates to:
  /// **'Log & Stop'**
  String get bfLogAndStopButton;

  /// Button label to start a new breastfeeding session timer
  ///
  /// In en, this message translates to:
  /// **'Start Session'**
  String get bfStartSessionButton;

  /// Label above the side-selection chips on the breastfeeding screen
  ///
  /// In en, this message translates to:
  /// **'Select Side'**
  String get bfSelectSideLabel;

  /// Side selection option: left
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get bfSideLeft;

  /// Side selection option: right
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get bfSideRight;

  /// Side selection option: both
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get bfSideBoth;

  /// Hint text for the notes text field on the breastfeeding screen
  ///
  /// In en, this message translates to:
  /// **'Add notes...'**
  String get bfAddNotesHint;

  /// Heading above the list of today's breastfeeding sessions
  ///
  /// In en, this message translates to:
  /// **'Today\'s Sessions'**
  String get bfTodaysSessionsHeading;

  /// List tile title showing which side a breastfeeding session was on, e.g. 'Left Side'
  ///
  /// In en, this message translates to:
  /// **'{side} Side'**
  String bfSideLabel(String side);

  /// Duration in minutes shown as the trailing text of a breastfeeding session list tile
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String bfMinutesShort(int minutes);

  /// Error message shown when today's breastfeeding sessions fail to load
  ///
  /// In en, this message translates to:
  /// **'Error loading'**
  String get bfErrorLoading;

  /// Snackbar message shown when saving a breastfeeding session fails
  ///
  /// In en, this message translates to:
  /// **'Could not save — check your connection and try again.'**
  String get bfSaveError;

  /// App bar title on the Myth Busters screen
  ///
  /// In en, this message translates to:
  /// **'Myth Busters'**
  String get mythBustersTitle;

  /// App bar subtitle on the Myth Busters screen
  ///
  /// In en, this message translates to:
  /// **'Tap a myth to reveal the truth.'**
  String get mythBustersSubtitle;

  /// Uppercase badge label on a myth card marking the false claim
  ///
  /// In en, this message translates to:
  /// **'MYTH'**
  String get mythBustersMythBadge;

  /// Uppercase badge label on a myth card marking the corrected fact
  ///
  /// In en, this message translates to:
  /// **'FACT'**
  String get mythBustersFactBadge;

  /// Category tag for a Myth Busters entry about feeding
  ///
  /// In en, this message translates to:
  /// **'Feeding'**
  String get mythCategoryFeeding;

  /// Category tag for a Myth Busters entry about crying
  ///
  /// In en, this message translates to:
  /// **'Crying'**
  String get mythCategoryCrying;

  /// Category tag for a Myth Busters entry about sleep
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get mythCategorySleep;

  /// Category tag for a Myth Busters entry about health
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get mythCategoryHealth;

  /// Category tag for a Myth Busters entry about development
  ///
  /// In en, this message translates to:
  /// **'Development'**
  String get mythCategoryDevelopment;

  /// Myth Busters entry 1: the myth claim (feeding/honey)
  ///
  /// In en, this message translates to:
  /// **'Babies should be given honey to soothe colic or for taste.'**
  String get mythBuster1Myth;

  /// Myth Busters entry 1: the corrected fact (feeding/honey)
  ///
  /// In en, this message translates to:
  /// **'Honey must NEVER be given to babies under 12 months. It can contain Clostridium botulinum spores that cause infant botulism — a life-threatening paralytic illness. A baby\'s gut cannot prevent spore germination the way an adult\'s can.'**
  String get mythBuster1Fact;

  /// Myth Busters entry 2: the myth claim (feeding/water)
  ///
  /// In en, this message translates to:
  /// **'Giving water helps keep the baby hydrated, especially in hot weather.'**
  String get mythBuster2Myth;

  /// Myth Busters entry 2: the corrected fact (feeding/water)
  ///
  /// In en, this message translates to:
  /// **'Babies under 6 months get all the hydration they need from breast milk or formula, which is 87–88% water. Giving extra water dilutes sodium in the blood (hyponatremia) and can cause seizures. It also reduces milk intake and supply.'**
  String get mythBuster2Fact;

  /// Myth Busters entry 3: the myth claim (feeding/formula vs breastfeeding sleep)
  ///
  /// In en, this message translates to:
  /// **'Formula-fed babies sleep longer and better than breastfed babies.'**
  String get mythBuster3Myth;

  /// Myth Busters entry 3: the corrected fact (feeding/formula vs breastfeeding sleep)
  ///
  /// In en, this message translates to:
  /// **'Studies show formula-fed babies may have slightly longer sleep stretches early on, but this does not translate to better overall sleep outcomes. Breastfed babies wake more frequently because breast milk digests faster — this is biologically normal and protective.'**
  String get mythBuster3Fact;

  /// Myth Busters entry 4: the myth claim (crying/cry it out)
  ///
  /// In en, this message translates to:
  /// **'Letting your baby cry it out from birth teaches independence.'**
  String get mythBuster4Myth;

  /// Myth Busters entry 4: the corrected fact (crying/cry it out)
  ///
  /// In en, this message translates to:
  /// **'Newborns are neurologically incapable of self-soothing before 4–6 months. Promptly responding to infant cries builds secure attachment and emotional regulation. Research shows responsive parenting in infancy does NOT produce dependent children.'**
  String get mythBuster4Fact;

  /// Myth Busters entry 5: the myth claim (crying/assumed hunger)
  ///
  /// In en, this message translates to:
  /// **'If your baby is crying, they must be hungry.'**
  String get mythBuster5Myth;

  /// Myth Busters entry 5: the corrected fact (crying/assumed hunger)
  ///
  /// In en, this message translates to:
  /// **'Hunger is just one reason babies cry. Others include overtiredness, overstimulation, trapped wind, temperature discomfort, a wet nappy, needing contact, or pain. Using a feeding checklist before offering every feed prevents overfeeding.'**
  String get mythBuster5Fact;

  /// Myth Busters entry 6: the myth claim (sleep/sleeping through by 3 months)
  ///
  /// In en, this message translates to:
  /// **'Babies should sleep through the night by 3 months.'**
  String get mythBuster6Myth;

  /// Myth Busters entry 6: the corrected fact (sleep/sleeping through by 3 months)
  ///
  /// In en, this message translates to:
  /// **'Night-waking is biologically normal for infants throughout the first year and beyond. Frequent waking supports breastfeeding, allows parents to check on the baby, and may even be protective against SIDS. \"Sleeping through\" is culturally defined, not a developmental milestone.'**
  String get mythBuster6Fact;

  /// Myth Busters entry 7: the myth claim (sleep/warm bath)
  ///
  /// In en, this message translates to:
  /// **'A warm bath before bed will always make your baby sleep.'**
  String get mythBuster7Myth;

  /// Myth Busters entry 7: the corrected fact (sleep/warm bath)
  ///
  /// In en, this message translates to:
  /// **'Bathing triggers a rise then rapid drop in body temperature that promotes sleep in some babies but can stimulate others. Observe your baby — if baths energise them, move bath time to the morning.'**
  String get mythBuster7Fact;

  /// Myth Busters entry 8: the myth claim (health/teething)
  ///
  /// In en, this message translates to:
  /// **'Teething causes high fever and diarrhoea.'**
  String get mythBuster8Myth;

  /// Myth Busters entry 8: the corrected fact (health/teething)
  ///
  /// In en, this message translates to:
  /// **'Teething may cause mild drooling, gum soreness, and slight temperature rise (below 38°C). A fever above 38°C and diarrhoea are not caused by teething — they indicate infection and require medical assessment. Using teething as a catch-all explanation can delay diagnosis.'**
  String get mythBuster8Fact;

  /// Myth Busters entry 9: the myth claim (health/kajal)
  ///
  /// In en, this message translates to:
  /// **'Putting kajal (kohl) in or around a baby\'s eyes is traditional and safe.'**
  String get mythBuster9Myth;

  /// Myth Busters entry 9: the corrected fact (health/kajal)
  ///
  /// In en, this message translates to:
  /// **'Commercial kajal/surma contains lead, which is directly absorbed through eye mucosa and skin. Lead exposure causes irreversible neurological damage and developmental delays. No amount of lead is safe for an infant. This practice, however well-intentioned, poses serious health risks.'**
  String get mythBuster9Fact;

  /// Myth Busters entry 10: the myth claim (development/baby walkers)
  ///
  /// In en, this message translates to:
  /// **'Baby walkers help babies learn to walk faster.'**
  String get mythBuster10Myth;

  /// Myth Busters entry 10: the corrected fact (development/baby walkers)
  ///
  /// In en, this message translates to:
  /// **'Multiple studies show walkers actually DELAY walking by up to 3–4 weeks. They allow babies to move without developing the core and leg strength needed for independent walking. They are also the leading cause of stair-fall injuries and are banned in Canada. Choose a stationary activity centre instead.'**
  String get mythBuster10Fact;

  /// Myth Busters entry 11: the myth claim (development/bilingualism)
  ///
  /// In en, this message translates to:
  /// **'Exposing a baby to two languages confuses them and delays speech.'**
  String get mythBuster11Myth;

  /// Myth Busters entry 11: the corrected fact (development/bilingualism)
  ///
  /// In en, this message translates to:
  /// **'Research consistently shows that bilingual exposure does not cause language delay. Bilingual babies may mix languages briefly (code-switching), which is a sign of competence, not confusion. They develop the same total vocabulary across both languages as monolingual peers.'**
  String get mythBuster11Fact;

  /// Myth Busters entry 12: the myth claim (development/oil massage)
  ///
  /// In en, this message translates to:
  /// **'Massaging a baby with oil stretches limbs and makes them stronger.'**
  String get mythBuster12Myth;

  /// Myth Busters entry 12: the corrected fact (development/oil massage)
  ///
  /// In en, this message translates to:
  /// **'Gentle baby massage with coconut or sesame oil is beneficial for bonding, skin hydration, and weight gain in premature infants. However, forcibly stretching or bending limbs — a practice sometimes called malish — can cause fractures, joint injury, and pain. Massage should always be gentle and follow the baby\'s cues.'**
  String get mythBuster12Fact;

  /// Myth Busters entry 13: the myth claim (feeding/colostrum)
  ///
  /// In en, this message translates to:
  /// **'Colostrum (the first thick yellow milk) is dirty and should be discarded.'**
  String get mythBuster13Myth;

  /// Myth Busters entry 13: the corrected fact (feeding/colostrum)
  ///
  /// In en, this message translates to:
  /// **'Colostrum is the single most valuable feed of a baby\'s life — often called \"liquid gold\". It is packed with antibodies, protein, and white blood cells that coat the newborn gut and protect against infection. Discarding it deprives the baby of its first immunisation. Feed colostrum within the first hour of birth whenever possible.'**
  String get mythBuster13Fact;

  /// Myth Busters entry 14: the myth claim (feeding/pre-lacteal feeds)
  ///
  /// In en, this message translates to:
  /// **'Giving sugar water, honey water, or janam ghutti to a newborn is a healthy tradition.'**
  String get mythBuster14Myth;

  /// Myth Busters entry 14: the corrected fact (feeding/pre-lacteal feeds)
  ///
  /// In en, this message translates to:
  /// **'Pre-lacteal feeds (anything before breast milk) increase infection risk, interfere with breastfeeding, and can cause dangerous blood-sugar swings. WHO and IAP recommend absolutely nothing but breast milk (or prescribed formula) for the first 6 months. Honey additionally carries botulism risk under 12 months.'**
  String get mythBuster14Fact;

  /// Myth Busters entry 15: the myth claim (feeding/early solids for sleep)
  ///
  /// In en, this message translates to:
  /// **'Starting solids early helps the baby sleep through the night.'**
  String get mythBuster15Myth;

  /// Myth Busters entry 15: the corrected fact (feeding/early solids for sleep)
  ///
  /// In en, this message translates to:
  /// **'Controlled studies show adding cereal or solids before 6 months does NOT improve night sleep — night-waking is driven by development, not hunger alone. Early solids do increase the risk of tummy upsets, allergies, and reduced milk intake. Start solids around 6 months when baby shows readiness signs.'**
  String get mythBuster15Fact;

  /// Myth Busters entry 16: the myth claim (health/head shaving)
  ///
  /// In en, this message translates to:
  /// **'Shaving a baby\'s head makes the hair grow back thicker and stronger.'**
  String get mythBuster16Myth;

  /// Myth Busters entry 16: the corrected fact (health/head shaving)
  ///
  /// In en, this message translates to:
  /// **'Hair thickness is determined by genetics and follicles under the skin — shaving cannot change it. Newborn hair naturally sheds and is replaced in the first year regardless. The mundan ceremony is a meaningful cultural tradition, but it has no effect on future hair quality, so there is no medical reason to do it.'**
  String get mythBuster16Fact;

  /// Myth Busters entry 17: the myth claim (health/fever bundling)
  ///
  /// In en, this message translates to:
  /// **'A baby with fever should be wrapped up warmly to \"sweat it out\".'**
  String get mythBuster17Myth;

  /// Myth Busters entry 17: the corrected fact (health/fever bundling)
  ///
  /// In en, this message translates to:
  /// **'Bundling a feverish baby traps heat and pushes the temperature higher — dangerous in infants. Dress a feverish baby in light clothing, keep the room comfortable, offer extra feeds, and use doctor-approved paracetamol dosing. Any fever ≥38°C under 3 months needs a doctor immediately.'**
  String get mythBuster17Fact;

  /// Myth Busters entry 18: the myth claim (health/talcum powder)
  ///
  /// In en, this message translates to:
  /// **'Talcum powder keeps baby dry and prevents rashes.'**
  String get mythBuster18Myth;

  /// Myth Busters entry 18: the corrected fact (health/talcum powder)
  ///
  /// In en, this message translates to:
  /// **'Inhaled talc particles can seriously damage infant lungs, and powder does little to prevent diaper rash. Paediatric guidance now advises against loose powders entirely. For rash prevention use prompt changes, gentle drying, and a zinc-oxide barrier cream instead.'**
  String get mythBuster18Fact;

  /// Myth Busters entry 19: the myth claim (development/holding spoils baby)
  ///
  /// In en, this message translates to:
  /// **'Holding your baby too much will spoil them.'**
  String get mythBuster19Myth;

  /// Myth Busters entry 19: the corrected fact (development/holding spoils baby)
  ///
  /// In en, this message translates to:
  /// **'You cannot spoil a baby with contact. Responsive holding in the first months lowers stress hormones, supports brain development, improves feeding, and builds secure attachment. Babies who are held and responded to reliably actually become MORE independent toddlers, not less.'**
  String get mythBuster19Fact;

  /// Myth Busters entry 20: the myth claim (development/bouncing causes bow legs)
  ///
  /// In en, this message translates to:
  /// **'Letting a baby stand or bounce on your lap causes bow legs.'**
  String get mythBuster20Myth;

  /// Myth Busters entry 20: the corrected fact (development/bouncing causes bow legs)
  ///
  /// In en, this message translates to:
  /// **'Mild bowing of the legs is normal in all babies and straightens naturally by age 2–3. Supported standing and bouncing does not bend bones — it strengthens leg muscles and is a healthy part of motor development. Persistent or worsening bowing after age 2 is what deserves a doctor\'s review.'**
  String get mythBuster20Fact;

  /// App bar title on the tracker history screen
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyScreenTitle;

  /// App bar subtitle on the tracker history screen (loading/error states)
  ///
  /// In en, this message translates to:
  /// **'All your tracked activities'**
  String get historyScreenSubtitle;

  /// Date group header label for entries logged today on the history screen
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get historyDateToday;

  /// Date group header label for entries logged yesterday on the history screen
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get historyDateYesterday;

  /// Empty state title on the history screen when there are no tracked entries
  ///
  /// In en, this message translates to:
  /// **'No entries yet'**
  String get historyNoEntriesYet;

  /// Empty state subtitle on the history screen when there are no tracked entries
  ///
  /// In en, this message translates to:
  /// **'Start tracking to see activity here'**
  String get historyStartTrackingPrompt;

  /// Badge showing the number of entries logged on a given day on the history screen
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String historyEntryCount(int count);

  /// Error state message on the history screen when entries fail to load
  ///
  /// In en, this message translates to:
  /// **'Failed to load history'**
  String get historyFailedToLoad;

  /// Button label to retry loading history after an error
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get historyRetryButton;

  /// History tile type label for a generic feed entry
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get historyTypeFeed;

  /// History tile type label for a breastfeed entry
  ///
  /// In en, this message translates to:
  /// **'Breastfeed'**
  String get historyTypeBreastfeed;

  /// History tile type label for a left-side breastfeed entry
  ///
  /// In en, this message translates to:
  /// **'Breast (L)'**
  String get historyTypeBreastLeft;

  /// History tile type label for a right-side breastfeed entry
  ///
  /// In en, this message translates to:
  /// **'Breast (R)'**
  String get historyTypeBreastRight;

  /// History tile type label for a bottle feed entry
  ///
  /// In en, this message translates to:
  /// **'Bottle'**
  String get historyTypeBottle;

  /// History tile type label for a solid food entry
  ///
  /// In en, this message translates to:
  /// **'Solid Food'**
  String get historyTypeSolidFood;

  /// History tile type label for a pump session entry
  ///
  /// In en, this message translates to:
  /// **'Pump'**
  String get historyTypePump;

  /// History tile type label for a diaper change entry
  ///
  /// In en, this message translates to:
  /// **'Diaper'**
  String get historyTypeDiaper;

  /// History tile type label for a sleep entry
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get historyTypeSleep;

  /// History tile type label for a water intake entry
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get historyTypeWater;

  /// History tile type label for a temperature entry
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get historyTypeTemperature;

  /// History tile type label for a growth measurement entry
  ///
  /// In en, this message translates to:
  /// **'Growth'**
  String get historyTypeGrowth;

  /// History tile fallback type label for an unrecognised entry type
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get historyTypeActivity;

  /// History tile summary for a bottle feed entry with a volume, e.g. 120ml bottle
  ///
  /// In en, this message translates to:
  /// **'{ml}ml bottle'**
  String historyMlBottle(String ml);

  /// Fallback summary text for a solid food history entry with no note or food name recorded
  ///
  /// In en, this message translates to:
  /// **'Solid food'**
  String get historyDefaultSolidFood;

  /// History tile summary for a left-side breastfeed entry
  ///
  /// In en, this message translates to:
  /// **'Left side'**
  String get historyLeftSide;

  /// History tile summary for a right-side breastfeed entry
  ///
  /// In en, this message translates to:
  /// **'Right side'**
  String get historyRightSide;

  /// History tile summary for a pump entry with a volume, e.g. 90ml pumped
  ///
  /// In en, this message translates to:
  /// **'{ml}ml pumped'**
  String historyMlPumped(String ml);

  /// History tile summary for a pump entry with no recorded volume
  ///
  /// In en, this message translates to:
  /// **'Pumped'**
  String get historyPumped;

  /// History tile summary for a breastfeed entry, side is L or R
  ///
  /// In en, this message translates to:
  /// **'Side {side}'**
  String historySideLabel(String side);

  /// History tile summary for a sleep entry with no recorded duration
  ///
  /// In en, this message translates to:
  /// **'Sleep session'**
  String get historySleepSession;

  /// History tile summary showing sleep duration in hours and minutes, e.g. 1h 30m
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String historyDurationHoursMinutes(int hours, int minutes);

  /// History tile summary showing sleep duration in minutes only, e.g. 45m
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String historyDurationMinutes(int minutes);

  /// History tile summary for a water intake entry, e.g. 150ml
  ///
  /// In en, this message translates to:
  /// **'{ml}ml'**
  String historyMlAmount(String ml);

  /// History tile summary for a temperature entry, e.g. 36.8 degrees C
  ///
  /// In en, this message translates to:
  /// **'{celsius}°C'**
  String historyTemperatureCelsius(String celsius);

  /// History tile summary for a temperature entry flagged as a fever, e.g. 38.5 degrees C Fever
  ///
  /// In en, this message translates to:
  /// **'{celsius}°C — Fever'**
  String historyTemperatureWithFever(String celsius);

  /// History tile summary for a growth entry with both weight and height recorded
  ///
  /// In en, this message translates to:
  /// **'{weight}kg · {height}cm'**
  String historyWeightAndHeight(String weight, String height);

  /// History tile summary for a growth entry with only weight recorded
  ///
  /// In en, this message translates to:
  /// **'{weight}kg'**
  String historyWeightKg(String weight);

  /// History tile summary for a growth entry with only height recorded
  ///
  /// In en, this message translates to:
  /// **'{height}cm'**
  String historyHeightCm(String height);

  /// App bar title on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Help & Tips'**
  String get helpTipsAppBarTitle;

  /// App bar subtitle on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Gentle guidance for the\nfirst 12 months.'**
  String get helpTipsAppBarSubtitle;

  /// Hint text for the search field on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Search tips...'**
  String get helpTipsSearchHint;

  /// Category filter chip label: All, on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get helpTipsCategoryAll;

  /// Category filter chip label / tip tag: Feeding, on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Feeding'**
  String get helpTipsCategoryFeeding;

  /// Category filter chip label / tip tag: Sleep, on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get helpTipsCategorySleep;

  /// Category filter chip label / tip tag: Crying, on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Crying'**
  String get helpTipsCategoryCrying;

  /// Category filter chip label / tip tag: Growth, on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Growth'**
  String get helpTipsCategoryGrowth;

  /// Category filter chip label / tip tag: Care, on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Care'**
  String get helpTipsCategoryCare;

  /// Section header for the most popular tips on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get helpTipsMostPopularSectionTitle;

  /// Section header for sleep-related tips on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'Sleep Essentials'**
  String get helpTipsSleepEssentialsSectionTitle;

  /// Link label to view all tips in a Help & Tips section
  ///
  /// In en, this message translates to:
  /// **'View All ›'**
  String get helpTipsViewAllLink;

  /// Useful-tips card 13 title
  ///
  /// In en, this message translates to:
  /// **'Safe Sleep & SIDS Prevention'**
  String get helpTipsCard13Title;

  /// Useful-tips card 13 subtitle
  ///
  /// In en, this message translates to:
  /// **'Lower the risk every time your baby sleeps.'**
  String get helpTipsCard13Subtitle;

  /// Useful-tips card 13 bullet
  ///
  /// In en, this message translates to:
  /// **'Always place your baby on their BACK to sleep, for naps and at night.'**
  String get helpTipsCard13Point1;

  /// Useful-tips card 13 bullet
  ///
  /// In en, this message translates to:
  /// **'Use a firm, flat sleep surface — a crib or bassinet with a fitted sheet only.'**
  String get helpTipsCard13Point2;

  /// Useful-tips card 13 bullet
  ///
  /// In en, this message translates to:
  /// **'Keep the crib bare: no pillows, blankets, bumpers or soft toys in the first year.'**
  String get helpTipsCard13Point3;

  /// Useful-tips card 13 bullet
  ///
  /// In en, this message translates to:
  /// **'Room-share (baby in your room, own sleep space) but do not bed-share.'**
  String get helpTipsCard13Point4;

  /// Useful-tips card 13 bullet
  ///
  /// In en, this message translates to:
  /// **'Avoid overheating — dress your baby in one light layer more than you wear.'**
  String get helpTipsCard13Point5;

  /// Useful-tips card 13 bullet
  ///
  /// In en, this message translates to:
  /// **'Offer a pacifier at sleep time once breastfeeding is established, if you choose to.'**
  String get helpTipsCard13Point6;

  /// Useful-tips card 14 title
  ///
  /// In en, this message translates to:
  /// **'Better Naps & Night Sleep'**
  String get helpTipsCard14Title;

  /// Useful-tips card 14 subtitle
  ///
  /// In en, this message translates to:
  /// **'Gentle routines that help everyone rest.'**
  String get helpTipsCard14Subtitle;

  /// Useful-tips card 14 bullet
  ///
  /// In en, this message translates to:
  /// **'Watch for sleepy cues — yawning, rubbing eyes, staring — and start winding down early.'**
  String get helpTipsCard14Point1;

  /// Useful-tips card 14 bullet
  ///
  /// In en, this message translates to:
  /// **'Keep a short, consistent bedtime routine: bath or wipe, feed, dim lights, cuddle.'**
  String get helpTipsCard14Point2;

  /// Useful-tips card 14 bullet
  ///
  /// In en, this message translates to:
  /// **'Put your baby down drowsy but awake so they learn to settle themselves.'**
  String get helpTipsCard14Point3;

  /// Useful-tips card 14 bullet
  ///
  /// In en, this message translates to:
  /// **'Keep night feeds calm and quiet — low light, little talking, straight back to sleep.'**
  String get helpTipsCard14Point4;

  /// Useful-tips card 14 bullet
  ///
  /// In en, this message translates to:
  /// **'Expect wake-ups; night sleep gradually lengthens over the first year.'**
  String get helpTipsCard14Point5;

  /// Useful-tips card 14 bullet
  ///
  /// In en, this message translates to:
  /// **'A dark, quiet room and steady white noise can help lengthen naps.'**
  String get helpTipsCard14Point6;

  /// Useful-tips card 15 title
  ///
  /// In en, this message translates to:
  /// **'Soothing a Crying Baby'**
  String get helpTipsCard15Title;

  /// Useful-tips card 15 subtitle
  ///
  /// In en, this message translates to:
  /// **'Work through the calm-down checklist.'**
  String get helpTipsCard15Subtitle;

  /// Useful-tips card 15 bullet
  ///
  /// In en, this message translates to:
  /// **'Run the basics first: hungry, wet or dirty diaper, too hot or cold, tired.'**
  String get helpTipsCard15Point1;

  /// Useful-tips card 15 bullet
  ///
  /// In en, this message translates to:
  /// **'Hold skin-to-skin or swaddle a young baby snugly to help them feel secure.'**
  String get helpTipsCard15Point2;

  /// Useful-tips card 15 bullet
  ///
  /// In en, this message translates to:
  /// **'Try gentle motion — rocking, a walk, or a stroller ride — with soft shushing.'**
  String get helpTipsCard15Point3;

  /// Useful-tips card 15 bullet
  ///
  /// In en, this message translates to:
  /// **'Offer a feed or a pacifier; sucking is calming even when not hungry.'**
  String get helpTipsCard15Point4;

  /// Useful-tips card 15 bullet
  ///
  /// In en, this message translates to:
  /// **'Reduce stimulation: dim the lights, lower noise, move to a quiet room.'**
  String get helpTipsCard15Point5;

  /// Useful-tips card 15 bullet
  ///
  /// In en, this message translates to:
  /// **'If you feel overwhelmed, it is okay to place baby safely down and take a short break.'**
  String get helpTipsCard15Point6;

  /// Useful-tips card 16 title
  ///
  /// In en, this message translates to:
  /// **'Fever & When to Call the Doctor'**
  String get helpTipsCard16Title;

  /// Useful-tips card 16 subtitle
  ///
  /// In en, this message translates to:
  /// **'Know the signs that need medical help.'**
  String get helpTipsCard16Subtitle;

  /// Useful-tips card 16 bullet
  ///
  /// In en, this message translates to:
  /// **'Any fever in a baby under 3 months (100.4°F / 38°C or higher) — call the doctor right away.'**
  String get helpTipsCard16Point1;

  /// Useful-tips card 16 bullet
  ///
  /// In en, this message translates to:
  /// **'Trouble breathing, fast breathing, or blue lips or skin — seek help immediately.'**
  String get helpTipsCard16Point2;

  /// Useful-tips card 16 bullet
  ///
  /// In en, this message translates to:
  /// **'Refusing feeds, far fewer wet diapers, or no tears when crying (dehydration).'**
  String get helpTipsCard16Point3;

  /// Useful-tips card 16 bullet
  ///
  /// In en, this message translates to:
  /// **'Unusually drowsy, floppy, or very hard to wake, or a high-pitched persistent cry.'**
  String get helpTipsCard16Point4;

  /// Useful-tips card 16 bullet
  ///
  /// In en, this message translates to:
  /// **'A rash that does not fade when pressed, a stiff neck, or a bulging soft spot.'**
  String get helpTipsCard16Point5;

  /// Useful-tips card 16 bullet
  ///
  /// In en, this message translates to:
  /// **'Trust your instincts — if something feels seriously wrong, get medical advice.'**
  String get helpTipsCard16Point6;

  /// Useful-tips card 17 title
  ///
  /// In en, this message translates to:
  /// **'Baby-Proofing Your Home'**
  String get helpTipsCard17Title;

  /// Useful-tips card 17 subtitle
  ///
  /// In en, this message translates to:
  /// **'Make each room safe as your baby moves.'**
  String get helpTipsCard17Subtitle;

  /// Useful-tips card 17 bullet
  ///
  /// In en, this message translates to:
  /// **'Secure heavy furniture and TVs to the wall so they cannot tip over.'**
  String get helpTipsCard17Point1;

  /// Useful-tips card 17 bullet
  ///
  /// In en, this message translates to:
  /// **'Cover electrical outlets and keep cords and blind pulls out of reach.'**
  String get helpTipsCard17Point2;

  /// Useful-tips card 17 bullet
  ///
  /// In en, this message translates to:
  /// **'Use safety gates at the top and bottom of stairs once baby is mobile.'**
  String get helpTipsCard17Point3;

  /// Useful-tips card 17 bullet
  ///
  /// In en, this message translates to:
  /// **'Keep small objects, coins, button batteries and magnets well out of reach.'**
  String get helpTipsCard17Point4;

  /// Useful-tips card 17 bullet
  ///
  /// In en, this message translates to:
  /// **'Store medicines, cleaners and sharp items in locked or high cabinets.'**
  String get helpTipsCard17Point5;

  /// Useful-tips card 17 bullet
  ///
  /// In en, this message translates to:
  /// **'Set your water heater to 120°F (49°C) to prevent bath scalds.'**
  String get helpTipsCard17Point6;

  /// Useful-tips card 18 title
  ///
  /// In en, this message translates to:
  /// **'Vaccination Basics'**
  String get helpTipsCard18Title;

  /// Useful-tips card 18 subtitle
  ///
  /// In en, this message translates to:
  /// **'Keep your baby protected on schedule.'**
  String get helpTipsCard18Subtitle;

  /// Useful-tips card 18 bullet
  ///
  /// In en, this message translates to:
  /// **'Vaccines protect your baby from serious, preventable illnesses — keep to the schedule.'**
  String get helpTipsCard18Point1;

  /// Useful-tips card 18 bullet
  ///
  /// In en, this message translates to:
  /// **'Follow your country\'s immunization schedule; your pediatrician will guide the timing.'**
  String get helpTipsCard18Point2;

  /// Useful-tips card 18 bullet
  ///
  /// In en, this message translates to:
  /// **'Mild fever or fussiness for a day after a shot is common and usually harmless.'**
  String get helpTipsCard18Point3;

  /// Useful-tips card 18 bullet
  ///
  /// In en, this message translates to:
  /// **'A cold or minor illness is usually not a reason to delay a vaccine — ask your doctor.'**
  String get helpTipsCard18Point4;

  /// Useful-tips card 18 bullet
  ///
  /// In en, this message translates to:
  /// **'Keep a record of every vaccine and bring it to each visit.'**
  String get helpTipsCard18Point5;

  /// Useful-tips card 18 bullet
  ///
  /// In en, this message translates to:
  /// **'Ask your doctor about any missed doses — catch-up schedules are available.'**
  String get helpTipsCard18Point6;

  /// Disclaimer shown at the bottom of a tip detail sheet on the Help & Tips screen
  ///
  /// In en, this message translates to:
  /// **'General guidance only — always follow your pediatrician\'s advice.'**
  String get helpTipsGeneralGuidanceDisclaimer;

  /// Tip card title: feeding schedule overview
  ///
  /// In en, this message translates to:
  /// **'Feeding Time & What to Feed'**
  String get helpTipsCard1Title;

  /// Tip card subtitle: feeding schedule overview
  ///
  /// In en, this message translates to:
  /// **'Milestone-based feeding from 0 to 12 months.'**
  String get helpTipsCard1Subtitle;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'0–6 months: breast milk or formula only — no water, juice or solids needed.'**
  String get helpTipsCard1Point1;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'Newborns feed 8–12 times a day; feed on demand, not by the clock.'**
  String get helpTipsCard1Point2;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'Around 6 months: start solids when baby sits with support and shows interest in food.'**
  String get helpTipsCard1Point3;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'First foods: iron-rich purees like fortified cereal, lentils, mashed vegetables.'**
  String get helpTipsCard1Point4;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'6–9 months: 2–3 small solid meals a day alongside milk feeds.'**
  String get helpTipsCard1Point5;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'9–12 months: soft finger foods; let baby self-feed to build skills.'**
  String get helpTipsCard1Point6;

  /// Tip bullet point in the feeding schedule tip card
  ///
  /// In en, this message translates to:
  /// **'Avoid honey before age 1 and added salt or sugar in baby food.'**
  String get helpTipsCard1Point7;

  /// Tip card title: food allergy introduction
  ///
  /// In en, this message translates to:
  /// **'Allergies & Allergenic Foods'**
  String get helpTipsCard2Title;

  /// Tip card subtitle: food allergy introduction
  ///
  /// In en, this message translates to:
  /// **'Introducing peanut, egg, dairy safely.'**
  String get helpTipsCard2Subtitle;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Introduce allergens (peanut, egg, dairy, wheat, fish) one at a time from ~6 months.'**
  String get helpTipsCard2Point1;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Early introduction is protective — delaying does NOT prevent allergy.'**
  String get helpTipsCard2Point2;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Offer a small amount in the morning so you can watch for reactions during the day.'**
  String get helpTipsCard2Point3;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Wait 2–3 days before adding another new allergen.'**
  String get helpTipsCard2Point4;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Mild reaction signs: rash around mouth, hives, vomiting — call your doctor.'**
  String get helpTipsCard2Point5;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Trouble breathing, face/tongue swelling or floppiness = emergency, seek help immediately.'**
  String get helpTipsCard2Point6;

  /// Tip bullet point in the food allergy tip card
  ///
  /// In en, this message translates to:
  /// **'Keep offering tolerated allergens regularly to maintain tolerance.'**
  String get helpTipsCard2Point7;

  /// Tip card title: breastfeeding help
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding Help'**
  String get helpTipsCard3Title;

  /// Tip card subtitle: breastfeeding help
  ///
  /// In en, this message translates to:
  /// **'Latch, supply, pumping, weaning.'**
  String get helpTipsCard3Subtitle;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'A good latch: baby\'s mouth wide open, chin touching breast, more areola visible above the top lip.'**
  String get helpTipsCard3Point1;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'Feeding should not be painful — persistent pain usually means a shallow latch.'**
  String get helpTipsCard3Point2;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'Supply works on demand: the more baby feeds (or you pump), the more milk you make.'**
  String get helpTipsCard3Point3;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'Expect cluster feeding in the evenings and during growth spurts — it\'s normal, not low supply.'**
  String get helpTipsCard3Point4;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'Enough wet diapers (6+ a day after day 5) is the best sign baby is getting enough.'**
  String get helpTipsCard3Point5;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'Store pumped milk: ~4 hours room temp, 4 days fridge, 6 months freezer.'**
  String get helpTipsCard3Point6;

  /// Tip bullet point in the breastfeeding help tip card
  ///
  /// In en, this message translates to:
  /// **'Wean gradually — drop one feed every few days to avoid engorgement.'**
  String get helpTipsCard3Point7;

  /// Tip card title: formula feeding
  ///
  /// In en, this message translates to:
  /// **'Formula Feeding'**
  String get helpTipsCard4Title;

  /// Tip card subtitle: formula feeding
  ///
  /// In en, this message translates to:
  /// **'Choosing, mixing, storing, paced bottle.'**
  String get helpTipsCard4Subtitle;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Any iron-fortified infant formula that suits your baby is fine — expensive ≠ better.'**
  String get helpTipsCard4Point1;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Always follow the tin\'s exact water-to-powder ratio; never dilute or concentrate.'**
  String get helpTipsCard4Point2;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Use safe water; for young infants boil and cool water where recommended.'**
  String get helpTipsCard4Point3;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Discard formula left at room temperature for more than 1 hour after a feed starts.'**
  String get helpTipsCard4Point4;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Prepared bottles keep up to 24 hours in the fridge — never reheat twice.'**
  String get helpTipsCard4Point5;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Try paced bottle feeding: hold baby upright, bottle horizontal, let baby pause.'**
  String get helpTipsCard4Point6;

  /// Tip bullet point in the formula feeding tip card
  ///
  /// In en, this message translates to:
  /// **'Switching brands rarely fixes fussiness — talk to your doctor before changing.'**
  String get helpTipsCard4Point7;

  /// Tip card title: sleep schedules and safe sleep
  ///
  /// In en, this message translates to:
  /// **'Sleep – Schedules & Safe Sleep'**
  String get helpTipsCard5Title;

  /// Tip card subtitle: sleep schedules and safe sleep
  ///
  /// In en, this message translates to:
  /// **'Hours by age, naps, night waking, safe sleep ABCs.'**
  String get helpTipsCard5Subtitle;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'Safe sleep ABC: Alone, on the Back, in a Crib — every sleep, every time.'**
  String get helpTipsCard5Point1;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'Keep the cot bare: no pillows, blankets, bumpers or soft toys in the first year.'**
  String get helpTipsCard5Point2;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'Newborns sleep 14–17h in short stretches; by 6 months many do longer nights.'**
  String get helpTipsCard5Point3;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'Watch wake windows, not the clock — an overtired baby fights sleep harder.'**
  String get helpTipsCard5Point4;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'A short, consistent bedtime routine (bath, feed, song) signals sleep is coming.'**
  String get helpTipsCard5Point5;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'Night wakings are normal well into the first year — they reduce gradually.'**
  String get helpTipsCard5Point6;

  /// Tip bullet point in the safe sleep tip card
  ///
  /// In en, this message translates to:
  /// **'Room-share (not bed-share) for at least the first 6 months.'**
  String get helpTipsCard5Point7;

  /// Tip card title: understanding cries
  ///
  /// In en, this message translates to:
  /// **'Understanding Cries'**
  String get helpTipsCard6Title;

  /// Tip card subtitle: understanding cries
  ///
  /// In en, this message translates to:
  /// **'Types of cries and how to soothe.'**
  String get helpTipsCard6Subtitle;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'Hunger cries are rhythmic and build up; pain cries are sudden and high-pitched.'**
  String get helpTipsCard6Point1;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'Run the checklist: hungry → diaper → tired → too hot/cold → needs comfort.'**
  String get helpTipsCard6Point2;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'The 5 S\'s soothe most babies: swaddle, side-hold, shush, swing, suck.'**
  String get helpTipsCard6Point3;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'Evening \"witching hour\" crying peaks around 6 weeks and eases by 3–4 months.'**
  String get helpTipsCard6Point4;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'Colic = 3+ hours crying, 3+ days a week in a healthy baby — it passes, it\'s not your fault.'**
  String get helpTipsCard6Point5;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'It\'s okay to put baby down safely and take a 5-minute breather.'**
  String get helpTipsCard6Point6;

  /// Tip bullet point in the understanding cries tip card
  ///
  /// In en, this message translates to:
  /// **'Cry sounds unusual, weak, or with fever? Contact your pediatrician.'**
  String get helpTipsCard6Point7;

  /// Tip card title: growth milestones
  ///
  /// In en, this message translates to:
  /// **'Growth Milestones'**
  String get helpTipsCard7Title;

  /// Tip card subtitle: growth milestones
  ///
  /// In en, this message translates to:
  /// **'Weight, height, head circumference targets.'**
  String get helpTipsCard7Subtitle;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Most babies regain their birth weight by 2 weeks and double it by ~5 months.'**
  String get helpTipsCard7Point1;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Following their OWN growth curve matters more than any single number.'**
  String get helpTipsCard7Point2;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Track weight, length and head circumference at every checkup.'**
  String get helpTipsCard7Point3;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Big jumps happen around growth spurts: ~3 weeks, 6 weeks, 3 months, 6 months.'**
  String get helpTipsCard7Point4;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Milestone ranges are wide — crawling anywhere 6–11 months is normal.'**
  String get helpTipsCard7Point5;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Log measurements in the Tracker to see the curve over time.'**
  String get helpTipsCard7Point6;

  /// Tip bullet point in the growth milestones tip card
  ///
  /// In en, this message translates to:
  /// **'Crossing two percentile lines up or down? Worth discussing with your doctor.'**
  String get helpTipsCard7Point7;

  /// Tip card title: teething
  ///
  /// In en, this message translates to:
  /// **'Teething'**
  String get helpTipsCard8Title;

  /// Tip card subtitle: teething
  ///
  /// In en, this message translates to:
  /// **'Signs, soothing, and what\'s NOT teething.'**
  String get helpTipsCard8Subtitle;

  /// Tip bullet point in the teething tip card
  ///
  /// In en, this message translates to:
  /// **'First tooth usually appears between 4–10 months (huge normal range).'**
  String get helpTipsCard8Point1;

  /// Tip bullet point in the teething tip card
  ///
  /// In en, this message translates to:
  /// **'Real signs: drooling, chewing everything, swollen gums, mild fussiness.'**
  String get helpTipsCard8Point2;

  /// Tip bullet point in the teething tip card
  ///
  /// In en, this message translates to:
  /// **'NOT teething: high fever, diarrhea, rash — see a doctor for those.'**
  String get helpTipsCard8Point3;

  /// Tip bullet point in the teething tip card
  ///
  /// In en, this message translates to:
  /// **'Soothe with a chilled (not frozen) teether or a clean cold washcloth to chew.'**
  String get helpTipsCard8Point4;

  /// Tip bullet point in the teething tip card
  ///
  /// In en, this message translates to:
  /// **'Avoid teething gels/necklaces — they carry real risks and little benefit.'**
  String get helpTipsCard8Point5;

  /// Tip bullet point in the teething tip card
  ///
  /// In en, this message translates to:
  /// **'Start brushing from the very first tooth with a rice-grain smear of fluoride toothpaste.'**
  String get helpTipsCard8Point6;

  /// Tip card title: bathing and skin care
  ///
  /// In en, this message translates to:
  /// **'Bathing & Skin Care'**
  String get helpTipsCard9Title;

  /// Tip card subtitle: bathing and skin care
  ///
  /// In en, this message translates to:
  /// **'Bath frequency, cord care, dry skin.'**
  String get helpTipsCard9Subtitle;

  /// Tip bullet point in the bathing and skin care tip card
  ///
  /// In en, this message translates to:
  /// **'2–3 baths a week is plenty for young babies — daily baths dry the skin.'**
  String get helpTipsCard9Point1;

  /// Tip bullet point in the bathing and skin care tip card
  ///
  /// In en, this message translates to:
  /// **'Sponge-bathe until the cord stump falls off (1–3 weeks); keep the stump dry.'**
  String get helpTipsCard9Point2;

  /// Tip bullet point in the bathing and skin care tip card
  ///
  /// In en, this message translates to:
  /// **'Water temperature ~37–38°C — always test with your wrist or elbow first.'**
  String get helpTipsCard9Point3;

  /// Tip bullet point in the bathing and skin care tip card
  ///
  /// In en, this message translates to:
  /// **'Never leave baby unattended in water, even for a moment.'**
  String get helpTipsCard9Point4;

  /// Tip bullet point in the bathing and skin care tip card
  ///
  /// In en, this message translates to:
  /// **'Fragrance-free moisturizer after baths helps dry or flaky skin.'**
  String get helpTipsCard9Point5;

  /// Tip bullet point in the bathing and skin care tip card
  ///
  /// In en, this message translates to:
  /// **'Baby acne and mild cradle cap are normal and clear on their own.'**
  String get helpTipsCard9Point6;

  /// Tip card title: diapering basics
  ///
  /// In en, this message translates to:
  /// **'Diapering Basics'**
  String get helpTipsCard10Title;

  /// Tip card subtitle: diapering basics
  ///
  /// In en, this message translates to:
  /// **'Change frequency, rash prevention and care.'**
  String get helpTipsCard10Subtitle;

  /// Tip bullet point in the diapering basics tip card
  ///
  /// In en, this message translates to:
  /// **'Expect 6–10 diaper changes a day in the newborn weeks.'**
  String get helpTipsCard10Point1;

  /// Tip bullet point in the diapering basics tip card
  ///
  /// In en, this message translates to:
  /// **'Change soon after every poo; overnight, a feed-time change is enough unless soiled.'**
  String get helpTipsCard10Point2;

  /// Tip bullet point in the diapering basics tip card
  ///
  /// In en, this message translates to:
  /// **'Prevent rash: change promptly, pat dry, and give some daily diaper-free time.'**
  String get helpTipsCard10Point3;

  /// Tip bullet point in the diapering basics tip card
  ///
  /// In en, this message translates to:
  /// **'A thick zinc-oxide barrier cream at the first sign of redness works best.'**
  String get helpTipsCard10Point4;

  /// Tip bullet point in the diapering basics tip card
  ///
  /// In en, this message translates to:
  /// **'Rash that\'s bright red, blistered, or lasts 3+ days needs a doctor\'s look.'**
  String get helpTipsCard10Point5;

  /// Tip bullet point in the diapering basics tip card
  ///
  /// In en, this message translates to:
  /// **'Wipe front-to-back, especially for girls.'**
  String get helpTipsCard10Point6;

  /// Tip card title: tummy time and play
  ///
  /// In en, this message translates to:
  /// **'Tummy Time & Play'**
  String get helpTipsCard11Title;

  /// Tip card subtitle: tummy time and play
  ///
  /// In en, this message translates to:
  /// **'Building strong necks and happy brains.'**
  String get helpTipsCard11Subtitle;

  /// Tip bullet point in the tummy time and play tip card
  ///
  /// In en, this message translates to:
  /// **'Start tummy time from day one: 2–3 minutes, a few times a day, always awake and watched.'**
  String get helpTipsCard11Point1;

  /// Tip bullet point in the tummy time and play tip card
  ///
  /// In en, this message translates to:
  /// **'Build up to 15–30 total minutes a day by 2–3 months.'**
  String get helpTipsCard11Point2;

  /// Tip bullet point in the tummy time and play tip card
  ///
  /// In en, this message translates to:
  /// **'Baby hates it? Try chest-to-chest tummy time or a rolled towel under the arms.'**
  String get helpTipsCard11Point3;

  /// Tip bullet point in the tummy time and play tip card
  ///
  /// In en, this message translates to:
  /// **'Talking, singing and reading to your baby is the best brain-building \"toy\".'**
  String get helpTipsCard11Point4;

  /// Tip bullet point in the tummy time and play tip card
  ///
  /// In en, this message translates to:
  /// **'High-contrast patterns fascinate newborns; simple household objects beat fancy toys.'**
  String get helpTipsCard11Point5;

  /// Tip bullet point in the tummy time and play tip card
  ///
  /// In en, this message translates to:
  /// **'No screen time before 18 months (video calls with family are fine).'**
  String get helpTipsCard11Point6;

  /// Tip card title: when to call the doctor
  ///
  /// In en, this message translates to:
  /// **'When to Call the Doctor'**
  String get helpTipsCard12Title;

  /// Tip card subtitle: when to call the doctor
  ///
  /// In en, this message translates to:
  /// **'Red flags every parent should know.'**
  String get helpTipsCard12Subtitle;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'Under 3 months with fever ≥ 38°C (100.4°F): call immediately — day or night.'**
  String get helpTipsCard12Point1;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'Trouble breathing, blue lips, or grunting with every breath = emergency.'**
  String get helpTipsCard12Point2;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'Signs of dehydration: fewer wet diapers, no tears, sunken soft spot.'**
  String get helpTipsCard12Point3;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'Won\'t feed for several feeds in a row, or vomits everything (especially green vomit).'**
  String get helpTipsCard12Point4;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'Unusually floppy, hard to wake, or an inconsolable high-pitched cry.'**
  String get helpTipsCard12Point5;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'A rash that doesn\'t fade when pressed with a glass.'**
  String get helpTipsCard12Point6;

  /// Tip bullet point in the when to call the doctor tip card
  ///
  /// In en, this message translates to:
  /// **'Trust your instinct — you know your baby best; it\'s never \"bothering\" the doctor.'**
  String get helpTipsCard12Point7;

  /// App bar title of the Helpful Videos screen
  ///
  /// In en, this message translates to:
  /// **'Helpful Videos'**
  String get helpfulVideosScreenTitle;

  /// Subtitle shown under the app bar on the Helpful Videos screen
  ///
  /// In en, this message translates to:
  /// **'Curated YouTube topics for new parents'**
  String get helpfulVideosSubtitle;

  /// Button label on a video card to open the video on YouTube
  ///
  /// In en, this message translates to:
  /// **'Watch on YouTube'**
  String get helpfulVideosWatchOnYoutube;

  /// Snackbar shown when the YouTube link cannot be launched
  ///
  /// In en, this message translates to:
  /// **'Could not open YouTube. Is it installed?'**
  String get helpfulVideosYoutubeNotInstalled;

  /// Snackbar shown when opening the YouTube link throws an unexpected error
  ///
  /// In en, this message translates to:
  /// **'Unable to connect to link platform routers.'**
  String get helpfulVideosUnableToConnect;

  /// Video category heading: Breastfeeding
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding'**
  String get helpfulVideosCategoryBreastfeeding;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'How to Get a Good Latch'**
  String get helpfulVideosGoodLatchTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Step-by-step guide to achieving a deep latch that prevents nipple pain and ensures efficient milk transfer.'**
  String get helpfulVideosGoodLatchDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Increasing Breast Milk Supply'**
  String get helpfulVideosIncreaseSupplyTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Evidence-based tips for boosting milk production including nursing frequency and positioning.'**
  String get helpfulVideosIncreaseSupplyDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Breastfeeding Positions'**
  String get helpfulVideosPositionsTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Cradle hold, cross-cradle, football hold and side-lying — find the most comfortable position for you.'**
  String get helpfulVideosPositionsDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Pumping and Storing Breast Milk'**
  String get helpfulVideosPumpingStoringTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'How to use a breast pump effectively and safe storage guidelines for expressed milk.'**
  String get helpfulVideosPumpingStoringDescription;

  /// Video category heading: Baby Massage
  ///
  /// In en, this message translates to:
  /// **'Baby Massage'**
  String get helpfulVideosCategoryBabyMassage;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Indian Baby Massage with Oil'**
  String get helpfulVideosIndianMassageTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Traditional maalish technique using coconut or sesame oil — promotes bonding, growth and sleep.'**
  String get helpfulVideosIndianMassageDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Baby Massage for Colic Relief'**
  String get helpfulVideosColicMassageTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Gentle tummy massage strokes that help relieve trapped gas and colic pain in infants.'**
  String get helpfulVideosColicMassageDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Full Body Baby Massage Routine'**
  String get helpfulVideosFullBodyMassageTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'A complete head-to-toe massage routine for newborns and young babies — safe and soothing.'**
  String get helpfulVideosFullBodyMassageDescription;

  /// Video category heading: Sleep Training
  ///
  /// In en, this message translates to:
  /// **'Sleep Training'**
  String get helpfulVideosCategorySleepTraining;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Setting Up a Bedtime Routine'**
  String get helpfulVideosBedtimeRoutineTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'How to create a consistent, calming bedtime routine that signals sleep time to your baby\'s brain.'**
  String get helpfulVideosBedtimeRoutineDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Safe Sleep Guidelines (SIDS Prevention)'**
  String get helpfulVideosSafeSleepTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'AAP safe sleep recommendations — back to sleep, firm surface, room-sharing and more.'**
  String get helpfulVideosSafeSleepDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Understanding Wake Windows'**
  String get helpfulVideosWakeWindowsTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'How to time naps by age-appropriate wake windows to prevent overtiredness and night-waking.'**
  String get helpfulVideosWakeWindowsDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Gentle Sleep Training Methods'**
  String get helpfulVideosSleepTrainingMethodsTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Overview of the Ferber method, fading method, and no-cry approaches — pros, cons and how to choose.'**
  String get helpfulVideosSleepTrainingMethodsDescription;

  /// Video category heading: Soothing Crying
  ///
  /// In en, this message translates to:
  /// **'Soothing Crying'**
  String get helpfulVideosCategorySoothingCrying;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Harvey Karp\'s 5 S\'s for Soothing'**
  String get helpfulVideosFiveSTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Swaddle, Side/Stomach, Shush, Swing, Suck — the proven method for calming a fussy newborn quickly.'**
  String get helpfulVideosFiveSDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'How to Swaddle a Newborn'**
  String get helpfulVideosSwaddleTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Correct swaddling technique that keeps baby snug, safe and sleeping longer without loosening.'**
  String get helpfulVideosSwaddleDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Understanding Colic'**
  String get helpfulVideosColicTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'What colic is, what causes it, and evidence-based strategies that can help reduce intense crying.'**
  String get helpfulVideosColicDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Babywearing to Soothe Crying'**
  String get helpfulVideosBabywearingTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'How babywearing reduces crying, supports development, and lets you stay hands-free.'**
  String get helpfulVideosBabywearingDescription;

  /// Video category heading: First Foods
  ///
  /// In en, this message translates to:
  /// **'First Foods'**
  String get helpfulVideosCategoryFirstFoods;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Starting Solids at 6 Months'**
  String get helpfulVideosStartingSolidsTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Signs of readiness for solid foods, what to offer first, and how to introduce new flavours safely.'**
  String get helpfulVideosStartingSolidsDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Baby-Led Weaning Guide'**
  String get helpfulVideosBlwTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Introduction to BLW — offering soft finger foods from the start instead of purees, and how to do it safely.'**
  String get helpfulVideosBlwDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Indian First Foods for Baby'**
  String get helpfulVideosIndianFirstFoodsTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'Khichdi, dal water, ragi porridge, and other traditional Indian foods perfect for first-time eaters.'**
  String get helpfulVideosIndianFirstFoodsDescription;

  /// Helpful video title
  ///
  /// In en, this message translates to:
  /// **'Introducing Allergens Safely'**
  String get helpfulVideosAllergensTitle;

  /// Helpful video description
  ///
  /// In en, this message translates to:
  /// **'How and when to introduce the top allergens (peanuts, eggs, dairy, fish) to reduce allergy risk.'**
  String get helpfulVideosAllergensDescription;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Every parent feels overwhelmed sometimes.'**
  String get reassuranceMsgOverwhelmed;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'You don\'t have to be perfect — just present.'**
  String get reassuranceMsgNotPerfect;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Asking for help is a sign of strength.'**
  String get reassuranceMsgAskForHelp;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Your baby knows you love them.'**
  String get reassuranceMsgBabyKnowsLove;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'This phase will pass.'**
  String get reassuranceMsgPhaseWillPass;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Rest when you can.'**
  String get reassuranceMsgRestWhenYouCan;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'You are enough.'**
  String get reassuranceMsgYouAreEnough;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Trust your instincts.'**
  String get reassuranceMsgTrustInstincts;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'It\'s okay to cry too.'**
  String get reassuranceMsgOkayToCry;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'You are not alone.'**
  String get reassuranceMsgNotAlone;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'The fact that you\'re worried means you\'re a good parent.'**
  String get reassuranceMsgWorriedMeansGoodParent;

  /// Reassurance affirmation message shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Progress over perfection — every day.'**
  String get reassuranceMsgProgressOverPerfection;

  /// Helpline name shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Vandrevala Foundation'**
  String get reassuranceHelplineVandrevalaName;

  /// Helpline description shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'24/7 free mental health helpline — call anytime, day or night.'**
  String get reassuranceHelplineVandrevalaDescription;

  /// Helpline name shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'iCall (TISS)'**
  String get reassuranceHelplineICallName;

  /// Helpline description shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Free psychological counselling — Mon–Sat, 8 AM to 10 PM.'**
  String get reassuranceHelplineICallDescription;

  /// Helpline name shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Snehi Helpline'**
  String get reassuranceHelplineSnehiName;

  /// Helpline description shown on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Emotional support and suicide prevention — Mon–Fri, 8 AM to 10 PM.'**
  String get reassuranceHelplineSnehiDescription;

  /// App bar title on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'You\'re Doing Great'**
  String get reassuranceAppBarTitle;

  /// Section title above the helpline cards on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Support Helplines'**
  String get reassuranceSupportHelplinesTitle;

  /// Section title above the affirmations list on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'More Reminders'**
  String get reassuranceMoreRemindersTitle;

  /// Small eyebrow label above the rotating affirmation message on the hero card
  ///
  /// In en, this message translates to:
  /// **'A REMINDER FOR YOU'**
  String get reassuranceReminderForYouLabel;

  /// Hint label under the hero affirmation message prompting the user to tap for the next message
  ///
  /// In en, this message translates to:
  /// **'Tap for next template context'**
  String get reassuranceTapForNextLabel;

  /// Title of the breathing exercise card on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'Breathing Exercise'**
  String get reassuranceBreathingExerciseTitle;

  /// Subtitle of the breathing exercise card on the Reassurance screen
  ///
  /// In en, this message translates to:
  /// **'4-4-4 box breathing to calm your nervous system'**
  String get reassuranceBoxBreathingSubtitle;

  /// Label shown in the center of the breathing circle before the exercise is started
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get reassuranceReadyLabel;

  /// Label shown in the breathing circle during the inhale phase
  ///
  /// In en, this message translates to:
  /// **'Breathe In'**
  String get reassuranceBreathPhaseBreatheIn;

  /// Label shown in the breathing circle during the hold phase
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get reassuranceBreathPhaseHold;

  /// Label shown in the breathing circle during the exhale phase
  ///
  /// In en, this message translates to:
  /// **'Breathe Out'**
  String get reassuranceBreathPhaseBreatheOut;

  /// Label shown in the breathing circle during the rest phase
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get reassuranceBreathPhaseRest;

  /// Short chip label for the inhale phase in the breathing phase guide row
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get reassuranceBreathChipIn;

  /// Short chip label for the hold phase in the breathing phase guide row
  ///
  /// In en, this message translates to:
  /// **'Hold'**
  String get reassuranceBreathChipHold;

  /// Short chip label for the exhale phase in the breathing phase guide row
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get reassuranceBreathChipOut;

  /// Button label to stop the active breathing exercise
  ///
  /// In en, this message translates to:
  /// **'Stop Exercise'**
  String get reassuranceStopExerciseButton;

  /// Button label to start the breathing exercise
  ///
  /// In en, this message translates to:
  /// **'Start Breathing'**
  String get reassuranceStartBreathingButton;

  /// Button label on a helpline card to call the helpline number
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get reassuranceCallButton;

  /// Count of completed breathing cycles shown on the breathing exercise card
  ///
  /// In en, this message translates to:
  /// **'Cycles completed: {cycles}'**
  String reassuranceCyclesCompleted(int cycles);

  /// Snackbar message shown when tapping Call on a helpline fails to launch the phone dialer
  ///
  /// In en, this message translates to:
  /// **'Could not open dialer for {number}'**
  String reassuranceCouldNotOpenDialer(String number);

  /// Water Tracker screen app bar title
  ///
  /// In en, this message translates to:
  /// **'Water Tracker'**
  String get waterTrackerAppBarTitle;

  /// Water Tracker screen app bar subtitle
  ///
  /// In en, this message translates to:
  /// **'Keep yourself hydrated.'**
  String get waterTrackerAppBarSubtitle;

  /// Section heading above the list of today's logged water entries
  ///
  /// In en, this message translates to:
  /// **'Today\'s Log'**
  String get waterTrackerTodaysLogTitle;

  /// Error state message shown when the water log fails to load
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get waterTrackerErrorLoadingData;

  /// Water amount in millilitres, e.g. '250ml'
  ///
  /// In en, this message translates to:
  /// **'{ml}ml'**
  String waterTrackerMlAmount(int ml);

  /// Caption showing the daily water intake goal in ml, e.g. 'of 2000ml goal'
  ///
  /// In en, this message translates to:
  /// **'of {goal}ml goal'**
  String waterTrackerOfMlGoal(int goal);

  /// Heading above the quick-add water amount buttons
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get waterTrackerQuickAddTitle;

  /// Quick-add button label to log a preset amount of water, e.g. '+200ml'
  ///
  /// In en, this message translates to:
  /// **'+{ml}ml'**
  String waterTrackerAddMlButton(int ml);

  /// Snackbar message shown when logging a water entry fails
  ///
  /// In en, this message translates to:
  /// **'Could not save — check your connection and try again.'**
  String get waterTrackerSaveError;

  /// Vaccination schedule age-band label: birth
  ///
  /// In en, this message translates to:
  /// **'Birth'**
  String get vaccinationAgeBirth;

  /// Vaccination schedule age-band label: 6 weeks
  ///
  /// In en, this message translates to:
  /// **'6 Weeks'**
  String get vaccinationAge6Weeks;

  /// Vaccination schedule age-band label: 10 weeks
  ///
  /// In en, this message translates to:
  /// **'10 Weeks'**
  String get vaccinationAge10Weeks;

  /// Vaccination schedule age-band label: 14 weeks
  ///
  /// In en, this message translates to:
  /// **'14 Weeks'**
  String get vaccinationAge14Weeks;

  /// Vaccination schedule age-band label: 6 months
  ///
  /// In en, this message translates to:
  /// **'6 Months'**
  String get vaccinationAge6Months;

  /// Vaccination schedule age-band label: 9 months
  ///
  /// In en, this message translates to:
  /// **'9 Months'**
  String get vaccinationAge9Months;

  /// Vaccination schedule age-band label: 12 months
  ///
  /// In en, this message translates to:
  /// **'12 Months'**
  String get vaccinationAge12Months;

  /// Vaccination schedule age-band label: 15 months
  ///
  /// In en, this message translates to:
  /// **'15 Months'**
  String get vaccinationAge15Months;

  /// Vaccination schedule age-band label: 18 months
  ///
  /// In en, this message translates to:
  /// **'18 Months'**
  String get vaccinationAge18Months;

  /// Vaccination schedule age-band label: 2 years
  ///
  /// In en, this message translates to:
  /// **'2 Years'**
  String get vaccinationAge2Years;

  /// Vaccination schedule age-band label: 4 to 6 years
  ///
  /// In en, this message translates to:
  /// **'4–6 Years'**
  String get vaccinationAge4To6Years;

  /// App bar title on the vaccination screen empty state (no baby set up yet)
  ///
  /// In en, this message translates to:
  /// **'Vaccination Schedule'**
  String get vaccinationScheduleTitle;

  /// App bar subtitle on the vaccination screen empty state (no baby set up yet)
  ///
  /// In en, this message translates to:
  /// **'Track immunization milestones.'**
  String get vaccinationTrackImmunizationSubtitle;

  /// Empty-state title shown on the vaccination screen when no baby details have been entered
  ///
  /// In en, this message translates to:
  /// **'Set up baby details first'**
  String get vaccinationSetupBabyFirstTitle;

  /// Empty-state body shown on the vaccination screen when no baby details have been entered
  ///
  /// In en, this message translates to:
  /// **'Add your baby\'s date of birth so we can build a personalised vaccination schedule.'**
  String get vaccinationSetupBabyFirstBody;

  /// App bar title on the vaccination screen main content
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get vaccinationAppBarTitle;

  /// App bar subtitle on the vaccination screen main content
  ///
  /// In en, this message translates to:
  /// **'Track your child\'s vaccines and stay protected'**
  String get vaccinationAppBarSubtitle;

  /// Alert card headline shown when no vaccines are overdue
  ///
  /// In en, this message translates to:
  /// **'You\'re on track'**
  String get vaccinationOnTrackTitle;

  /// Alert card headline showing the number of overdue vaccines
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 vaccine is overdue} other{{count} vaccines are overdue}}'**
  String vaccinationOverdueCount(int count);

  /// Alert card subtext shown when no vaccines are overdue
  ///
  /// In en, this message translates to:
  /// **'No vaccines overdue right now.'**
  String get vaccinationNoneOverdueBody;

  /// Alert card subtext shown when at least one vaccine is overdue
  ///
  /// In en, this message translates to:
  /// **'Please consult your pediatrician.'**
  String get vaccinationConsultPediatricianBody;

  /// Caption under the given/total vaccine count on the stats card
  ///
  /// In en, this message translates to:
  /// **'vaccines given'**
  String get vaccinationGivenLabel;

  /// Caption under the completion percentage ring on the stats card
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get vaccinationCompletedLabel;

  /// Heading for the age-group chip selector on the vaccination screen
  ///
  /// In en, this message translates to:
  /// **'Age Groups'**
  String get vaccinationAgeGroupsTitle;

  /// Subtitle under the age-group chip selector heading
  ///
  /// In en, this message translates to:
  /// **'Track vaccines by age'**
  String get vaccinationTrackByAgeSubtitle;

  /// Hint text for the vaccine search field on the vaccination screen
  ///
  /// In en, this message translates to:
  /// **'Search vaccines or diseases...'**
  String get vaccinationSearchHint;

  /// Placeholder shown for a vaccine due date when the baby's birth date is missing or unparseable
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get vaccinationDueDateUnknown;

  /// Empty state message when the selected age group has no vaccines to show
  ///
  /// In en, this message translates to:
  /// **'No vaccines in this age group.'**
  String get vaccinationNoVaccinesInGroup;

  /// Empty state message when a vaccine search query matches nothing
  ///
  /// In en, this message translates to:
  /// **'No matches for \"{query}\".'**
  String vaccinationNoMatchesFor(String query);

  /// Column label on a vaccine card showing the due date
  ///
  /// In en, this message translates to:
  /// **'Due on'**
  String get vaccinationDueOnLabel;

  /// Column label on a vaccine card showing the status pill
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get vaccinationStatusLabel;

  /// Status pill text on a vaccine card when the vaccine is marked done
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get vaccinationStatusDone;

  /// Status pill text on a vaccine card when the vaccine is overdue
  ///
  /// In en, this message translates to:
  /// **'OVERDUE'**
  String get vaccinationStatusOverdue;

  /// Status pill/badge text for a vaccine or vaccine group that is upcoming (not yet due)
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get vaccinationStatusUpcoming;

  /// Column label on a vaccine card for the notes section
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get vaccinationNotesLabel;

  /// Label under the note icon on a vaccine card prompting the user to add a note
  ///
  /// In en, this message translates to:
  /// **'Add Note'**
  String get vaccinationAddNoteLabel;

  /// Snackbar message shown after unmarking a vaccine as done
  ///
  /// In en, this message translates to:
  /// **'{title} unmarked'**
  String vaccinationUnmarkedSnackbar(String title);

  /// Snackbar message shown after marking a vaccine as done
  ///
  /// In en, this message translates to:
  /// **'{title} marked done'**
  String vaccinationMarkedDoneSnackbar(String title);

  /// Button label on a vaccine card to undo a done mark
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get vaccinationUndoButton;

  /// Button label on a vaccine card to mark a vaccine as done
  ///
  /// In en, this message translates to:
  /// **'Mark Done'**
  String get vaccinationMarkDoneButton;

  /// Status badge text for a completed vaccine group (used in the unused legacy timeline status badge widget)
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get vaccinationStatusCompleted;

  /// Status badge text for a due-now vaccine group (used in the unused legacy timeline status badge widget)
  ///
  /// In en, this message translates to:
  /// **'Due Now'**
  String get vaccinationStatusDueNow;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'as',
        'bn',
        'brx',
        'de',
        'en',
        'es',
        'fr',
        'gu',
        'hi',
        'id',
        'it',
        'ja',
        'kn',
        'ko',
        'kok',
        'ks',
        'mai',
        'ml',
        'mni',
        'mr',
        'nb',
        'ne',
        'nl',
        'or',
        'pa',
        'pl',
        'pt',
        'ru',
        'sa',
        'sat',
        'sd',
        'sv',
        'ta',
        'te',
        'th',
        'tr',
        'ur',
        'vi',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case 'MX':
            return AppLocalizationsEsMx();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'as':
      return AppLocalizationsAs();
    case 'bn':
      return AppLocalizationsBn();
    case 'brx':
      return AppLocalizationsBrx();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'kok':
      return AppLocalizationsKok();
    case 'ks':
      return AppLocalizationsKs();
    case 'mai':
      return AppLocalizationsMai();
    case 'ml':
      return AppLocalizationsMl();
    case 'mni':
      return AppLocalizationsMni();
    case 'mr':
      return AppLocalizationsMr();
    case 'nb':
      return AppLocalizationsNb();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'sa':
      return AppLocalizationsSa();
    case 'sat':
      return AppLocalizationsSat();
    case 'sd':
      return AppLocalizationsSd();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
