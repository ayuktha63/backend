// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonContinue => 'जारी रखें';

  @override
  String get commonSave => 'बदलाव सहेजें';

  @override
  String get commonSaved => 'सहेजा गया';

  @override
  String get commonTryAgain => 'फिर से प्रयास करें';

  @override
  String get commonLoading => 'लोड हो रहा है';

  @override
  String get commonGotIt => 'समझ गया';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonChange => 'बदलें';

  @override
  String get commonEdit => 'संपादित करें';

  @override
  String commonRemove(String item) {
    return '$item हटाएं';
  }

  @override
  String get commonBack => 'वापस';

  @override
  String get commonSearch => 'खोजें';

  @override
  String get commonFilters => 'फ़िल्टर';

  @override
  String get commonClearAll => 'सभी हटाएं';

  @override
  String get commonClearFilters => 'फ़िल्टर हटाएं';

  @override
  String commonShowResults(int count) {
    return '$count परिणाम दिखाएं';
  }

  @override
  String get commonFrom => 'से';

  @override
  String get commonNotProvided => 'उपलब्ध नहीं';

  @override
  String get commonDash => '—';

  @override
  String get tabHome => 'होम';

  @override
  String get tabBookings => 'बुकिंग';

  @override
  String get tabMessages => 'संदेश';

  @override
  String get tabSupport => 'सहायता';

  @override
  String get tabProfile => 'प्रोफ़ाइल';

  @override
  String get greetingMorning => 'सुप्रभात';

  @override
  String get greetingAfternoon => 'नमस्कार';

  @override
  String get greetingEvening => 'शुभ संध्या';

  @override
  String get welcomeGuest => 'Doctrip में आपका स्वागत है';

  @override
  String get notifications => 'सूचनाएं';

  @override
  String get searchPlaceholderHome => 'उपचार, अस्पताल या डॉक्टर';

  @override
  String get searchBadge => 'खोजें';

  @override
  String get guestBannerText => 'आप अतिथि के रूप में देख रहे हैं। बुक करने और भुगतान करने के लिए लॉग इन करें।';

  @override
  String get logIn => 'लॉग इन करें';

  @override
  String get heroOverline => 'केरल के मान्यता प्राप्त अस्पताल';

  @override
  String get heroTitle => 'विशेषज्ञ देखभाल, आपके अनुसार नियोजित';

  @override
  String get heroBody => 'किसी नामित चिकित्सक के साथ स्लॉट सुरक्षित रखें। पुष्टि होने पर ही भुगतान करें।';

  @override
  String get findTreatment => 'उपचार खोजें';

  @override
  String get getStarted => 'शुरू करें';

  @override
  String get recoverInKerala => 'केरल में स्वास्थ्य लाभ करें';

  @override
  String get wellnessTourism => 'स्वास्थ्य लाभ और पर्यटन';

  @override
  String get keralaCaptionTitle => 'जहाँ हवा स्वच्छ है, वहाँ स्वस्थ हों';

  @override
  String get keralaCaptionBody => 'आयुर्वेद, फिजियोथेरेपी और शांत स्वास्थ्य लाभ प्रवास।';

  @override
  String get photoCreditsHome => 'फ़ोटो: Shixart1985 (CC BY 2.0), Musheer1999 (CC BY-SA 4.0), विकिमीडिया कॉमन्स के माध्यम से।';

  @override
  String deskSheetTitle(String label) {
    return '$label हमारे यात्रा डेस्क द्वारा संभाला जाता है';
  }

  @override
  String get deskSheetBody =>
      'आपकी अपॉइंटमेंट की पुष्टि होने के बाद यात्रा, ठहरने और वीज़ा की व्यवस्था Doctrip समन्वयक द्वारा की जाती है। ये अभी ऐप में बुक नहीं की जातीं।';

  @override
  String get messageTravelDesk => 'यात्रा डेस्क को संदेश भेजें';

  @override
  String get quickActionFindTreatment => 'उपचार खोजें';

  @override
  String get quickActionFindHospital => 'अस्पताल खोजें';

  @override
  String get quickActionFindDoctor => 'डॉक्टर खोजें';

  @override
  String get quickActionCompareHospitals => 'अस्पतालों की तुलना करें';

  @override
  String get quickActionBookConsultation => 'परामर्श बुक करें';

  @override
  String get quickActionTravelStay => 'यात्रा और ठहराव';

  @override
  String get quickActionVisaAssistance => 'वीज़ा सहायता';

  @override
  String get quickActionWellnessTourism => 'स्वास्थ्य लाभ और पर्यटन';

  @override
  String get soonBadge => 'जल्द ही';

  @override
  String get trustAccredited => 'NABH और JCI';

  @override
  String get trustAccreditedSub => 'मान्यता प्राप्त भागीदार';

  @override
  String get trustFixedPrices => 'निश्चित मूल्य';

  @override
  String get trustFixedPricesSub => 'ठहरना शामिल';

  @override
  String get trustDesk => '24/7 डेस्क';

  @override
  String get trustDeskSub => 'अंतरराष्ट्रीय रोगियों के लिए';

  @override
  String get notificationsTitle => 'सूचनाएं';

  @override
  String get markAllRead => 'सभी पढ़ी हुई चिह्नित करें';

  @override
  String get notificationsEmptyTitle => 'आप पूरी तरह अपडेट हैं';

  @override
  String get notificationsEmptyMessage => 'बुकिंग अपडेट और डेस्क के जवाब यहां दिखाई देंगे।';

  @override
  String get today => 'आज';

  @override
  String get yesterday => 'कल';

  @override
  String get searchPlaceholder => 'उपचार, अस्पताल, डॉक्टर खोजें...';

  @override
  String get recentSearches => 'हाल की खोजें';

  @override
  String get popularSearches => 'लोकप्रिय खोजें';

  @override
  String noSearchMatches(String query) {
    return '“$query” से कोई मेल नहीं मिला। किसी उपचार, अस्पताल या शहर का नाम आज़माएं।';
  }

  @override
  String get groupTreatments => 'उपचार';

  @override
  String get groupHospitals => 'अस्पताल';

  @override
  String get groupDoctors => 'डॉक्टर';

  @override
  String get showLess => 'कम दिखाएं';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get hospitalsTitle => 'अस्पताल';

  @override
  String hospitalsLocation(int count) {
    return 'कोच्चि, केरल · $count परिणाम';
  }

  @override
  String get filtersTitle => 'फ़िल्टर';

  @override
  String get rating => 'रेटिंग';

  @override
  String get anyRating => 'कोई भी रेटिंग';

  @override
  String get accreditation => 'मान्यता';

  @override
  String get removeFromSaved => 'सहेजे गए से हटाएं';

  @override
  String get saveHospital => 'अस्पताल सहेजें';

  @override
  String get noHospitalsMatch => 'कोई अस्पताल मेल नहीं खाता';

  @override
  String get noHospitalsMatchMessage => 'कम रेटिंग आज़माएं या मान्यता फ़िल्टर हटाएं।';

  @override
  String get showingOnlyMatch => 'कोच्चि में एकमात्र मिलान दिखाया जा रहा है';

  @override
  String showingAllHospitals(int count) {
    return 'कोच्चि के सभी $count अस्पताल दिखाए जा रहे हैं';
  }

  @override
  String ratingReviews(int count) {
    return '($count समीक्षाएं)';
  }

  @override
  String get hospitalTitle => 'अस्पताल';

  @override
  String get hospitalNotFound => 'अस्पताल नहीं मिला';

  @override
  String get mayHaveBeenRemoved => 'इसे हटा दिया गया होगा।';

  @override
  String get tabOverview => 'अवलोकन';

  @override
  String get tabDoctors => 'डॉक्टर';

  @override
  String get tabTreatments => 'उपचार';

  @override
  String get tabFacilities => 'सुविधाएं';

  @override
  String get tabReviews => 'समीक्षाएं';

  @override
  String get aboutHospital => 'अस्पताल के बारे में';

  @override
  String get readMore => 'और पढ़ें';

  @override
  String get readLess => 'कम पढ़ें';

  @override
  String get estimatedTreatmentCost => 'अनुमानित उपचार लागत';

  @override
  String get includingStayCharges => 'ठहरने और अन्य शुल्क सहित';

  @override
  String get findADoctor => 'डॉक्टर खोजें';

  @override
  String get getDirections => 'दिशा-निर्देश प्राप्त करें';

  @override
  String languagesSpoken(String languages) {
    return 'बोली जाने वाली भाषाएं: $languages';
  }

  @override
  String get facilitiesEmpty => 'इस अस्पताल की सुविधा जानकारी अभी सूचीबद्ध नहीं है।';

  @override
  String reviewsRating(String rating) {
    return '$rating रेटिंग';
  }

  @override
  String get reviewsEmpty => 'व्यक्तिगत समीक्षाएं अभी प्रकाशित नहीं हुई हैं।';

  @override
  String get couldntOpenMaps => 'इस डिवाइस पर मैप्स नहीं खुल सका';

  @override
  String get doctorProfileTitle => 'डॉक्टर प्रोफ़ाइल';

  @override
  String get doctorNotFound => 'डॉक्टर नहीं मिला';

  @override
  String get share => 'साझा करें';

  @override
  String get doctorDetailsCopied => 'डॉक्टर का विवरण साझा करने के लिए कॉपी किया गया';

  @override
  String get aboutDoctor => 'डॉक्टर के बारे में';

  @override
  String get specialty => 'विशेषज्ञता';

  @override
  String get consultationFee => 'परामर्श शुल्क';

  @override
  String get freeFirstOpinion => 'पहली चिकित्सा राय समीक्षा निःशुल्क';

  @override
  String get bookConsultation => 'परामर्श बुक करें';

  @override
  String get findTreatmentTitle => 'उपचार खोजें';

  @override
  String get whatCareNeeded => 'आपको किस देखभाल की आवश्यकता है?';

  @override
  String get browseBySpecialtySub => 'विशेषज्ञता के अनुसार ब्राउज़ करें या एक पैकेज चुनें। इसके बाद आप चिकित्सक और स्लॉट चुनते हैं।';

  @override
  String get searchSpecialtiesTreatments => 'विशेषज्ञता और उपचार खोजें';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get couldNotLoadTreatments => 'उपचार लोड नहीं हो सके';

  @override
  String get browseBySpecialty => 'विशेषज्ञता के अनुसार ब्राउज़ करें';

  @override
  String specialtiesCount(int count) {
    return '$count विशेषज्ञताएं';
  }

  @override
  String specialtiesOfTotal(int shown, int total) {
    return '$total में से $shown';
  }

  @override
  String get noSpecialtyMatches => 'कोई विशेषज्ञता मेल नहीं खाती।';

  @override
  String get allSpecialties => 'सभी विशेषज्ञताएं';

  @override
  String get allSpecialtiesBody =>
      'ये नौ विशेषज्ञताएं आज हमारे साझेदार अस्पतालों के हर विभाग को कवर करती हैं। जैसे-जैसे अस्पताल विभाग जोड़ेंगे, नई विशेषज्ञताएं यहां दिखेंगी।';

  @override
  String get treatmentPackages => 'उपचार पैकेज';

  @override
  String get fixedPriceStayIncluded => 'निश्चित मूल्य · ठहरना शामिल';

  @override
  String noTreatmentMatches(String query) {
    return '“$query” से कुछ मेल नहीं खाता। कार्डियोलॉजी जैसी विशेषज्ञता या उपचार का नाम आज़माएं।';
  }

  @override
  String get photoCreditsTreatments =>
      'फ़ोटो: Richard Balikian MD (CC BY 4.0), Hilahalumit (CC BY-SA 4.0), Rhoda Baer / NCI (सार्वजनिक डोमेन), विकिमीडिया कॉमन्स के माध्यम से।';

  @override
  String get myBookings => 'मेरी बुकिंग';

  @override
  String get tabUpcoming => 'आगामी';

  @override
  String get tabCompleted => 'पूर्ण';

  @override
  String get tabCancelled => 'रद्द';

  @override
  String get couldNotLoadBookings => 'बुकिंग लोड नहीं हो सकीं';

  @override
  String get logInToSeeBookings => 'अपनी बुकिंग देखने के लिए लॉग इन करें';

  @override
  String get bookingsLinkedToAccount => 'बुकिंग आपके खाते से जुड़ी होती हैं ताकि अस्पताल आपसे संपर्क कर सके।';

  @override
  String get nothingHereYet => 'अभी यहां कुछ नहीं है';

  @override
  String get noBookingsInList => 'आपने इस सूची में कोई बुकिंग नहीं की है।';

  @override
  String get exploreTreatments => 'उपचार देखें';

  @override
  String get confirmAppointment => 'अपॉइंटमेंट की पुष्टि करें';

  @override
  String get statusConfirmed => 'पुष्टि हो गई';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get statusEscalated => 'अपग्रेड किया गया';

  @override
  String get statusReadyToConfirm => 'पुष्टि के लिए तैयार';

  @override
  String get statusDoctorSecured => 'डॉक्टर सुनिश्चित';

  @override
  String get statusInCoordination => 'समन्वय में';

  @override
  String get statusRequested => 'अनुरोधित';

  @override
  String get bookingDetailTitle => 'बुकिंग विवरण';

  @override
  String get bookingNotFound => 'बुकिंग नहीं मिली';

  @override
  String get bookingNotFoundMessage => 'इसे हटा दिया गया होगा। आपकी वर्तमान बुकिंग \'बुकिंग\' में सूचीबद्ध हैं।';

  @override
  String get goToBookings => 'बुकिंग पर जाएं';

  @override
  String get sectionTreatment => 'उपचार';

  @override
  String get sectionHospital => 'अस्पताल';

  @override
  String get sectionDoctor => 'डॉक्टर';

  @override
  String get sectionSchedule => 'समय-निर्धारण';

  @override
  String get sectionPatient => 'रोगी';

  @override
  String consultationOf(String department) {
    return '$department परामर्श';
  }

  @override
  String ageValue(String age) {
    return 'आयु $age';
  }

  @override
  String get countryNotGiven => 'देश नहीं दिया गया';

  @override
  String get confirmedBannerTitle => 'पुष्टि हो गई';

  @override
  String get confirmedBannerBody => 'अपनी रिपोर्ट और पासपोर्ट साथ लाएं। अस्पताल डेस्क एक दिन पहले आपको फोन करेगा।';

  @override
  String get viewStatusLog => 'स्थिति और समन्वय लॉग देखें';

  @override
  String get bookingStatusTitle => 'बुकिंग स्थिति';

  @override
  String get bookingReference => 'बुकिंग संदर्भ';

  @override
  String get statusUpdates => 'स्थिति अपडेट';

  @override
  String get noUpdatesYet => 'अभी तक कोई अपडेट नहीं — जल्द ही फिर देखें।';

  @override
  String get noteSlaBreached => 'नोट';

  @override
  String get noteSlaBreachedValue => 'सामान्य से अधिक समय लग रहा है — एक समन्वयक को सूचित किया गया है।';

  @override
  String get appointmentCancelledTitle => 'अपॉइंटमेंट रद्द की गई';

  @override
  String get appointmentCancelledBody => 'यह अनुरोध रद्द कर दिया गया था।';

  @override
  String get escalatedTitle => 'हमारी टीम को अपग्रेड किया गया';

  @override
  String get escalatedBody => 'स्वचालित रूप से कोई चिकित्सक नहीं मिल सका। अब एक Doctrip समन्वयक इस अनुरोध को संभाल रहा है।';

  @override
  String get cancelBookingRequest => 'बुकिंग अनुरोध रद्द करें';

  @override
  String get viewBooking => 'बुकिंग देखें';

  @override
  String get startNewBooking => 'नई बुकिंग शुरू करें';

  @override
  String get couldNotConfirmAppointment => 'यह अपॉइंटमेंट पुष्ट नहीं की जा सकी। फिर से प्रयास करें।';

  @override
  String get cancelThisAppointment => 'इस अपॉइंटमेंट को रद्द करें?';

  @override
  String cancelThisAppointmentBody(String hospital) {
    return '$hospital आपका अनुरोध रद्द कर देगा। यह पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get cancelAppointment => 'अपॉइंटमेंट रद्द करें';

  @override
  String get keepAppointment => 'अपॉइंटमेंट रखें';

  @override
  String get chooseADoctor => 'एक डॉक्टर चुनें';

  @override
  String stepOfN(int step, int total, String context) {
    return 'चरण $step / $total · $context';
  }

  @override
  String bookingAtHospital(String hospital) {
    return '$hospital में बुकिंग';
  }

  @override
  String get anySpecialtyConsultation => 'कोई भी विशेषज्ञता · परामर्श';

  @override
  String departmentConsultation(String department) {
    return '$department · परामर्श';
  }

  @override
  String get onlyMatchingConsultants => 'केवल वे चिकित्सक सूचीबद्ध हैं जो इस विभाग के मामले लेते हैं। उपलब्ध स्लॉट देखने के लिए एक चुनें।';

  @override
  String allWithCount(int count) {
    return 'सभी ($count)';
  }

  @override
  String consultantsInDepartment(int count, String department) {
    return '$department में $count';
  }

  @override
  String consultantsCount(int count) {
    return '$count चिकित्सक';
  }

  @override
  String get sortTopRated => 'शीर्ष रेटेड';

  @override
  String get sortMostExperienced => 'सबसे अनुभवी';

  @override
  String noConsultantsInSpecialty(String department) {
    return '$department में अभी कोई चिकित्सक नहीं';
  }

  @override
  String get thisSpecialty => 'इस विशेषज्ञता';

  @override
  String noConsultantsListedMessage(String hospital) {
    return '$hospital ने इस विशेषज्ञता के लिए किसी को सूचीबद्ध नहीं किया है। खोज व्यापक करें या दूसरा अस्पताल चुनें।';
  }

  @override
  String get showAllDepartments => 'सभी विभाग दिखाएं';

  @override
  String nextPickSlot(String doctor) {
    return 'अब $doctor की सूची से एक स्लॉट चुनें।';
  }

  @override
  String get selectConsultantToContinue => 'जारी रखने के लिए एक चिकित्सक चुनें।';

  @override
  String get pickATime => 'समय चुनें';

  @override
  String get consultantToBeAssigned => 'चिकित्सक नियुक्त किया जाना है';

  @override
  String get couldNotLoadSlots => 'स्लॉट लोड नहीं हो सके';

  @override
  String get noOpenSlots => 'अभी कोई खुला स्लॉट नहीं है';

  @override
  String noOpenSlotsMessage(String doctor) {
    return '$doctor ने कोई आगामी उपलब्धता प्रकाशित नहीं की है। किसी अन्य चिकित्सक को आज़माएं।';
  }

  @override
  String get thisConsultant => 'यह चिकित्सक';

  @override
  String get chooseAnotherConsultant => 'दूसरा चिकित्सक चुनें';

  @override
  String get realPublishedSlots => 'ये चिकित्सक के वास्तविक प्रकाशित स्लॉट हैं — जारी रखने के लिए एक चुनें।';

  @override
  String get consultationType => 'परामर्श प्रकार';

  @override
  String get inPerson => 'व्यक्तिगत रूप से';

  @override
  String get atHospital => 'अस्पताल में';

  @override
  String get videoConsultation => 'वीडियो परामर्श';

  @override
  String get online => 'ऑनलाइन';

  @override
  String get comingSoon => 'जल्द आ रहा है';

  @override
  String get videoComingSoonTitle => 'वीडियो परामर्श जल्द ही आ रहा है';

  @override
  String get videoComingSoonBody =>
      'वीडियो परामर्श हमारे अगले संस्करण का हिस्सा है। यह विकल्प दिखाई देता रहेगा ताकि आप जान सकें कि यह आ रहा है, लेकिन इसे अभी चुना नहीं जा सकता।';

  @override
  String get selected => 'चयनित';

  @override
  String get chooseConsultantFirst => 'पहले एक चिकित्सक चुनें।';

  @override
  String get chooseSlotToContinue => 'जारी रखने के लिए एक उपलब्ध स्लॉट चुनें।';

  @override
  String get videoNotAvailableChooseInPerson => 'वीडियो परामर्श अभी उपलब्ध नहीं है — व्यक्तिगत रूप से चुनें।';

  @override
  String get detailsAndDocuments => 'विवरण और दस्तावेज़';

  @override
  String sharedOnlyWith(String hospital) {
    return 'केवल $hospital के साथ साझा किया गया, और केवल इस बुकिंग के लिए।';
  }

  @override
  String get patientDetails => 'रोगी विवरण';

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get asPrintedOnPassport => 'पासपोर्ट पर छपे अनुसार';

  @override
  String get age => 'आयु';

  @override
  String get gender => 'लिंग';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderFemale => 'महिला';

  @override
  String get genderOther => 'अन्य';

  @override
  String get countryOfResidence => 'निवास का देश';

  @override
  String get passportNumber => 'पासपोर्ट नंबर';

  @override
  String get additionalDetails => 'अतिरिक्त विवरण';

  @override
  String get additionalDetailsHint => 'लक्षण, पिछला उपचार, गतिशीलता संबंधी आवश्यकताएं — जो भी चिकित्सक को पहले पढ़ना चाहिए।';

  @override
  String get additionalDetailsPlaceholder => '14 महीनों से बढ़ता दर्द। एक साथी के साथ यात्रा कर रहे हैं।';

  @override
  String get documents => 'दस्तावेज़';

  @override
  String fileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count फ़ाइलें', one: '1 फ़ाइल');
    return '$_temp0';
  }

  @override
  String get uploadAReport => 'रिपोर्ट अपलोड करें';

  @override
  String get uploadReportDialogTitle => 'रिपोर्ट अपलोड करें';

  @override
  String fileSizeOverLimit(String files, String isAre) {
    return '$files 10 MB से $isAre बड़ी हैं';
  }

  @override
  String couldntOpenFiles(String reason) {
    return 'फ़ाइलें नहीं खोली जा सकीं: $reason';
  }

  @override
  String get uploadHint => 'प्रत्येक 10 MB तक PDF, JPG या PNG। स्कैन और रिपोर्ट चिकित्सक को तेज़ी से जवाब देने में मदद करती हैं।';

  @override
  String get continueToReview => 'समीक्षा के लिए जारी रखें';

  @override
  String get bookingSummary => 'बुकिंग सारांश';

  @override
  String get priceDetails => 'मूल्य विवरण';

  @override
  String get subtotal => 'उप-योग';

  @override
  String get taxesAndFees => 'कर और प्लेटफ़ॉर्म शुल्क';

  @override
  String get totalAmount => 'कुल राशि';

  @override
  String get ageAndGender => 'आयु और लिंग';

  @override
  String get country => 'देश';

  @override
  String get passport => 'पासपोर्ट';

  @override
  String get notesEmpty => 'कुछ भी नहीं जोड़ा गया।';

  @override
  String get noReportsAttached => 'कोई रिपोर्ट संलग्न नहीं है।';

  @override
  String get nothingChargedYetNote =>
      'अभी कुछ भी शुल्क नहीं लिया गया है। हम पहले यह अनुरोध अस्पताल को भेजते हैं — अपॉइंटमेंट दिन की पुष्टि होने पर ही आप भुगतान अंतिम करते हैं।';

  @override
  String get confirmDetailsCorrect => 'मैं पुष्टि करता/करती हूं कि उपरोक्त विवरण सही हैं।';

  @override
  String get noCardChargedNow => 'अभी कोई कार्ड शुल्क नहीं लिया जाता — अस्पताल की पुष्टि होने पर ही आप भुगतान करते हैं।';

  @override
  String get tickConfirmationAbove => 'यह अनुरोध भेजने के लिए ऊपर पुष्टि पर टिक करें।';

  @override
  String get confirmBooking => 'बुकिंग की पुष्टि करें';

  @override
  String get tickConfirmationToSend => 'यह अनुरोध भेजने के लिए पुष्टि पर टिक करें।';

  @override
  String get chooseSlotBeforeSending => 'अनुरोध भेजने से पहले एक स्लॉट चुनें।';

  @override
  String get createYourAccount => 'अपना खाता बनाएं';

  @override
  String get welcomeBack => 'वापसी पर स्वागत है';

  @override
  String get oneAccountSubtitle => 'ऐप और वेबसाइट के लिए एक खाता';

  @override
  String get logInToContinueSubtitle => 'अपनी देखभाल यात्रा जारी रखने के लिए लॉग इन करें';

  @override
  String bookingNeedsAccount(String detail) {
    return 'बुकिंग के लिए एक खाता आवश्यक है ताकि अस्पताल आपका स्लॉट सुरक्षित रख सके और आपकी रिपोर्ट प्राप्त कर सके। $detail';
  }

  @override
  String doctorSlotSaved(String doctor, String when) {
    return '$doctor की $when की अपॉइंटमेंट सहेजी गई है।';
  }

  @override
  String get choicesAreSaved => 'आपकी पसंद सहेजी गई है।';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signUp => 'साइन अप';

  @override
  String get orContinueWith => 'या इसके साथ जारी रखें';

  @override
  String get continueAsGuest => 'अतिथि के रूप में जारी रखें';

  @override
  String get google => 'Google';

  @override
  String get apple => 'Apple';

  @override
  String get googleUnavailable => 'इस बिल्ड में Google साइन-इन उपलब्ध नहीं है';

  @override
  String get appleUnavailable => 'इस बिल्ड में Apple के साथ साइन इन उपलब्ध नहीं है';

  @override
  String get emailOrMobile => 'ईमेल या मोबाइल';

  @override
  String get emailOrMobilePlaceholder => 'you@example.com';

  @override
  String get password => 'पासवर्ड';

  @override
  String get yourPasswordPlaceholder => 'आपका पासवर्ड';

  @override
  String get showOrHidePassword => 'पासवर्ड दिखाएं या छिपाएं';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get logInWithOtp => 'वन-टाइम कोड से लॉग इन करें';

  @override
  String get resetPasswordTitle => 'अपना पासवर्ड रीसेट करें';

  @override
  String get resetPasswordBody =>
      'हम आपके ईमेल या मोबाइल पर एक वन-टाइम कोड भेजेंगे। लॉग इन करने के बाद, आप प्रोफ़ाइल से नया पासवर्ड सेट कर सकते हैं।';

  @override
  String get sendMeACode => 'मुझे कोड भेजें';

  @override
  String get email => 'ईमेल';

  @override
  String get mobile => 'मोबाइल';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get agreeToTerms => 'मैं सहमत हूं ';

  @override
  String get termsOfService => 'सेवा की शर्तें';

  @override
  String get and => 'और';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get pwStrengthWeak => 'कमज़ोर';

  @override
  String get pwStrengthFair => 'ठीक';

  @override
  String get pwStrengthStrong => 'मज़बूत';

  @override
  String get enterEmailOrMobileForCode => 'कोड पाने के लिए अपना ईमेल या मोबाइल दर्ज करें।';

  @override
  String get getStartedOnboarding => 'शुरू करें';

  @override
  String get alreadyHaveAccount => 'मेरे पास पहले से खाता है';

  @override
  String get onboardingLocation => 'कोच्चि · केरल, भारत';

  @override
  String get onboardingTitlePrefix => 'आपकी यात्रा ';

  @override
  String get onboardingTitleHighlight => 'विश्व स्तरीय देखभाल की ओर';

  @override
  String get onboardingBody => 'स्वास्थ्य सेवा, यात्रा, ठहराव और देखभाल — एक पुष्ट अपॉइंटमेंट के इर्द-गिर्द नियोजित।';

  @override
  String get badgeAccredited => 'NABH और JCI मान्यता प्राप्त';

  @override
  String get badgeNoPayment => 'पुष्टि होने तक कोई भुगतान नहीं';

  @override
  String get verifyMobile => 'अपना मोबाइल सत्यापित करें';

  @override
  String get enterLoginCode => 'अपना लॉग इन कोड दर्ज करें';

  @override
  String get codeSentTo => 'हमने 6-अंकों का कोड भेजा है ';

  @override
  String resendCodeIn(int seconds) {
    return '$seconds सेकंड में कोड फिर से भेजें';
  }

  @override
  String get resendCode => 'कोड नहीं मिला? फिर से भेजें';

  @override
  String get verifyAndContinue => 'सत्यापित करें और जारी रखें';

  @override
  String get devBuildOtpHint => 'डेव बिल्ड: OTP के लिए बैकएंड कंसोल/लॉग आउटपुट देखें।';

  @override
  String newCodeSentTo(String target) {
    return 'हमने $target पर एक नया कोड भेजा है';
  }

  @override
  String get enterSixDigitCode => 'हमारे द्वारा भेजा गया 6-अंकों का कोड दर्ज करें।';

  @override
  String get codeExpired => 'यह कोड समाप्त हो गया है। कृपया फिर से शुरू करें।';

  @override
  String get supportTitle => 'Doctrip सहायता';

  @override
  String get onlineRepliesInMinutes => 'ऑनलाइन · मिनटों में जवाब';

  @override
  String get moreOptions => 'अधिक विकल्प';

  @override
  String get conversationOptionsTitle => 'बातचीत विकल्प';

  @override
  String get conversationOptionsBody =>
      'साफ़ करने से यह डिवाइस से संदेश हटा देता है। आपकी बुकिंग से जुड़ी किसी भी चीज़ की एक प्रति आपके समन्वयक के पास रहती है।';

  @override
  String get clearConversation => 'बातचीत साफ़ करें';

  @override
  String get howCanWeHelp => 'हम आपकी कैसे मदद कर सकते हैं?';

  @override
  String get teamAvailable247 => 'हमारी टीम 24/7 उपलब्ध है';

  @override
  String get typeAMessage => 'एक संदेश लिखें...';

  @override
  String get sendMessage => 'संदेश भेजें';

  @override
  String get attachAFile => 'फ़ाइल संलग्न करें';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get guest => 'अतिथि';

  @override
  String get notSignedIn => 'साइन इन नहीं है';

  @override
  String get logInOrSignUp => 'लॉग इन करें या साइन अप करें';

  @override
  String get editProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get personalInformation => 'व्यक्तिगत जानकारी';

  @override
  String get medicalProfile => 'चिकित्सा प्रोफ़ाइल';

  @override
  String get savedDocuments => 'सहेजे गए दस्तावेज़';

  @override
  String get savedHospitalsAndDoctors => 'सहेजे गए अस्पताल और डॉक्टर';

  @override
  String get paymentHistory => 'भुगतान इतिहास';

  @override
  String get downloadInvoices => 'चालान डाउनलोड करें';

  @override
  String get currency => 'मुद्रा';

  @override
  String get helpCentre => 'सहायता केंद्र';

  @override
  String get contactUs => 'संपर्क करें';

  @override
  String get accountSection => 'खाता';

  @override
  String get bookingsSection => 'बुकिंग';

  @override
  String get preferencesSection => 'प्राथमिकताएं';

  @override
  String get supportSection => 'सहायता';

  @override
  String get language => 'भाषा';

  @override
  String get chooseLanguage => 'भाषा चुनें';

  @override
  String get logOut => 'लॉग आउट';

  @override
  String get deleteAccount => 'खाता हटाएं';

  @override
  String get deleteAccountTitle => 'अपना खाता हटाएं?';

  @override
  String get deleteAccountBody =>
      'आपकी प्रोफ़ाइल इस डिवाइस से हटा दी जाती है और आप साइन आउट हो जाते हैं। अस्पतालों को पहले ही भेजी गई बुकिंग उनके पास ही रहती है।';

  @override
  String get keepMyAccount => 'मेरा खाता रखें';

  @override
  String get comingSoonSheetBody => 'यह सेक्शन आगामी अपडेट में आ रहा है। तब तक Doctrip सहायता इसमें मदद कर सकती है।';

  @override
  String get savedHospitalsTitle => 'सहेजे गए अस्पताल';

  @override
  String get savedHospitalsEmpty => 'किसी अस्पताल को यहां रखने के लिए हार्ट पर टैप करें।';

  @override
  String mobileValue(String mobile) {
    return '+91 $mobile';
  }

  @override
  String get enterNameAndValidEmail => 'अपना नाम और एक मान्य ईमेल पता दर्ज करें।';

  @override
  String get popularHeartBypass => 'हृदय बाईपास सर्जरी';

  @override
  String get popularIvf => 'आईवीएफ उपचार';

  @override
  String get popularHospitalsKochi => 'कोच्चि में अस्पताल';

  @override
  String get popularAyurveda => 'आयुर्वेद वेलनेस पैकेज';

  @override
  String get languagesSpokenHeading => 'बोली जाने वाली भाषाएं';

  @override
  String stepOf(int step, int total) {
    return 'चरण $step / $total';
  }

  @override
  String get consultationLabel => 'परामर्श';

  @override
  String featureComingSoonTitle(String label) {
    return '$label जल्द ही आ रहा है';
  }

  @override
  String featureComingSoonBody(String label) {
    return '$label हमारे अगले संस्करण का हिस्सा है। यह स्क्रीन डिज़ाइन हो चुकी है और जल्द आ रही है — आपको यह यहां एक आगामी अपडेट में मिलेगी।';
  }

  @override
  String get discardBookingTitle => 'इस बुकिंग को छोड़ दें?';

  @override
  String get discardBookingBody =>
      'अभी तक अस्पताल को कुछ नहीं भेजा गया है, इसलिए रद्द करने के लिए कुछ नहीं है। आपके उपचार, डॉक्टर और स्लॉट की पसंद हटा दी जाएगी।';

  @override
  String get discardIt => 'छोड़ दें';

  @override
  String get keepEditing => 'संपादन जारी रखें';
}
