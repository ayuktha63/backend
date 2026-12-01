import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ml.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ar'), Locale('en'), Locale('hi'), Locale('ml')];

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get commonContinue;

  /// No description provided for @commonSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get commonSave;

  /// No description provided for @commonSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get commonSaved;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// No description provided for @commonGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get commonGotIt;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get commonChange;

  /// No description provided for @commonEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get commonEdit;

  /// No description provided for @commonRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove {item}'**
  String commonRemove(String item);

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get commonSearch;

  /// No description provided for @commonFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get commonFilters;

  /// No description provided for @commonClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get commonClearAll;

  /// No description provided for @commonClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get commonClearFilters;

  /// No description provided for @commonShowResults.
  ///
  /// In en, this message translates to:
  /// **'Show {count} results'**
  String commonShowResults(int count);

  /// No description provided for @commonFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get commonFrom;

  /// No description provided for @commonNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get commonNotProvided;

  /// No description provided for @commonDash.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get commonDash;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabBookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get tabBookings;

  /// No description provided for @tabMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get tabMessages;

  /// No description provided for @tabSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get tabSupport;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tabProfile;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @welcomeGuest.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Doctrip'**
  String get welcomeGuest;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @searchPlaceholderHome.
  ///
  /// In en, this message translates to:
  /// **'Treatment, hospital or doctor'**
  String get searchPlaceholderHome;

  /// No description provided for @searchBadge.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchBadge;

  /// No description provided for @guestBannerText.
  ///
  /// In en, this message translates to:
  /// **'You’re browsing as a guest. Log in to book and pay.'**
  String get guestBannerText;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @heroOverline.
  ///
  /// In en, this message translates to:
  /// **'Accredited hospitals in Kerala'**
  String get heroOverline;

  /// No description provided for @heroTitle.
  ///
  /// In en, this message translates to:
  /// **'Specialist care, planned around you'**
  String get heroTitle;

  /// No description provided for @heroBody.
  ///
  /// In en, this message translates to:
  /// **'Hold a slot with a named consultant. Pay only once they confirm.'**
  String get heroBody;

  /// No description provided for @findTreatment.
  ///
  /// In en, this message translates to:
  /// **'Find treatment'**
  String get findTreatment;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @recoverInKerala.
  ///
  /// In en, this message translates to:
  /// **'Recover in Kerala'**
  String get recoverInKerala;

  /// No description provided for @wellnessTourism.
  ///
  /// In en, this message translates to:
  /// **'Wellness & tourism'**
  String get wellnessTourism;

  /// No description provided for @keralaCaptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Heal where the air is clean'**
  String get keralaCaptionTitle;

  /// No description provided for @keralaCaptionBody.
  ///
  /// In en, this message translates to:
  /// **'Ayurveda, physiotherapy and quiet recovery stays.'**
  String get keralaCaptionBody;

  /// No description provided for @photoCreditsHome.
  ///
  /// In en, this message translates to:
  /// **'Photos: Shixart1985 (CC BY 2.0), Musheer1999 (CC BY-SA 4.0), via Wikimedia Commons.'**
  String get photoCreditsHome;

  /// No description provided for @deskSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'{label} is handled by our travel desk'**
  String deskSheetTitle(String label);

  /// No description provided for @deskSheetBody.
  ///
  /// In en, this message translates to:
  /// **'Travel, stay and visa are arranged by a Doctrip coordinator once your appointment is confirmed. They are not booked in the app yet.'**
  String get deskSheetBody;

  /// No description provided for @messageTravelDesk.
  ///
  /// In en, this message translates to:
  /// **'Message the travel desk'**
  String get messageTravelDesk;

  /// No description provided for @quickActionFindTreatment.
  ///
  /// In en, this message translates to:
  /// **'Find Treatment'**
  String get quickActionFindTreatment;

  /// No description provided for @quickActionFindHospital.
  ///
  /// In en, this message translates to:
  /// **'Find Hospital'**
  String get quickActionFindHospital;

  /// No description provided for @quickActionFindDoctor.
  ///
  /// In en, this message translates to:
  /// **'Find Doctor'**
  String get quickActionFindDoctor;

  /// No description provided for @quickActionCompareHospitals.
  ///
  /// In en, this message translates to:
  /// **'Compare Hospitals'**
  String get quickActionCompareHospitals;

  /// No description provided for @quickActionBookConsultation.
  ///
  /// In en, this message translates to:
  /// **'Book Consultation'**
  String get quickActionBookConsultation;

  /// No description provided for @quickActionTravelStay.
  ///
  /// In en, this message translates to:
  /// **'Travel & Stay'**
  String get quickActionTravelStay;

  /// No description provided for @quickActionVisaAssistance.
  ///
  /// In en, this message translates to:
  /// **'Visa Assistance'**
  String get quickActionVisaAssistance;

  /// No description provided for @quickActionWellnessTourism.
  ///
  /// In en, this message translates to:
  /// **'Wellness & Tourism'**
  String get quickActionWellnessTourism;

  /// No description provided for @soonBadge.
  ///
  /// In en, this message translates to:
  /// **'SOON'**
  String get soonBadge;

  /// No description provided for @trustAccredited.
  ///
  /// In en, this message translates to:
  /// **'NABH & JCI'**
  String get trustAccredited;

  /// No description provided for @trustAccreditedSub.
  ///
  /// In en, this message translates to:
  /// **'accredited partners'**
  String get trustAccreditedSub;

  /// No description provided for @trustFixedPrices.
  ///
  /// In en, this message translates to:
  /// **'Fixed prices'**
  String get trustFixedPrices;

  /// No description provided for @trustFixedPricesSub.
  ///
  /// In en, this message translates to:
  /// **'stay included'**
  String get trustFixedPricesSub;

  /// No description provided for @trustDesk.
  ///
  /// In en, this message translates to:
  /// **'24/7 desk'**
  String get trustDesk;

  /// No description provided for @trustDeskSub.
  ///
  /// In en, this message translates to:
  /// **'for international patients'**
  String get trustDeskSub;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'You’re all caught up'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Booking updates and replies from the desk appear here.'**
  String get notificationsEmptyMessage;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search treatment, hospital, doctor...'**
  String get searchPlaceholder;

  /// No description provided for @recentSearches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get recentSearches;

  /// No description provided for @popularSearches.
  ///
  /// In en, this message translates to:
  /// **'Popular searches'**
  String get popularSearches;

  /// No description provided for @noSearchMatches.
  ///
  /// In en, this message translates to:
  /// **'No matches for “{query}”. Try a treatment name, a hospital, or a city.'**
  String noSearchMatches(String query);

  /// No description provided for @groupTreatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get groupTreatments;

  /// No description provided for @groupHospitals.
  ///
  /// In en, this message translates to:
  /// **'Hospitals'**
  String get groupHospitals;

  /// No description provided for @groupDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get groupDoctors;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @hospitalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hospitals'**
  String get hospitalsTitle;

  /// No description provided for @hospitalsLocation.
  ///
  /// In en, this message translates to:
  /// **'Kochi, Kerala · {count} results'**
  String hospitalsLocation(int count);

  /// No description provided for @filtersTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filtersTitle;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @anyRating.
  ///
  /// In en, this message translates to:
  /// **'Any rating'**
  String get anyRating;

  /// No description provided for @accreditation.
  ///
  /// In en, this message translates to:
  /// **'Accreditation'**
  String get accreditation;

  /// No description provided for @removeFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get removeFromSaved;

  /// No description provided for @saveHospital.
  ///
  /// In en, this message translates to:
  /// **'Save hospital'**
  String get saveHospital;

  /// No description provided for @noHospitalsMatch.
  ///
  /// In en, this message translates to:
  /// **'No hospitals match'**
  String get noHospitalsMatch;

  /// No description provided for @noHospitalsMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a lower rating or remove an accreditation filter.'**
  String get noHospitalsMatchMessage;

  /// No description provided for @showingOnlyMatch.
  ///
  /// In en, this message translates to:
  /// **'Showing the only match in Kochi'**
  String get showingOnlyMatch;

  /// No description provided for @showingAllHospitals.
  ///
  /// In en, this message translates to:
  /// **'Showing all {count} hospitals in Kochi'**
  String showingAllHospitals(int count);

  /// No description provided for @ratingReviews.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String ratingReviews(int count);

  /// No description provided for @hospitalTitle.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get hospitalTitle;

  /// No description provided for @hospitalNotFound.
  ///
  /// In en, this message translates to:
  /// **'Hospital not found'**
  String get hospitalNotFound;

  /// No description provided for @mayHaveBeenRemoved.
  ///
  /// In en, this message translates to:
  /// **'It may have been removed.'**
  String get mayHaveBeenRemoved;

  /// No description provided for @tabOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get tabOverview;

  /// No description provided for @tabDoctors.
  ///
  /// In en, this message translates to:
  /// **'Doctors'**
  String get tabDoctors;

  /// No description provided for @tabTreatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get tabTreatments;

  /// No description provided for @tabFacilities.
  ///
  /// In en, this message translates to:
  /// **'Facilities'**
  String get tabFacilities;

  /// No description provided for @tabReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get tabReviews;

  /// No description provided for @aboutHospital.
  ///
  /// In en, this message translates to:
  /// **'About hospital'**
  String get aboutHospital;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read More'**
  String get readMore;

  /// No description provided for @readLess.
  ///
  /// In en, this message translates to:
  /// **'Read Less'**
  String get readLess;

  /// No description provided for @estimatedTreatmentCost.
  ///
  /// In en, this message translates to:
  /// **'Estimated treatment cost'**
  String get estimatedTreatmentCost;

  /// No description provided for @includingStayCharges.
  ///
  /// In en, this message translates to:
  /// **'Including stay & other charges'**
  String get includingStayCharges;

  /// No description provided for @findADoctor.
  ///
  /// In en, this message translates to:
  /// **'Find a doctor'**
  String get findADoctor;

  /// No description provided for @getDirections.
  ///
  /// In en, this message translates to:
  /// **'Get directions'**
  String get getDirections;

  /// No description provided for @languagesSpoken.
  ///
  /// In en, this message translates to:
  /// **'Languages spoken: {languages}'**
  String languagesSpoken(String languages);

  /// No description provided for @facilitiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Facility details for this hospital aren’t listed yet.'**
  String get facilitiesEmpty;

  /// No description provided for @reviewsRating.
  ///
  /// In en, this message translates to:
  /// **'{rating} rating'**
  String reviewsRating(String rating);

  /// No description provided for @reviewsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Individual reviews aren’t published yet.'**
  String get reviewsEmpty;

  /// No description provided for @couldntOpenMaps.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open maps on this device'**
  String get couldntOpenMaps;

  /// No description provided for @doctorProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctor profile'**
  String get doctorProfileTitle;

  /// No description provided for @doctorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Doctor not found'**
  String get doctorNotFound;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @doctorDetailsCopied.
  ///
  /// In en, this message translates to:
  /// **'Doctor details copied to share'**
  String get doctorDetailsCopied;

  /// No description provided for @aboutDoctor.
  ///
  /// In en, this message translates to:
  /// **'About doctor'**
  String get aboutDoctor;

  /// No description provided for @specialty.
  ///
  /// In en, this message translates to:
  /// **'Specialty'**
  String get specialty;

  /// No description provided for @consultationFee.
  ///
  /// In en, this message translates to:
  /// **'Consultation fee'**
  String get consultationFee;

  /// No description provided for @freeFirstOpinion.
  ///
  /// In en, this message translates to:
  /// **'Free for the first medical opinion review'**
  String get freeFirstOpinion;

  /// No description provided for @bookConsultation.
  ///
  /// In en, this message translates to:
  /// **'Book consultation'**
  String get bookConsultation;

  /// No description provided for @findTreatmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Find treatment'**
  String get findTreatmentTitle;

  /// No description provided for @whatCareNeeded.
  ///
  /// In en, this message translates to:
  /// **'What do you need care for?'**
  String get whatCareNeeded;

  /// No description provided for @browseBySpecialtySub.
  ///
  /// In en, this message translates to:
  /// **'Browse by specialty or pick a package. You choose the consultant and slot next.'**
  String get browseBySpecialtySub;

  /// No description provided for @searchSpecialtiesTreatments.
  ///
  /// In en, this message translates to:
  /// **'Search specialties and treatments'**
  String get searchSpecialtiesTreatments;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @couldNotLoadTreatments.
  ///
  /// In en, this message translates to:
  /// **'Could not load treatments'**
  String get couldNotLoadTreatments;

  /// No description provided for @browseBySpecialty.
  ///
  /// In en, this message translates to:
  /// **'Browse by specialty'**
  String get browseBySpecialty;

  /// No description provided for @specialtiesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} specialties'**
  String specialtiesCount(int count);

  /// No description provided for @specialtiesOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total}'**
  String specialtiesOfTotal(int shown, int total);

  /// No description provided for @noSpecialtyMatches.
  ///
  /// In en, this message translates to:
  /// **'No specialty matches that.'**
  String get noSpecialtyMatches;

  /// No description provided for @allSpecialties.
  ///
  /// In en, this message translates to:
  /// **'All specialties'**
  String get allSpecialties;

  /// No description provided for @allSpecialtiesBody.
  ///
  /// In en, this message translates to:
  /// **'These nine specialties cover every department our partner hospitals list today. New ones appear here as hospitals add departments.'**
  String get allSpecialtiesBody;

  /// No description provided for @treatmentPackages.
  ///
  /// In en, this message translates to:
  /// **'Treatment packages'**
  String get treatmentPackages;

  /// No description provided for @fixedPriceStayIncluded.
  ///
  /// In en, this message translates to:
  /// **'Fixed price · stay included'**
  String get fixedPriceStayIncluded;

  /// No description provided for @noTreatmentMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”. Try a specialty like Cardiology, or a treatment name.'**
  String noTreatmentMatches(String query);

  /// No description provided for @photoCreditsTreatments.
  ///
  /// In en, this message translates to:
  /// **'Photos: Richard Balikian MD (CC BY 4.0), Hilahalumit (CC BY-SA 4.0), Rhoda Baer / NCI (public domain), via Wikimedia Commons.'**
  String get photoCreditsTreatments;

  /// No description provided for @myBookings.
  ///
  /// In en, this message translates to:
  /// **'My bookings'**
  String get myBookings;

  /// No description provided for @tabUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get tabUpcoming;

  /// No description provided for @tabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get tabCompleted;

  /// No description provided for @tabCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get tabCancelled;

  /// No description provided for @couldNotLoadBookings.
  ///
  /// In en, this message translates to:
  /// **'Could not load bookings'**
  String get couldNotLoadBookings;

  /// No description provided for @logInToSeeBookings.
  ///
  /// In en, this message translates to:
  /// **'Log in to see your bookings'**
  String get logInToSeeBookings;

  /// No description provided for @bookingsLinkedToAccount.
  ///
  /// In en, this message translates to:
  /// **'Bookings are linked to your account so the hospital can reach you.'**
  String get bookingsLinkedToAccount;

  /// No description provided for @nothingHereYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get nothingHereYet;

  /// No description provided for @noBookingsInList.
  ///
  /// In en, this message translates to:
  /// **'You haven’t made any bookings in this list.'**
  String get noBookingsInList;

  /// No description provided for @exploreTreatments.
  ///
  /// In en, this message translates to:
  /// **'Explore treatments'**
  String get exploreTreatments;

  /// No description provided for @confirmAppointment.
  ///
  /// In en, this message translates to:
  /// **'Confirm appointment'**
  String get confirmAppointment;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statusConfirmed;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusEscalated.
  ///
  /// In en, this message translates to:
  /// **'Escalated'**
  String get statusEscalated;

  /// No description provided for @statusReadyToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Ready to confirm'**
  String get statusReadyToConfirm;

  /// No description provided for @statusDoctorSecured.
  ///
  /// In en, this message translates to:
  /// **'Doctor secured'**
  String get statusDoctorSecured;

  /// No description provided for @statusInCoordination.
  ///
  /// In en, this message translates to:
  /// **'In coordination'**
  String get statusInCoordination;

  /// No description provided for @statusRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get statusRequested;

  /// No description provided for @bookingDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking detail'**
  String get bookingDetailTitle;

  /// No description provided for @bookingNotFound.
  ///
  /// In en, this message translates to:
  /// **'Booking not found'**
  String get bookingNotFound;

  /// No description provided for @bookingNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'It may have been removed. Your current bookings are listed under Bookings.'**
  String get bookingNotFoundMessage;

  /// No description provided for @goToBookings.
  ///
  /// In en, this message translates to:
  /// **'Go to bookings'**
  String get goToBookings;

  /// No description provided for @sectionTreatment.
  ///
  /// In en, this message translates to:
  /// **'Treatment'**
  String get sectionTreatment;

  /// No description provided for @sectionHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get sectionHospital;

  /// No description provided for @sectionDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get sectionDoctor;

  /// No description provided for @sectionSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get sectionSchedule;

  /// No description provided for @sectionPatient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get sectionPatient;

  /// No description provided for @consultationOf.
  ///
  /// In en, this message translates to:
  /// **'{department} consultation'**
  String consultationOf(String department);

  /// No description provided for @ageValue.
  ///
  /// In en, this message translates to:
  /// **'Age {age}'**
  String ageValue(String age);

  /// No description provided for @countryNotGiven.
  ///
  /// In en, this message translates to:
  /// **'Country not given'**
  String get countryNotGiven;

  /// No description provided for @confirmedBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmedBannerTitle;

  /// No description provided for @confirmedBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Bring your reports and passport. The hospital desk will call you a day before.'**
  String get confirmedBannerBody;

  /// No description provided for @viewStatusLog.
  ///
  /// In en, this message translates to:
  /// **'View status & coordination log'**
  String get viewStatusLog;

  /// No description provided for @bookingStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking status'**
  String get bookingStatusTitle;

  /// No description provided for @bookingReference.
  ///
  /// In en, this message translates to:
  /// **'Booking reference'**
  String get bookingReference;

  /// No description provided for @statusUpdates.
  ///
  /// In en, this message translates to:
  /// **'Status updates'**
  String get statusUpdates;

  /// No description provided for @noUpdatesYet.
  ///
  /// In en, this message translates to:
  /// **'No updates yet — check back soon.'**
  String get noUpdatesYet;

  /// No description provided for @noteSlaBreached.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteSlaBreached;

  /// No description provided for @noteSlaBreachedValue.
  ///
  /// In en, this message translates to:
  /// **'Taking longer than usual — a coordinator has been notified.'**
  String get noteSlaBreachedValue;

  /// No description provided for @appointmentCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Appointment cancelled'**
  String get appointmentCancelledTitle;

  /// No description provided for @appointmentCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'This request was cancelled.'**
  String get appointmentCancelledBody;

  /// No description provided for @escalatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Escalated to our team'**
  String get escalatedTitle;

  /// No description provided for @escalatedBody.
  ///
  /// In en, this message translates to:
  /// **'No consultant could be matched automatically. A Doctrip coordinator is now handling this request.'**
  String get escalatedBody;

  /// No description provided for @cancelBookingRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking request'**
  String get cancelBookingRequest;

  /// No description provided for @viewBooking.
  ///
  /// In en, this message translates to:
  /// **'View booking'**
  String get viewBooking;

  /// No description provided for @startNewBooking.
  ///
  /// In en, this message translates to:
  /// **'Start a new booking'**
  String get startNewBooking;

  /// No description provided for @couldNotConfirmAppointment.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm this appointment. Try again.'**
  String get couldNotConfirmAppointment;

  /// No description provided for @cancelThisAppointment.
  ///
  /// In en, this message translates to:
  /// **'Cancel this appointment?'**
  String get cancelThisAppointment;

  /// No description provided for @cancelThisAppointmentBody.
  ///
  /// In en, this message translates to:
  /// **'{hospital} will release your request. This can’t be undone.'**
  String cancelThisAppointmentBody(String hospital);

  /// No description provided for @cancelAppointment.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment'**
  String get cancelAppointment;

  /// No description provided for @keepAppointment.
  ///
  /// In en, this message translates to:
  /// **'Keep appointment'**
  String get keepAppointment;

  /// No description provided for @chooseADoctor.
  ///
  /// In en, this message translates to:
  /// **'Choose a doctor'**
  String get chooseADoctor;

  /// No description provided for @stepOfN.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total} · {context}'**
  String stepOfN(int step, int total, String context);

  /// No description provided for @bookingAtHospital.
  ///
  /// In en, this message translates to:
  /// **'Booking at {hospital}'**
  String bookingAtHospital(String hospital);

  /// No description provided for @anySpecialtyConsultation.
  ///
  /// In en, this message translates to:
  /// **'Any specialty · consultation'**
  String get anySpecialtyConsultation;

  /// No description provided for @departmentConsultation.
  ///
  /// In en, this message translates to:
  /// **'{department} · consultation'**
  String departmentConsultation(String department);

  /// No description provided for @onlyMatchingConsultants.
  ///
  /// In en, this message translates to:
  /// **'Only consultants who take this department’s cases are listed. Pick one to see their open slots.'**
  String get onlyMatchingConsultants;

  /// No description provided for @allWithCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String allWithCount(int count);

  /// No description provided for @consultantsInDepartment.
  ///
  /// In en, this message translates to:
  /// **'{count} in {department}'**
  String consultantsInDepartment(int count, String department);

  /// No description provided for @consultantsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} consultants'**
  String consultantsCount(int count);

  /// No description provided for @sortTopRated.
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get sortTopRated;

  /// No description provided for @sortMostExperienced.
  ///
  /// In en, this message translates to:
  /// **'Most experienced'**
  String get sortMostExperienced;

  /// No description provided for @noConsultantsInSpecialty.
  ///
  /// In en, this message translates to:
  /// **'No consultants in {department} yet'**
  String noConsultantsInSpecialty(String department);

  /// No description provided for @thisSpecialty.
  ///
  /// In en, this message translates to:
  /// **'this specialty'**
  String get thisSpecialty;

  /// No description provided for @noConsultantsListedMessage.
  ///
  /// In en, this message translates to:
  /// **'{hospital} has not listed anyone for this specialty. Widen the search or pick another hospital.'**
  String noConsultantsListedMessage(String hospital);

  /// No description provided for @showAllDepartments.
  ///
  /// In en, this message translates to:
  /// **'Show all departments'**
  String get showAllDepartments;

  /// No description provided for @nextPickSlot.
  ///
  /// In en, this message translates to:
  /// **'Next, pick a slot from {doctor}’s list.'**
  String nextPickSlot(String doctor);

  /// No description provided for @selectConsultantToContinue.
  ///
  /// In en, this message translates to:
  /// **'Select a consultant to continue.'**
  String get selectConsultantToContinue;

  /// No description provided for @pickATime.
  ///
  /// In en, this message translates to:
  /// **'Pick a time'**
  String get pickATime;

  /// No description provided for @consultantToBeAssigned.
  ///
  /// In en, this message translates to:
  /// **'Consultant to be assigned'**
  String get consultantToBeAssigned;

  /// No description provided for @couldNotLoadSlots.
  ///
  /// In en, this message translates to:
  /// **'Could not load slots'**
  String get couldNotLoadSlots;

  /// No description provided for @noOpenSlots.
  ///
  /// In en, this message translates to:
  /// **'No open slots right now'**
  String get noOpenSlots;

  /// No description provided for @noOpenSlotsMessage.
  ///
  /// In en, this message translates to:
  /// **'{doctor} has not published any upcoming availability. Try another consultant.'**
  String noOpenSlotsMessage(String doctor);

  /// No description provided for @thisConsultant.
  ///
  /// In en, this message translates to:
  /// **'This consultant'**
  String get thisConsultant;

  /// No description provided for @chooseAnotherConsultant.
  ///
  /// In en, this message translates to:
  /// **'Choose another consultant'**
  String get chooseAnotherConsultant;

  /// No description provided for @realPublishedSlots.
  ///
  /// In en, this message translates to:
  /// **'These are the consultant’s real published slots — pick one to continue.'**
  String get realPublishedSlots;

  /// No description provided for @consultationType.
  ///
  /// In en, this message translates to:
  /// **'Consultation type'**
  String get consultationType;

  /// No description provided for @inPerson.
  ///
  /// In en, this message translates to:
  /// **'In-Person'**
  String get inPerson;

  /// No description provided for @atHospital.
  ///
  /// In en, this message translates to:
  /// **'At Hospital'**
  String get atHospital;

  /// No description provided for @videoConsultation.
  ///
  /// In en, this message translates to:
  /// **'Video Consultation'**
  String get videoConsultation;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @videoComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Video consultation is coming soon'**
  String get videoComingSoonTitle;

  /// No description provided for @videoComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'Video consultations are part of our next release. The option stays visible so you know it’s on the way, but it can’t be selected yet.'**
  String get videoComingSoonBody;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @chooseConsultantFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a consultant first.'**
  String get chooseConsultantFirst;

  /// No description provided for @chooseSlotToContinue.
  ///
  /// In en, this message translates to:
  /// **'Choose an available slot to continue.'**
  String get chooseSlotToContinue;

  /// No description provided for @videoNotAvailableChooseInPerson.
  ///
  /// In en, this message translates to:
  /// **'Video consultation isn’t available yet — choose In-Person.'**
  String get videoNotAvailableChooseInPerson;

  /// No description provided for @detailsAndDocuments.
  ///
  /// In en, this message translates to:
  /// **'Details & documents'**
  String get detailsAndDocuments;

  /// No description provided for @sharedOnlyWith.
  ///
  /// In en, this message translates to:
  /// **'Shared only with {hospital}, and only for this booking.'**
  String sharedOnlyWith(String hospital);

  /// No description provided for @patientDetails.
  ///
  /// In en, this message translates to:
  /// **'Patient details'**
  String get patientDetails;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @asPrintedOnPassport.
  ///
  /// In en, this message translates to:
  /// **'As printed on the passport'**
  String get asPrintedOnPassport;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get genderOther;

  /// No description provided for @countryOfResidence.
  ///
  /// In en, this message translates to:
  /// **'Country of residence'**
  String get countryOfResidence;

  /// No description provided for @passportNumber.
  ///
  /// In en, this message translates to:
  /// **'Passport number'**
  String get passportNumber;

  /// No description provided for @additionalDetails.
  ///
  /// In en, this message translates to:
  /// **'Additional details'**
  String get additionalDetails;

  /// No description provided for @additionalDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Symptoms, previous treatment, mobility needs — anything the consultant should read first.'**
  String get additionalDetailsHint;

  /// No description provided for @additionalDetailsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Increasing pain over 14 months. Travelling with one companion.'**
  String get additionalDetailsPlaceholder;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @fileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {1 file} other {{count} files}}'**
  String fileCount(int count);

  /// No description provided for @uploadAReport.
  ///
  /// In en, this message translates to:
  /// **'Upload a report'**
  String get uploadAReport;

  /// No description provided for @uploadReportDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload a report'**
  String get uploadReportDialogTitle;

  /// No description provided for @fileSizeOverLimit.
  ///
  /// In en, this message translates to:
  /// **'{files} {isAre} over 10 MB'**
  String fileSizeOverLimit(String files, String isAre);

  /// No description provided for @couldntOpenFiles.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open files: {reason}'**
  String couldntOpenFiles(String reason);

  /// No description provided for @uploadHint.
  ///
  /// In en, this message translates to:
  /// **'PDF, JPG or PNG up to 10 MB each. Scans and reports help the consultant answer faster.'**
  String get uploadHint;

  /// No description provided for @continueToReview.
  ///
  /// In en, this message translates to:
  /// **'Continue to review'**
  String get continueToReview;

  /// No description provided for @bookingSummary.
  ///
  /// In en, this message translates to:
  /// **'Booking summary'**
  String get bookingSummary;

  /// No description provided for @priceDetails.
  ///
  /// In en, this message translates to:
  /// **'Price details'**
  String get priceDetails;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @taxesAndFees.
  ///
  /// In en, this message translates to:
  /// **'Taxes and platform fee'**
  String get taxesAndFees;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get totalAmount;

  /// No description provided for @ageAndGender.
  ///
  /// In en, this message translates to:
  /// **'Age and gender'**
  String get ageAndGender;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @passport.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get passport;

  /// No description provided for @notesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing added.'**
  String get notesEmpty;

  /// No description provided for @noReportsAttached.
  ///
  /// In en, this message translates to:
  /// **'No reports attached.'**
  String get noReportsAttached;

  /// No description provided for @nothingChargedYetNote.
  ///
  /// In en, this message translates to:
  /// **'Nothing is charged yet. We send this request to the hospital first — you finalise and pay once the appointment day is confirmed.'**
  String get nothingChargedYetNote;

  /// No description provided for @confirmDetailsCorrect.
  ///
  /// In en, this message translates to:
  /// **'I confirm the details above are correct.'**
  String get confirmDetailsCorrect;

  /// No description provided for @noCardChargedNow.
  ///
  /// In en, this message translates to:
  /// **'No card is charged now — you pay once the hospital confirms the day.'**
  String get noCardChargedNow;

  /// No description provided for @tickConfirmationAbove.
  ///
  /// In en, this message translates to:
  /// **'Tick the confirmation above to send this request.'**
  String get tickConfirmationAbove;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm booking'**
  String get confirmBooking;

  /// No description provided for @tickConfirmationToSend.
  ///
  /// In en, this message translates to:
  /// **'Tick the confirmation to send this request.'**
  String get tickConfirmationToSend;

  /// No description provided for @chooseSlotBeforeSending.
  ///
  /// In en, this message translates to:
  /// **'Choose a slot before sending the request.'**
  String get chooseSlotBeforeSending;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createYourAccount;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @oneAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One account for the app and the website'**
  String get oneAccountSubtitle;

  /// No description provided for @logInToContinueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to continue your care journey'**
  String get logInToContinueSubtitle;

  /// No description provided for @bookingNeedsAccount.
  ///
  /// In en, this message translates to:
  /// **'Booking needs an account so the hospital can hold your slot and receive your reports. {detail}'**
  String bookingNeedsAccount(String detail);

  /// No description provided for @doctorSlotSaved.
  ///
  /// In en, this message translates to:
  /// **'{doctor} on {when} is saved.'**
  String doctorSlotSaved(String doctor, String when);

  /// No description provided for @choicesAreSaved.
  ///
  /// In en, this message translates to:
  /// **'Your choices are saved.'**
  String get choicesAreSaved;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get orContinueWith;

  /// No description provided for @continueAsGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as guest'**
  String get continueAsGuest;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get apple;

  /// No description provided for @googleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in is not available in this build'**
  String get googleUnavailable;

  /// No description provided for @appleUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple is not available in this build'**
  String get appleUnavailable;

  /// No description provided for @emailOrMobile.
  ///
  /// In en, this message translates to:
  /// **'Email or mobile'**
  String get emailOrMobile;

  /// No description provided for @emailOrMobilePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get emailOrMobilePlaceholder;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @yourPasswordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get yourPasswordPlaceholder;

  /// No description provided for @showOrHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Show or hide password'**
  String get showOrHidePassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @logInWithOtp.
  ///
  /// In en, this message translates to:
  /// **'Log in with a one-time code'**
  String get logInWithOtp;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'We’ll send a one-time code to your email or mobile. Once you’re in, you can set a new password from Profile.'**
  String get resetPasswordBody;

  /// No description provided for @sendMeACode.
  ///
  /// In en, this message translates to:
  /// **'Send me a code'**
  String get sendMeACode;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @agreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get agreeToTerms;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @pwStrengthWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get pwStrengthWeak;

  /// No description provided for @pwStrengthFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get pwStrengthFair;

  /// No description provided for @pwStrengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get pwStrengthStrong;

  /// No description provided for @enterEmailOrMobileForCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your email or mobile to get a code.'**
  String get enterEmailOrMobileForCode;

  /// No description provided for @getStartedOnboarding.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStartedOnboarding;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get alreadyHaveAccount;

  /// No description provided for @onboardingLocation.
  ///
  /// In en, this message translates to:
  /// **'Kochi · Kerala, India'**
  String get onboardingLocation;

  /// No description provided for @onboardingTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Your journey to '**
  String get onboardingTitlePrefix;

  /// No description provided for @onboardingTitleHighlight.
  ///
  /// In en, this message translates to:
  /// **'world-class care'**
  String get onboardingTitleHighlight;

  /// No description provided for @onboardingBody.
  ///
  /// In en, this message translates to:
  /// **'Healthcare, travel, stay and care — planned around one confirmed appointment.'**
  String get onboardingBody;

  /// No description provided for @badgeAccredited.
  ///
  /// In en, this message translates to:
  /// **'NABH & JCI accredited'**
  String get badgeAccredited;

  /// No description provided for @badgeNoPayment.
  ///
  /// In en, this message translates to:
  /// **'No payment until confirmed'**
  String get badgeNoPayment;

  /// No description provided for @verifyMobile.
  ///
  /// In en, this message translates to:
  /// **'Verify your mobile'**
  String get verifyMobile;

  /// No description provided for @enterLoginCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your login code'**
  String get enterLoginCode;

  /// No description provided for @codeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to '**
  String get codeSentTo;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String resendCodeIn(int seconds);

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Didn’t get it? Resend code'**
  String get resendCode;

  /// No description provided for @verifyAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify and continue'**
  String get verifyAndContinue;

  /// No description provided for @devBuildOtpHint.
  ///
  /// In en, this message translates to:
  /// **'Dev build: check the backend console/log output for the OTP.'**
  String get devBuildOtpHint;

  /// No description provided for @newCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'We sent a new code to {target}'**
  String newCodeSentTo(String target);

  /// No description provided for @enterSixDigitCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code we sent you.'**
  String get enterSixDigitCode;

  /// No description provided for @codeExpired.
  ///
  /// In en, this message translates to:
  /// **'This code has expired. Please start again.'**
  String get codeExpired;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Doctrip Support'**
  String get supportTitle;

  /// No description provided for @onlineRepliesInMinutes.
  ///
  /// In en, this message translates to:
  /// **'Online · replies in minutes'**
  String get onlineRepliesInMinutes;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @conversationOptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Conversation options'**
  String get conversationOptionsTitle;

  /// No description provided for @conversationOptionsBody.
  ///
  /// In en, this message translates to:
  /// **'Clearing removes the messages from this device. Your coordinator keeps a copy of anything about your bookings.'**
  String get conversationOptionsBody;

  /// No description provided for @clearConversation.
  ///
  /// In en, this message translates to:
  /// **'Clear conversation'**
  String get clearConversation;

  /// No description provided for @howCanWeHelp.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get howCanWeHelp;

  /// No description provided for @teamAvailable247.
  ///
  /// In en, this message translates to:
  /// **'Our team is available 24/7'**
  String get teamAvailable247;

  /// No description provided for @typeAMessage.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get typeAMessage;

  /// No description provided for @sendMessage.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get sendMessage;

  /// No description provided for @attachAFile.
  ///
  /// In en, this message translates to:
  /// **'Attach a file'**
  String get attachAFile;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get guest;

  /// No description provided for @notSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Not signed in'**
  String get notSignedIn;

  /// No description provided for @logInOrSignUp.
  ///
  /// In en, this message translates to:
  /// **'Log in or sign up'**
  String get logInOrSignUp;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personalInformation;

  /// No description provided for @medicalProfile.
  ///
  /// In en, this message translates to:
  /// **'Medical profile'**
  String get medicalProfile;

  /// No description provided for @savedDocuments.
  ///
  /// In en, this message translates to:
  /// **'Saved documents'**
  String get savedDocuments;

  /// No description provided for @savedHospitalsAndDoctors.
  ///
  /// In en, this message translates to:
  /// **'Saved hospitals & doctors'**
  String get savedHospitalsAndDoctors;

  /// No description provided for @paymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment history'**
  String get paymentHistory;

  /// No description provided for @downloadInvoices.
  ///
  /// In en, this message translates to:
  /// **'Download invoices'**
  String get downloadInvoices;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @helpCentre.
  ///
  /// In en, this message translates to:
  /// **'Help centre'**
  String get helpCentre;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @accountSection.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountSection;

  /// No description provided for @bookingsSection.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get bookingsSection;

  /// No description provided for @preferencesSection.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferencesSection;

  /// No description provided for @supportSection.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportSection;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile is removed from this device and you are signed out. Bookings already sent to hospitals stay with them.'**
  String get deleteAccountBody;

  /// No description provided for @keepMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Keep my account'**
  String get keepMyAccount;

  /// No description provided for @comingSoonSheetBody.
  ///
  /// In en, this message translates to:
  /// **'This section is on its way in an upcoming update. Doctrip Support can help with it in the meantime.'**
  String get comingSoonSheetBody;

  /// No description provided for @savedHospitalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved hospitals'**
  String get savedHospitalsTitle;

  /// No description provided for @savedHospitalsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a hospital to keep it here.'**
  String get savedHospitalsEmpty;

  /// No description provided for @mobileValue.
  ///
  /// In en, this message translates to:
  /// **'+91 {mobile}'**
  String mobileValue(String mobile);

  /// No description provided for @enterNameAndValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your name and a valid email address.'**
  String get enterNameAndValidEmail;

  /// No description provided for @popularHeartBypass.
  ///
  /// In en, this message translates to:
  /// **'Heart bypass surgery'**
  String get popularHeartBypass;

  /// No description provided for @popularIvf.
  ///
  /// In en, this message translates to:
  /// **'IVF treatment'**
  String get popularIvf;

  /// No description provided for @popularHospitalsKochi.
  ///
  /// In en, this message translates to:
  /// **'Hospitals in Kochi'**
  String get popularHospitalsKochi;

  /// No description provided for @popularAyurveda.
  ///
  /// In en, this message translates to:
  /// **'Ayurveda wellness packages'**
  String get popularAyurveda;

  /// No description provided for @languagesSpokenHeading.
  ///
  /// In en, this message translates to:
  /// **'Languages spoken'**
  String get languagesSpokenHeading;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}'**
  String stepOf(int step, int total);

  /// No description provided for @consultationLabel.
  ///
  /// In en, this message translates to:
  /// **'Consultation'**
  String get consultationLabel;

  /// No description provided for @featureComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'{label} is coming soon'**
  String featureComingSoonTitle(String label);

  /// No description provided for @featureComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'{label} is part of our next release. The screen is designed and on its way — you’ll find it here in an upcoming update.'**
  String featureComingSoonBody(String label);

  /// No description provided for @discardBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this booking?'**
  String get discardBookingTitle;

  /// No description provided for @discardBookingBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been sent to the hospital yet, so there is nothing to cancel. Your treatment, doctor and slot choices are dropped.'**
  String get discardBookingBody;

  /// No description provided for @discardIt.
  ///
  /// In en, this message translates to:
  /// **'Discard it'**
  String get discardIt;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en', 'hi', 'ml'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'ml':
      return AppLocalizationsMl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
