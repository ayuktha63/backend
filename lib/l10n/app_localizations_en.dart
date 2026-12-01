// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonSave => 'Save changes';

  @override
  String get commonSaved => 'Saved';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonGotIt => 'Got it';

  @override
  String get commonClose => 'Close';

  @override
  String get commonChange => 'Change';

  @override
  String get commonEdit => 'Edit';

  @override
  String commonRemove(String item) {
    return 'Remove $item';
  }

  @override
  String get commonBack => 'Back';

  @override
  String get commonSearch => 'Search';

  @override
  String get commonFilters => 'Filters';

  @override
  String get commonClearAll => 'Clear all';

  @override
  String get commonClearFilters => 'Clear filters';

  @override
  String commonShowResults(int count) {
    return 'Show $count results';
  }

  @override
  String get commonFrom => 'From';

  @override
  String get commonNotProvided => 'Not provided';

  @override
  String get commonDash => '—';

  @override
  String get tabHome => 'Home';

  @override
  String get tabBookings => 'Bookings';

  @override
  String get tabMessages => 'Messages';

  @override
  String get tabSupport => 'Support';

  @override
  String get tabProfile => 'Profile';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get welcomeGuest => 'Welcome to Doctrip';

  @override
  String get notifications => 'Notifications';

  @override
  String get searchPlaceholderHome => 'Treatment, hospital or doctor';

  @override
  String get searchBadge => 'Search';

  @override
  String get guestBannerText => 'You’re browsing as a guest. Log in to book and pay.';

  @override
  String get logIn => 'Log in';

  @override
  String get heroOverline => 'Accredited hospitals in Kerala';

  @override
  String get heroTitle => 'Specialist care, planned around you';

  @override
  String get heroBody => 'Hold a slot with a named consultant. Pay only once they confirm.';

  @override
  String get findTreatment => 'Find treatment';

  @override
  String get getStarted => 'Get started';

  @override
  String get recoverInKerala => 'Recover in Kerala';

  @override
  String get wellnessTourism => 'Wellness & tourism';

  @override
  String get keralaCaptionTitle => 'Heal where the air is clean';

  @override
  String get keralaCaptionBody => 'Ayurveda, physiotherapy and quiet recovery stays.';

  @override
  String get photoCreditsHome => 'Photos: Shixart1985 (CC BY 2.0), Musheer1999 (CC BY-SA 4.0), via Wikimedia Commons.';

  @override
  String deskSheetTitle(String label) {
    return '$label is handled by our travel desk';
  }

  @override
  String get deskSheetBody =>
      'Travel, stay and visa are arranged by a Doctrip coordinator once your appointment is confirmed. They are not booked in the app yet.';

  @override
  String get messageTravelDesk => 'Message the travel desk';

  @override
  String get quickActionFindTreatment => 'Find Treatment';

  @override
  String get quickActionFindHospital => 'Find Hospital';

  @override
  String get quickActionFindDoctor => 'Find Doctor';

  @override
  String get quickActionCompareHospitals => 'Compare Hospitals';

  @override
  String get quickActionBookConsultation => 'Book Consultation';

  @override
  String get quickActionTravelStay => 'Travel & Stay';

  @override
  String get quickActionVisaAssistance => 'Visa Assistance';

  @override
  String get quickActionWellnessTourism => 'Wellness & Tourism';

  @override
  String get soonBadge => 'SOON';

  @override
  String get trustAccredited => 'NABH & JCI';

  @override
  String get trustAccreditedSub => 'accredited partners';

  @override
  String get trustFixedPrices => 'Fixed prices';

  @override
  String get trustFixedPricesSub => 'stay included';

  @override
  String get trustDesk => '24/7 desk';

  @override
  String get trustDeskSub => 'for international patients';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get notificationsEmptyTitle => 'You’re all caught up';

  @override
  String get notificationsEmptyMessage => 'Booking updates and replies from the desk appear here.';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get searchPlaceholder => 'Search treatment, hospital, doctor...';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get popularSearches => 'Popular searches';

  @override
  String noSearchMatches(String query) {
    return 'No matches for “$query”. Try a treatment name, a hospital, or a city.';
  }

  @override
  String get groupTreatments => 'Treatments';

  @override
  String get groupHospitals => 'Hospitals';

  @override
  String get groupDoctors => 'Doctors';

  @override
  String get showLess => 'Show less';

  @override
  String get seeAll => 'See all';

  @override
  String get hospitalsTitle => 'Hospitals';

  @override
  String hospitalsLocation(int count) {
    return 'Kochi, Kerala · $count results';
  }

  @override
  String get filtersTitle => 'Filters';

  @override
  String get rating => 'Rating';

  @override
  String get anyRating => 'Any rating';

  @override
  String get accreditation => 'Accreditation';

  @override
  String get removeFromSaved => 'Remove from saved';

  @override
  String get saveHospital => 'Save hospital';

  @override
  String get noHospitalsMatch => 'No hospitals match';

  @override
  String get noHospitalsMatchMessage => 'Try a lower rating or remove an accreditation filter.';

  @override
  String get showingOnlyMatch => 'Showing the only match in Kochi';

  @override
  String showingAllHospitals(int count) {
    return 'Showing all $count hospitals in Kochi';
  }

  @override
  String ratingReviews(int count) {
    return '($count reviews)';
  }

  @override
  String get hospitalTitle => 'Hospital';

  @override
  String get hospitalNotFound => 'Hospital not found';

  @override
  String get mayHaveBeenRemoved => 'It may have been removed.';

  @override
  String get tabOverview => 'Overview';

  @override
  String get tabDoctors => 'Doctors';

  @override
  String get tabTreatments => 'Treatments';

  @override
  String get tabFacilities => 'Facilities';

  @override
  String get tabReviews => 'Reviews';

  @override
  String get aboutHospital => 'About hospital';

  @override
  String get readMore => 'Read More';

  @override
  String get readLess => 'Read Less';

  @override
  String get estimatedTreatmentCost => 'Estimated treatment cost';

  @override
  String get includingStayCharges => 'Including stay & other charges';

  @override
  String get findADoctor => 'Find a doctor';

  @override
  String get getDirections => 'Get directions';

  @override
  String languagesSpoken(String languages) {
    return 'Languages spoken: $languages';
  }

  @override
  String get facilitiesEmpty => 'Facility details for this hospital aren’t listed yet.';

  @override
  String reviewsRating(String rating) {
    return '$rating rating';
  }

  @override
  String get reviewsEmpty => 'Individual reviews aren’t published yet.';

  @override
  String get couldntOpenMaps => 'Couldn’t open maps on this device';

  @override
  String get doctorProfileTitle => 'Doctor profile';

  @override
  String get doctorNotFound => 'Doctor not found';

  @override
  String get share => 'Share';

  @override
  String get doctorDetailsCopied => 'Doctor details copied to share';

  @override
  String get aboutDoctor => 'About doctor';

  @override
  String get specialty => 'Specialty';

  @override
  String get consultationFee => 'Consultation fee';

  @override
  String get freeFirstOpinion => 'Free for the first medical opinion review';

  @override
  String get bookConsultation => 'Book consultation';

  @override
  String get findTreatmentTitle => 'Find treatment';

  @override
  String get whatCareNeeded => 'What do you need care for?';

  @override
  String get browseBySpecialtySub => 'Browse by specialty or pick a package. You choose the consultant and slot next.';

  @override
  String get searchSpecialtiesTreatments => 'Search specialties and treatments';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get couldNotLoadTreatments => 'Could not load treatments';

  @override
  String get browseBySpecialty => 'Browse by specialty';

  @override
  String specialtiesCount(int count) {
    return '$count specialties';
  }

  @override
  String specialtiesOfTotal(int shown, int total) {
    return '$shown of $total';
  }

  @override
  String get noSpecialtyMatches => 'No specialty matches that.';

  @override
  String get allSpecialties => 'All specialties';

  @override
  String get allSpecialtiesBody =>
      'These nine specialties cover every department our partner hospitals list today. New ones appear here as hospitals add departments.';

  @override
  String get treatmentPackages => 'Treatment packages';

  @override
  String get fixedPriceStayIncluded => 'Fixed price · stay included';

  @override
  String noTreatmentMatches(String query) {
    return 'Nothing matches “$query”. Try a specialty like Cardiology, or a treatment name.';
  }

  @override
  String get photoCreditsTreatments =>
      'Photos: Richard Balikian MD (CC BY 4.0), Hilahalumit (CC BY-SA 4.0), Rhoda Baer / NCI (public domain), via Wikimedia Commons.';

  @override
  String get myBookings => 'My bookings';

  @override
  String get tabUpcoming => 'Upcoming';

  @override
  String get tabCompleted => 'Completed';

  @override
  String get tabCancelled => 'Cancelled';

  @override
  String get couldNotLoadBookings => 'Could not load bookings';

  @override
  String get logInToSeeBookings => 'Log in to see your bookings';

  @override
  String get bookingsLinkedToAccount => 'Bookings are linked to your account so the hospital can reach you.';

  @override
  String get nothingHereYet => 'Nothing here yet';

  @override
  String get noBookingsInList => 'You haven’t made any bookings in this list.';

  @override
  String get exploreTreatments => 'Explore treatments';

  @override
  String get confirmAppointment => 'Confirm appointment';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusEscalated => 'Escalated';

  @override
  String get statusReadyToConfirm => 'Ready to confirm';

  @override
  String get statusDoctorSecured => 'Doctor secured';

  @override
  String get statusInCoordination => 'In coordination';

  @override
  String get statusRequested => 'Requested';

  @override
  String get bookingDetailTitle => 'Booking detail';

  @override
  String get bookingNotFound => 'Booking not found';

  @override
  String get bookingNotFoundMessage => 'It may have been removed. Your current bookings are listed under Bookings.';

  @override
  String get goToBookings => 'Go to bookings';

  @override
  String get sectionTreatment => 'Treatment';

  @override
  String get sectionHospital => 'Hospital';

  @override
  String get sectionDoctor => 'Doctor';

  @override
  String get sectionSchedule => 'Schedule';

  @override
  String get sectionPatient => 'Patient';

  @override
  String consultationOf(String department) {
    return '$department consultation';
  }

  @override
  String ageValue(String age) {
    return 'Age $age';
  }

  @override
  String get countryNotGiven => 'Country not given';

  @override
  String get confirmedBannerTitle => 'Confirmed';

  @override
  String get confirmedBannerBody => 'Bring your reports and passport. The hospital desk will call you a day before.';

  @override
  String get viewStatusLog => 'View status & coordination log';

  @override
  String get bookingStatusTitle => 'Booking status';

  @override
  String get bookingReference => 'Booking reference';

  @override
  String get statusUpdates => 'Status updates';

  @override
  String get noUpdatesYet => 'No updates yet — check back soon.';

  @override
  String get noteSlaBreached => 'Note';

  @override
  String get noteSlaBreachedValue => 'Taking longer than usual — a coordinator has been notified.';

  @override
  String get appointmentCancelledTitle => 'Appointment cancelled';

  @override
  String get appointmentCancelledBody => 'This request was cancelled.';

  @override
  String get escalatedTitle => 'Escalated to our team';

  @override
  String get escalatedBody => 'No consultant could be matched automatically. A Doctrip coordinator is now handling this request.';

  @override
  String get cancelBookingRequest => 'Cancel booking request';

  @override
  String get viewBooking => 'View booking';

  @override
  String get startNewBooking => 'Start a new booking';

  @override
  String get couldNotConfirmAppointment => 'Could not confirm this appointment. Try again.';

  @override
  String get cancelThisAppointment => 'Cancel this appointment?';

  @override
  String cancelThisAppointmentBody(String hospital) {
    return '$hospital will release your request. This can’t be undone.';
  }

  @override
  String get cancelAppointment => 'Cancel appointment';

  @override
  String get keepAppointment => 'Keep appointment';

  @override
  String get chooseADoctor => 'Choose a doctor';

  @override
  String stepOfN(int step, int total, String context) {
    return 'Step $step of $total · $context';
  }

  @override
  String bookingAtHospital(String hospital) {
    return 'Booking at $hospital';
  }

  @override
  String get anySpecialtyConsultation => 'Any specialty · consultation';

  @override
  String departmentConsultation(String department) {
    return '$department · consultation';
  }

  @override
  String get onlyMatchingConsultants => 'Only consultants who take this department’s cases are listed. Pick one to see their open slots.';

  @override
  String allWithCount(int count) {
    return 'All ($count)';
  }

  @override
  String consultantsInDepartment(int count, String department) {
    return '$count in $department';
  }

  @override
  String consultantsCount(int count) {
    return '$count consultants';
  }

  @override
  String get sortTopRated => 'Top rated';

  @override
  String get sortMostExperienced => 'Most experienced';

  @override
  String noConsultantsInSpecialty(String department) {
    return 'No consultants in $department yet';
  }

  @override
  String get thisSpecialty => 'this specialty';

  @override
  String noConsultantsListedMessage(String hospital) {
    return '$hospital has not listed anyone for this specialty. Widen the search or pick another hospital.';
  }

  @override
  String get showAllDepartments => 'Show all departments';

  @override
  String nextPickSlot(String doctor) {
    return 'Next, pick a slot from $doctor’s list.';
  }

  @override
  String get selectConsultantToContinue => 'Select a consultant to continue.';

  @override
  String get pickATime => 'Pick a time';

  @override
  String get consultantToBeAssigned => 'Consultant to be assigned';

  @override
  String get couldNotLoadSlots => 'Could not load slots';

  @override
  String get noOpenSlots => 'No open slots right now';

  @override
  String noOpenSlotsMessage(String doctor) {
    return '$doctor has not published any upcoming availability. Try another consultant.';
  }

  @override
  String get thisConsultant => 'This consultant';

  @override
  String get chooseAnotherConsultant => 'Choose another consultant';

  @override
  String get realPublishedSlots => 'These are the consultant’s real published slots — pick one to continue.';

  @override
  String get consultationType => 'Consultation type';

  @override
  String get inPerson => 'In-Person';

  @override
  String get atHospital => 'At Hospital';

  @override
  String get videoConsultation => 'Video Consultation';

  @override
  String get online => 'Online';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get videoComingSoonTitle => 'Video consultation is coming soon';

  @override
  String get videoComingSoonBody =>
      'Video consultations are part of our next release. The option stays visible so you know it’s on the way, but it can’t be selected yet.';

  @override
  String get selected => 'Selected';

  @override
  String get chooseConsultantFirst => 'Choose a consultant first.';

  @override
  String get chooseSlotToContinue => 'Choose an available slot to continue.';

  @override
  String get videoNotAvailableChooseInPerson => 'Video consultation isn’t available yet — choose In-Person.';

  @override
  String get detailsAndDocuments => 'Details & documents';

  @override
  String sharedOnlyWith(String hospital) {
    return 'Shared only with $hospital, and only for this booking.';
  }

  @override
  String get patientDetails => 'Patient details';

  @override
  String get fullName => 'Full name';

  @override
  String get asPrintedOnPassport => 'As printed on the passport';

  @override
  String get age => 'Age';

  @override
  String get gender => 'Gender';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOther => 'Other';

  @override
  String get countryOfResidence => 'Country of residence';

  @override
  String get passportNumber => 'Passport number';

  @override
  String get additionalDetails => 'Additional details';

  @override
  String get additionalDetailsHint => 'Symptoms, previous treatment, mobility needs — anything the consultant should read first.';

  @override
  String get additionalDetailsPlaceholder => 'Increasing pain over 14 months. Travelling with one companion.';

  @override
  String get documents => 'Documents';

  @override
  String fileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count files', one: '1 file');
    return '$_temp0';
  }

  @override
  String get uploadAReport => 'Upload a report';

  @override
  String get uploadReportDialogTitle => 'Upload a report';

  @override
  String fileSizeOverLimit(String files, String isAre) {
    return '$files $isAre over 10 MB';
  }

  @override
  String couldntOpenFiles(String reason) {
    return 'Couldn’t open files: $reason';
  }

  @override
  String get uploadHint => 'PDF, JPG or PNG up to 10 MB each. Scans and reports help the consultant answer faster.';

  @override
  String get continueToReview => 'Continue to review';

  @override
  String get bookingSummary => 'Booking summary';

  @override
  String get priceDetails => 'Price details';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get taxesAndFees => 'Taxes and platform fee';

  @override
  String get totalAmount => 'Total amount';

  @override
  String get ageAndGender => 'Age and gender';

  @override
  String get country => 'Country';

  @override
  String get passport => 'Passport';

  @override
  String get notesEmpty => 'Nothing added.';

  @override
  String get noReportsAttached => 'No reports attached.';

  @override
  String get nothingChargedYetNote =>
      'Nothing is charged yet. We send this request to the hospital first — you finalise and pay once the appointment day is confirmed.';

  @override
  String get confirmDetailsCorrect => 'I confirm the details above are correct.';

  @override
  String get noCardChargedNow => 'No card is charged now — you pay once the hospital confirms the day.';

  @override
  String get tickConfirmationAbove => 'Tick the confirmation above to send this request.';

  @override
  String get confirmBooking => 'Confirm booking';

  @override
  String get tickConfirmationToSend => 'Tick the confirmation to send this request.';

  @override
  String get chooseSlotBeforeSending => 'Choose a slot before sending the request.';

  @override
  String get createYourAccount => 'Create your account';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get oneAccountSubtitle => 'One account for the app and the website';

  @override
  String get logInToContinueSubtitle => 'Log in to continue your care journey';

  @override
  String bookingNeedsAccount(String detail) {
    return 'Booking needs an account so the hospital can hold your slot and receive your reports. $detail';
  }

  @override
  String doctorSlotSaved(String doctor, String when) {
    return '$doctor on $when is saved.';
  }

  @override
  String get choicesAreSaved => 'Your choices are saved.';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get orContinueWith => 'or continue with';

  @override
  String get continueAsGuest => 'Continue as guest';

  @override
  String get google => 'Google';

  @override
  String get apple => 'Apple';

  @override
  String get googleUnavailable => 'Google sign-in is not available in this build';

  @override
  String get appleUnavailable => 'Sign in with Apple is not available in this build';

  @override
  String get emailOrMobile => 'Email or mobile';

  @override
  String get emailOrMobilePlaceholder => 'you@example.com';

  @override
  String get password => 'Password';

  @override
  String get yourPasswordPlaceholder => 'Your password';

  @override
  String get showOrHidePassword => 'Show or hide password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get logInWithOtp => 'Log in with a one-time code';

  @override
  String get resetPasswordTitle => 'Reset your password';

  @override
  String get resetPasswordBody =>
      'We’ll send a one-time code to your email or mobile. Once you’re in, you can set a new password from Profile.';

  @override
  String get sendMeACode => 'Send me a code';

  @override
  String get email => 'Email';

  @override
  String get mobile => 'Mobile';

  @override
  String get createAccount => 'Create account';

  @override
  String get agreeToTerms => 'I agree to the ';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get and => 'and';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get pwStrengthWeak => 'Weak';

  @override
  String get pwStrengthFair => 'Fair';

  @override
  String get pwStrengthStrong => 'Strong';

  @override
  String get enterEmailOrMobileForCode => 'Enter your email or mobile to get a code.';

  @override
  String get getStartedOnboarding => 'Get Started';

  @override
  String get alreadyHaveAccount => 'I already have an account';

  @override
  String get onboardingLocation => 'Kochi · Kerala, India';

  @override
  String get onboardingTitlePrefix => 'Your journey to ';

  @override
  String get onboardingTitleHighlight => 'world-class care';

  @override
  String get onboardingBody => 'Healthcare, travel, stay and care — planned around one confirmed appointment.';

  @override
  String get badgeAccredited => 'NABH & JCI accredited';

  @override
  String get badgeNoPayment => 'No payment until confirmed';

  @override
  String get verifyMobile => 'Verify your mobile';

  @override
  String get enterLoginCode => 'Enter your login code';

  @override
  String get codeSentTo => 'We sent a 6-digit code to ';

  @override
  String resendCodeIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get resendCode => 'Didn’t get it? Resend code';

  @override
  String get verifyAndContinue => 'Verify and continue';

  @override
  String get devBuildOtpHint => 'Dev build: check the backend console/log output for the OTP.';

  @override
  String newCodeSentTo(String target) {
    return 'We sent a new code to $target';
  }

  @override
  String get enterSixDigitCode => 'Enter the 6-digit code we sent you.';

  @override
  String get codeExpired => 'This code has expired. Please start again.';

  @override
  String get supportTitle => 'Doctrip Support';

  @override
  String get onlineRepliesInMinutes => 'Online · replies in minutes';

  @override
  String get moreOptions => 'More options';

  @override
  String get conversationOptionsTitle => 'Conversation options';

  @override
  String get conversationOptionsBody =>
      'Clearing removes the messages from this device. Your coordinator keeps a copy of anything about your bookings.';

  @override
  String get clearConversation => 'Clear conversation';

  @override
  String get howCanWeHelp => 'How can we help you?';

  @override
  String get teamAvailable247 => 'Our team is available 24/7';

  @override
  String get typeAMessage => 'Type a message...';

  @override
  String get sendMessage => 'Send message';

  @override
  String get attachAFile => 'Attach a file';

  @override
  String get profileTitle => 'Profile';

  @override
  String get guest => 'Guest';

  @override
  String get notSignedIn => 'Not signed in';

  @override
  String get logInOrSignUp => 'Log in or sign up';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get personalInformation => 'Personal information';

  @override
  String get medicalProfile => 'Medical profile';

  @override
  String get savedDocuments => 'Saved documents';

  @override
  String get savedHospitalsAndDoctors => 'Saved hospitals & doctors';

  @override
  String get paymentHistory => 'Payment history';

  @override
  String get downloadInvoices => 'Download invoices';

  @override
  String get currency => 'Currency';

  @override
  String get helpCentre => 'Help centre';

  @override
  String get contactUs => 'Contact us';

  @override
  String get accountSection => 'Account';

  @override
  String get bookingsSection => 'Bookings';

  @override
  String get preferencesSection => 'Preferences';

  @override
  String get supportSection => 'Support';

  @override
  String get language => 'Language';

  @override
  String get chooseLanguage => 'Choose language';

  @override
  String get logOut => 'Log out';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get deleteAccountBody =>
      'Your profile is removed from this device and you are signed out. Bookings already sent to hospitals stay with them.';

  @override
  String get keepMyAccount => 'Keep my account';

  @override
  String get comingSoonSheetBody => 'This section is on its way in an upcoming update. Doctrip Support can help with it in the meantime.';

  @override
  String get savedHospitalsTitle => 'Saved hospitals';

  @override
  String get savedHospitalsEmpty => 'Tap the heart on a hospital to keep it here.';

  @override
  String mobileValue(String mobile) {
    return '+91 $mobile';
  }

  @override
  String get enterNameAndValidEmail => 'Enter your name and a valid email address.';

  @override
  String get popularHeartBypass => 'Heart bypass surgery';

  @override
  String get popularIvf => 'IVF treatment';

  @override
  String get popularHospitalsKochi => 'Hospitals in Kochi';

  @override
  String get popularAyurveda => 'Ayurveda wellness packages';

  @override
  String get languagesSpokenHeading => 'Languages spoken';

  @override
  String stepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get consultationLabel => 'Consultation';

  @override
  String featureComingSoonTitle(String label) {
    return '$label is coming soon';
  }

  @override
  String featureComingSoonBody(String label) {
    return '$label is part of our next release. The screen is designed and on its way — you’ll find it here in an upcoming update.';
  }

  @override
  String get discardBookingTitle => 'Discard this booking?';

  @override
  String get discardBookingBody =>
      'Nothing has been sent to the hospital yet, so there is nothing to cancel. Your treatment, doctor and slot choices are dropped.';

  @override
  String get discardIt => 'Discard it';

  @override
  String get keepEditing => 'Keep editing';
}
