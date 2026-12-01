// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get commonContinue => 'متابعة';

  @override
  String get commonSave => 'حفظ التغييرات';

  @override
  String get commonSaved => 'تم الحفظ';

  @override
  String get commonTryAgain => 'حاول مرة أخرى';

  @override
  String get commonLoading => 'جارٍ التحميل';

  @override
  String get commonGotIt => 'حسنًا';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonChange => 'تغيير';

  @override
  String get commonEdit => 'تعديل';

  @override
  String commonRemove(String item) {
    return 'إزالة $item';
  }

  @override
  String get commonBack => 'رجوع';

  @override
  String get commonSearch => 'بحث';

  @override
  String get commonFilters => 'عوامل التصفية';

  @override
  String get commonClearAll => 'مسح الكل';

  @override
  String get commonClearFilters => 'مسح عوامل التصفية';

  @override
  String commonShowResults(int count) {
    return 'عرض $count نتيجة';
  }

  @override
  String get commonFrom => 'ابتداءً من';

  @override
  String get commonNotProvided => 'غير متوفر';

  @override
  String get commonDash => '—';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabBookings => 'الحجوزات';

  @override
  String get tabMessages => 'الرسائل';

  @override
  String get tabSupport => 'الدعم';

  @override
  String get tabProfile => 'الملف الشخصي';

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get greetingAfternoon => 'مساء الخير';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get welcomeGuest => 'مرحبًا بك في Doctrip';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get searchPlaceholderHome => 'علاج أو مستشفى أو طبيب';

  @override
  String get searchBadge => 'بحث';

  @override
  String get guestBannerText => 'أنت تتصفح كضيف. سجّل الدخول للحجز والدفع.';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get heroOverline => 'مستشفيات معتمدة في كيرالا';

  @override
  String get heroTitle => 'رعاية متخصصة، مصممة من أجلك';

  @override
  String get heroBody => 'احجز موعدًا مع استشاري محدد بالاسم. ادفع فقط بعد تأكيده.';

  @override
  String get findTreatment => 'ابحث عن علاج';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get recoverInKerala => 'تعافَ في كيرالا';

  @override
  String get wellnessTourism => 'العافية والسياحة';

  @override
  String get keralaCaptionTitle => 'تعافَ حيث الهواء نقي';

  @override
  String get keralaCaptionBody => 'الأيورفيدا والعلاج الطبيعي وإقامات تعافٍ هادئة.';

  @override
  String get photoCreditsHome => 'الصور: Shixart1985 (CC BY 2.0)، Musheer1999 (CC BY-SA 4.0)، عبر ويكيميديا كومنز.';

  @override
  String deskSheetTitle(String label) {
    return 'يتولى مكتب السفر لدينا ترتيب $label';
  }

  @override
  String get deskSheetBody => 'يتم ترتيب السفر والإقامة والتأشيرة من قبل منسق Doctrip بمجرد تأكيد موعدك. لا يمكن حجزها في التطبيق بعد.';

  @override
  String get messageTravelDesk => 'مراسلة مكتب السفر';

  @override
  String get quickActionFindTreatment => 'ابحث عن علاج';

  @override
  String get quickActionFindHospital => 'ابحث عن مستشفى';

  @override
  String get quickActionFindDoctor => 'ابحث عن طبيب';

  @override
  String get quickActionCompareHospitals => 'قارن المستشفيات';

  @override
  String get quickActionBookConsultation => 'احجز استشارة';

  @override
  String get quickActionTravelStay => 'السفر والإقامة';

  @override
  String get quickActionVisaAssistance => 'المساعدة في التأشيرة';

  @override
  String get quickActionWellnessTourism => 'العافية والسياحة';

  @override
  String get soonBadge => 'قريبًا';

  @override
  String get trustAccredited => 'NABH و JCI';

  @override
  String get trustAccreditedSub => 'شركاء معتمدون';

  @override
  String get trustFixedPrices => 'أسعار ثابتة';

  @override
  String get trustFixedPricesSub => 'شاملة الإقامة';

  @override
  String get trustDesk => 'مكتب على مدار الساعة';

  @override
  String get trustDeskSub => 'للمرضى الدوليين';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get notificationsEmptyTitle => 'لقد أنجزت كل شيء';

  @override
  String get notificationsEmptyMessage => 'ستظهر هنا تحديثات الحجز وردود المكتب.';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get searchPlaceholder => 'ابحث عن علاج أو مستشفى أو طبيب...';

  @override
  String get recentSearches => 'عمليات البحث الأخيرة';

  @override
  String get popularSearches => 'عمليات البحث الشائعة';

  @override
  String noSearchMatches(String query) {
    return 'لا توجد نتائج مطابقة لـ ”$query“. جرّب اسم علاج أو مستشفى أو مدينة.';
  }

  @override
  String get groupTreatments => 'العلاجات';

  @override
  String get groupHospitals => 'المستشفيات';

  @override
  String get groupDoctors => 'الأطباء';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get hospitalsTitle => 'المستشفيات';

  @override
  String hospitalsLocation(int count) {
    return 'كوتشي، كيرالا · $count نتيجة';
  }

  @override
  String get filtersTitle => 'عوامل التصفية';

  @override
  String get rating => 'التقييم';

  @override
  String get anyRating => 'أي تقييم';

  @override
  String get accreditation => 'الاعتماد';

  @override
  String get removeFromSaved => 'إزالة من المحفوظات';

  @override
  String get saveHospital => 'حفظ المستشفى';

  @override
  String get noHospitalsMatch => 'لا توجد مستشفيات مطابقة';

  @override
  String get noHospitalsMatchMessage => 'جرّب تقييمًا أقل أو أزل أحد فلاتر الاعتماد.';

  @override
  String get showingOnlyMatch => 'عرض النتيجة الوحيدة المطابقة في كوتشي';

  @override
  String showingAllHospitals(int count) {
    return 'عرض جميع مستشفيات كوتشي البالغ عددها $count';
  }

  @override
  String ratingReviews(int count) {
    return '($count تقييم)';
  }

  @override
  String get hospitalTitle => 'المستشفى';

  @override
  String get hospitalNotFound => 'المستشفى غير موجود';

  @override
  String get mayHaveBeenRemoved => 'ربما تمت إزالته.';

  @override
  String get tabOverview => 'نظرة عامة';

  @override
  String get tabDoctors => 'الأطباء';

  @override
  String get tabTreatments => 'العلاجات';

  @override
  String get tabFacilities => 'المرافق';

  @override
  String get tabReviews => 'التقييمات';

  @override
  String get aboutHospital => 'عن المستشفى';

  @override
  String get readMore => 'قراءة المزيد';

  @override
  String get readLess => 'قراءة أقل';

  @override
  String get estimatedTreatmentCost => 'التكلفة التقديرية للعلاج';

  @override
  String get includingStayCharges => 'شاملة الإقامة والرسوم الأخرى';

  @override
  String get findADoctor => 'ابحث عن طبيب';

  @override
  String get getDirections => 'الحصول على الاتجاهات';

  @override
  String languagesSpoken(String languages) {
    return 'اللغات المتحدثة: $languages';
  }

  @override
  String get facilitiesEmpty => 'لم يتم إدراج تفاصيل مرافق هذا المستشفى بعد.';

  @override
  String reviewsRating(String rating) {
    return 'تقييم $rating';
  }

  @override
  String get reviewsEmpty => 'لم يتم نشر تقييمات فردية بعد.';

  @override
  String get couldntOpenMaps => 'تعذر فتح الخرائط على هذا الجهاز';

  @override
  String get doctorProfileTitle => 'الملف الشخصي للطبيب';

  @override
  String get doctorNotFound => 'الطبيب غير موجود';

  @override
  String get share => 'مشاركة';

  @override
  String get doctorDetailsCopied => 'تم نسخ تفاصيل الطبيب للمشاركة';

  @override
  String get aboutDoctor => 'عن الطبيب';

  @override
  String get specialty => 'التخصص';

  @override
  String get consultationFee => 'رسوم الاستشارة';

  @override
  String get freeFirstOpinion => 'مراجعة الرأي الطبي الأول مجانية';

  @override
  String get bookConsultation => 'احجز استشارة';

  @override
  String get findTreatmentTitle => 'ابحث عن علاج';

  @override
  String get whatCareNeeded => 'ما نوع الرعاية التي تحتاجها؟';

  @override
  String get browseBySpecialtySub => 'تصفّح حسب التخصص أو اختر باقة. ستختار الاستشاري والموعد لاحقًا.';

  @override
  String get searchSpecialtiesTreatments => 'ابحث في التخصصات والعلاجات';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get couldNotLoadTreatments => 'تعذر تحميل العلاجات';

  @override
  String get browseBySpecialty => 'تصفّح حسب التخصص';

  @override
  String specialtiesCount(int count) {
    return '$count تخصص';
  }

  @override
  String specialtiesOfTotal(int shown, int total) {
    return '$shown من $total';
  }

  @override
  String get noSpecialtyMatches => 'لا يوجد تخصص مطابق.';

  @override
  String get allSpecialties => 'جميع التخصصات';

  @override
  String get allSpecialtiesBody =>
      'تغطي هذه التخصصات التسعة كل قسم تدرجه مستشفياتنا الشريكة اليوم. تظهر تخصصات جديدة هنا كلما أضافت المستشفيات أقسامًا.';

  @override
  String get treatmentPackages => 'باقات العلاج';

  @override
  String get fixedPriceStayIncluded => 'سعر ثابت · شامل الإقامة';

  @override
  String noTreatmentMatches(String query) {
    return 'لا شيء يطابق ”$query“. جرّب تخصصًا مثل أمراض القلب، أو اسم علاج.';
  }

  @override
  String get photoCreditsTreatments =>
      'الصور: Richard Balikian MD (CC BY 4.0)، Hilahalumit (CC BY-SA 4.0)، Rhoda Baer / NCI (ملكية عامة)، عبر ويكيميديا كومنز.';

  @override
  String get myBookings => 'حجوزاتي';

  @override
  String get tabUpcoming => 'القادمة';

  @override
  String get tabCompleted => 'المكتملة';

  @override
  String get tabCancelled => 'الملغاة';

  @override
  String get couldNotLoadBookings => 'تعذر تحميل الحجوزات';

  @override
  String get logInToSeeBookings => 'سجّل الدخول لعرض حجوزاتك';

  @override
  String get bookingsLinkedToAccount => 'ترتبط الحجوزات بحسابك حتى يتمكن المستشفى من التواصل معك.';

  @override
  String get nothingHereYet => 'لا يوجد شيء هنا بعد';

  @override
  String get noBookingsInList => 'لم تقم بأي حجوزات في هذه القائمة.';

  @override
  String get exploreTreatments => 'استكشف العلاجات';

  @override
  String get confirmAppointment => 'تأكيد الموعد';

  @override
  String get statusConfirmed => 'مؤكد';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get statusEscalated => 'تمت الإحالة';

  @override
  String get statusReadyToConfirm => 'جاهز للتأكيد';

  @override
  String get statusDoctorSecured => 'تم تأمين الطبيب';

  @override
  String get statusInCoordination => 'قيد التنسيق';

  @override
  String get statusRequested => 'تم الطلب';

  @override
  String get bookingDetailTitle => 'تفاصيل الحجز';

  @override
  String get bookingNotFound => 'الحجز غير موجود';

  @override
  String get bookingNotFoundMessage => 'ربما تمت إزالته. حجوزاتك الحالية مدرجة ضمن الحجوزات.';

  @override
  String get goToBookings => 'الذهاب إلى الحجوزات';

  @override
  String get sectionTreatment => 'العلاج';

  @override
  String get sectionHospital => 'المستشفى';

  @override
  String get sectionDoctor => 'الطبيب';

  @override
  String get sectionSchedule => 'الموعد';

  @override
  String get sectionPatient => 'المريض';

  @override
  String consultationOf(String department) {
    return 'استشارة $department';
  }

  @override
  String ageValue(String age) {
    return 'العمر $age';
  }

  @override
  String get countryNotGiven => 'لم يُذكر البلد';

  @override
  String get confirmedBannerTitle => 'مؤكد';

  @override
  String get confirmedBannerBody => 'أحضر تقاريرك وجواز سفرك. سيتصل بك مكتب المستشفى قبل يوم واحد.';

  @override
  String get viewStatusLog => 'عرض الحالة وسجل التنسيق';

  @override
  String get bookingStatusTitle => 'حالة الحجز';

  @override
  String get bookingReference => 'الرقم المرجعي للحجز';

  @override
  String get statusUpdates => 'تحديثات الحالة';

  @override
  String get noUpdatesYet => 'لا توجد تحديثات بعد — تحقق مرة أخرى قريبًا.';

  @override
  String get noteSlaBreached => 'ملاحظة';

  @override
  String get noteSlaBreachedValue => 'يستغرق وقتًا أطول من المعتاد — تم إخطار أحد المنسقين.';

  @override
  String get appointmentCancelledTitle => 'تم إلغاء الموعد';

  @override
  String get appointmentCancelledBody => 'تم إلغاء هذا الطلب.';

  @override
  String get escalatedTitle => 'تمت الإحالة إلى فريقنا';

  @override
  String get escalatedBody => 'تعذر إيجاد استشاري تلقائيًا. يتولى الآن منسق من Doctrip معالجة هذا الطلب.';

  @override
  String get cancelBookingRequest => 'إلغاء طلب الحجز';

  @override
  String get viewBooking => 'عرض الحجز';

  @override
  String get startNewBooking => 'بدء حجز جديد';

  @override
  String get couldNotConfirmAppointment => 'تعذر تأكيد هذا الموعد. حاول مرة أخرى.';

  @override
  String get cancelThisAppointment => 'هل تريد إلغاء هذا الموعد؟';

  @override
  String cancelThisAppointmentBody(String hospital) {
    return 'سيقوم $hospital بإلغاء طلبك. لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get cancelAppointment => 'إلغاء الموعد';

  @override
  String get keepAppointment => 'الإبقاء على الموعد';

  @override
  String get chooseADoctor => 'اختر طبيبًا';

  @override
  String stepOfN(int step, int total, String context) {
    return 'الخطوة $step من $total · $context';
  }

  @override
  String bookingAtHospital(String hospital) {
    return 'الحجز في $hospital';
  }

  @override
  String get anySpecialtyConsultation => 'أي تخصص · استشارة';

  @override
  String departmentConsultation(String department) {
    return '$department · استشارة';
  }

  @override
  String get onlyMatchingConsultants => 'يُدرج فقط الاستشاريون الذين يتعاملون مع حالات هذا القسم. اختر أحدهم لعرض مواعيده المتاحة.';

  @override
  String allWithCount(int count) {
    return 'الكل ($count)';
  }

  @override
  String consultantsInDepartment(int count, String department) {
    return '$count في $department';
  }

  @override
  String consultantsCount(int count) {
    return '$count استشاري';
  }

  @override
  String get sortTopRated => 'الأعلى تقييمًا';

  @override
  String get sortMostExperienced => 'الأكثر خبرة';

  @override
  String noConsultantsInSpecialty(String department) {
    return 'لا يوجد استشاريون في $department بعد';
  }

  @override
  String get thisSpecialty => 'هذا التخصص';

  @override
  String noConsultantsListedMessage(String hospital) {
    return 'لم يدرج $hospital أي أحد لهذا التخصص. وسّع نطاق البحث أو اختر مستشفى آخر.';
  }

  @override
  String get showAllDepartments => 'عرض جميع الأقسام';

  @override
  String nextPickSlot(String doctor) {
    return 'بعد ذلك، اختر موعدًا من قائمة $doctor.';
  }

  @override
  String get selectConsultantToContinue => 'اختر استشاريًا للمتابعة.';

  @override
  String get pickATime => 'اختر موعدًا';

  @override
  String get consultantToBeAssigned => 'سيتم تعيين استشاري';

  @override
  String get couldNotLoadSlots => 'تعذر تحميل المواعيد';

  @override
  String get noOpenSlots => 'لا توجد مواعيد متاحة حاليًا';

  @override
  String noOpenSlotsMessage(String doctor) {
    return 'لم ينشر $doctor أي أوقات متاحة قادمة. جرّب استشاريًا آخر.';
  }

  @override
  String get thisConsultant => 'هذا الاستشاري';

  @override
  String get chooseAnotherConsultant => 'اختر استشاريًا آخر';

  @override
  String get realPublishedSlots => 'هذه هي المواعيد المنشورة الفعلية للاستشاري — اختر واحدًا للمتابعة.';

  @override
  String get consultationType => 'نوع الاستشارة';

  @override
  String get inPerson => 'حضوريًا';

  @override
  String get atHospital => 'في المستشفى';

  @override
  String get videoConsultation => 'استشارة عبر الفيديو';

  @override
  String get online => 'عبر الإنترنت';

  @override
  String get comingSoon => 'قريبًا';

  @override
  String get videoComingSoonTitle => 'الاستشارة عبر الفيديو قادمة قريبًا';

  @override
  String get videoComingSoonBody =>
      'استشارات الفيديو جزء من إصدارنا القادم. يبقى هذا الخيار ظاهرًا لتعلم أنه قادم، لكن لا يمكن اختياره بعد.';

  @override
  String get selected => 'المحدد';

  @override
  String get chooseConsultantFirst => 'اختر استشاريًا أولًا.';

  @override
  String get chooseSlotToContinue => 'اختر موعدًا متاحًا للمتابعة.';

  @override
  String get videoNotAvailableChooseInPerson => 'الاستشارة عبر الفيديو غير متاحة بعد — اختر الحضوري.';

  @override
  String get detailsAndDocuments => 'التفاصيل والمستندات';

  @override
  String sharedOnlyWith(String hospital) {
    return 'تتم المشاركة فقط مع $hospital، ولهذا الحجز فقط.';
  }

  @override
  String get patientDetails => 'بيانات المريض';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get asPrintedOnPassport => 'كما هو مطبوع في جواز السفر';

  @override
  String get age => 'العمر';

  @override
  String get gender => 'الجنس';

  @override
  String get genderMale => 'ذكر';

  @override
  String get genderFemale => 'أنثى';

  @override
  String get genderOther => 'آخر';

  @override
  String get countryOfResidence => 'بلد الإقامة';

  @override
  String get passportNumber => 'رقم جواز السفر';

  @override
  String get additionalDetails => 'تفاصيل إضافية';

  @override
  String get additionalDetailsHint => 'الأعراض، العلاجات السابقة، احتياجات الحركة — أي شيء يجب أن يقرأه الاستشاري أولًا.';

  @override
  String get additionalDetailsPlaceholder => 'ألم متزايد منذ 14 شهرًا. يسافر برفقة شخص واحد.';

  @override
  String get documents => 'المستندات';

  @override
  String fileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count ملفات', one: 'ملف واحد');
    return '$_temp0';
  }

  @override
  String get uploadAReport => 'تحميل تقرير';

  @override
  String get uploadReportDialogTitle => 'تحميل تقرير';

  @override
  String fileSizeOverLimit(String files, String isAre) {
    return '$files أكبر من 10 ميجابايت';
  }

  @override
  String couldntOpenFiles(String reason) {
    return 'تعذر فتح الملفات: $reason';
  }

  @override
  String get uploadHint => 'PDF أو JPG أو PNG حتى 10 ميجابايت لكل ملف. تساعد الفحوصات والتقارير الاستشاري على الرد بشكل أسرع.';

  @override
  String get continueToReview => 'المتابعة إلى المراجعة';

  @override
  String get bookingSummary => 'ملخص الحجز';

  @override
  String get priceDetails => 'تفاصيل السعر';

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String get taxesAndFees => 'الضرائب ورسوم المنصة';

  @override
  String get totalAmount => 'المبلغ الإجمالي';

  @override
  String get ageAndGender => 'العمر والجنس';

  @override
  String get country => 'البلد';

  @override
  String get passport => 'جواز السفر';

  @override
  String get notesEmpty => 'لم تتم إضافة شيء.';

  @override
  String get noReportsAttached => 'لا توجد تقارير مرفقة.';

  @override
  String get nothingChargedYetNote =>
      'لم يتم خصم أي مبلغ بعد. نرسل هذا الطلب إلى المستشفى أولًا — تقوم بإتمام الدفع فقط بعد تأكيد يوم الموعد.';

  @override
  String get confirmDetailsCorrect => 'أؤكد أن التفاصيل أعلاه صحيحة.';

  @override
  String get noCardChargedNow => 'لن يتم خصم أي مبلغ من البطاقة الآن — تدفع فقط بعد تأكيد المستشفى.';

  @override
  String get tickConfirmationAbove => 'ضع علامة على التأكيد أعلاه لإرسال هذا الطلب.';

  @override
  String get confirmBooking => 'تأكيد الحجز';

  @override
  String get tickConfirmationToSend => 'ضع علامة على التأكيد لإرسال هذا الطلب.';

  @override
  String get chooseSlotBeforeSending => 'اختر موعدًا قبل إرسال الطلب.';

  @override
  String get createYourAccount => 'أنشئ حسابك';

  @override
  String get welcomeBack => 'مرحبًا بعودتك';

  @override
  String get oneAccountSubtitle => 'حساب واحد للتطبيق والموقع الإلكتروني';

  @override
  String get logInToContinueSubtitle => 'سجّل الدخول لمتابعة رحلة رعايتك';

  @override
  String bookingNeedsAccount(String detail) {
    return 'يحتاج الحجز إلى حساب حتى يتمكن المستشفى من حجز موعدك واستلام تقاريرك. $detail';
  }

  @override
  String doctorSlotSaved(String doctor, String when) {
    return 'تم حفظ $doctor في $when.';
  }

  @override
  String get choicesAreSaved => 'تم حفظ اختياراتك.';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get orContinueWith => 'أو تابع باستخدام';

  @override
  String get continueAsGuest => 'المتابعة كضيف';

  @override
  String get google => 'Google';

  @override
  String get apple => 'Apple';

  @override
  String get googleUnavailable => 'تسجيل الدخول عبر Google غير متاح في هذا الإصدار';

  @override
  String get appleUnavailable => 'تسجيل الدخول عبر Apple غير متاح في هذا الإصدار';

  @override
  String get emailOrMobile => 'البريد الإلكتروني أو رقم الجوال';

  @override
  String get emailOrMobilePlaceholder => 'you@example.com';

  @override
  String get password => 'كلمة المرور';

  @override
  String get yourPasswordPlaceholder => 'كلمة المرور الخاصة بك';

  @override
  String get showOrHidePassword => 'إظهار أو إخفاء كلمة المرور';

  @override
  String get forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get logInWithOtp => 'تسجيل الدخول برمز لمرة واحدة';

  @override
  String get resetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get resetPasswordBody =>
      'سنرسل رمزًا لمرة واحدة إلى بريدك الإلكتروني أو جوالك. بمجرد الدخول، يمكنك تعيين كلمة مرور جديدة من الملف الشخصي.';

  @override
  String get sendMeACode => 'أرسل لي رمزًا';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get mobile => 'رقم الجوال';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get agreeToTerms => 'أوافق على ';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get and => 'و';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get pwStrengthWeak => 'ضعيفة';

  @override
  String get pwStrengthFair => 'متوسطة';

  @override
  String get pwStrengthStrong => 'قوية';

  @override
  String get enterEmailOrMobileForCode => 'أدخل بريدك الإلكتروني أو رقم جوالك للحصول على رمز.';

  @override
  String get getStartedOnboarding => 'ابدأ الآن';

  @override
  String get alreadyHaveAccount => 'لدي حساب بالفعل';

  @override
  String get onboardingLocation => 'كوتشي · كيرالا، الهند';

  @override
  String get onboardingTitlePrefix => 'رحلتك نحو ';

  @override
  String get onboardingTitleHighlight => 'رعاية عالمية المستوى';

  @override
  String get onboardingBody => 'الرعاية الصحية والسفر والإقامة والعناية — مخطط لها حول موعد واحد مؤكد.';

  @override
  String get badgeAccredited => 'معتمد من NABH و JCI';

  @override
  String get badgeNoPayment => 'لا دفع حتى التأكيد';

  @override
  String get verifyMobile => 'تحقق من رقم جوالك';

  @override
  String get enterLoginCode => 'أدخل رمز تسجيل الدخول';

  @override
  String get codeSentTo => 'أرسلنا رمزًا مكونًا من 6 أرقام إلى ';

  @override
  String resendCodeIn(int seconds) {
    return 'إعادة إرسال الرمز خلال $seconds ثانية';
  }

  @override
  String get resendCode => 'لم يصلك؟ أعد إرسال الرمز';

  @override
  String get verifyAndContinue => 'تحقق وتابع';

  @override
  String get devBuildOtpHint => 'إصدار المطورين: تحقق من وحدة تحكم/سجل الخادم للحصول على رمز التحقق.';

  @override
  String newCodeSentTo(String target) {
    return 'أرسلنا رمزًا جديدًا إلى $target';
  }

  @override
  String get enterSixDigitCode => 'أدخل الرمز المكون من 6 أرقام الذي أرسلناه إليك.';

  @override
  String get codeExpired => 'انتهت صلاحية هذا الرمز. يرجى البدء من جديد.';

  @override
  String get supportTitle => 'دعم Doctrip';

  @override
  String get onlineRepliesInMinutes => 'متصل · الردود خلال دقائق';

  @override
  String get moreOptions => 'خيارات إضافية';

  @override
  String get conversationOptionsTitle => 'خيارات المحادثة';

  @override
  String get conversationOptionsBody => 'يؤدي المسح إلى إزالة الرسائل من هذا الجهاز. يحتفظ منسقك بنسخة من أي شيء يتعلق بحجوزاتك.';

  @override
  String get clearConversation => 'مسح المحادثة';

  @override
  String get howCanWeHelp => 'كيف يمكننا مساعدتك؟';

  @override
  String get teamAvailable247 => 'فريقنا متاح على مدار الساعة طوال أيام الأسبوع';

  @override
  String get typeAMessage => 'اكتب رسالة...';

  @override
  String get sendMessage => 'إرسال الرسالة';

  @override
  String get attachAFile => 'إرفاق ملف';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get guest => 'ضيف';

  @override
  String get notSignedIn => 'لم يتم تسجيل الدخول';

  @override
  String get logInOrSignUp => 'سجّل الدخول أو أنشئ حسابًا';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get personalInformation => 'المعلومات الشخصية';

  @override
  String get medicalProfile => 'الملف الطبي';

  @override
  String get savedDocuments => 'المستندات المحفوظة';

  @override
  String get savedHospitalsAndDoctors => 'المستشفيات والأطباء المحفوظون';

  @override
  String get paymentHistory => 'سجل المدفوعات';

  @override
  String get downloadInvoices => 'تنزيل الفواتير';

  @override
  String get currency => 'العملة';

  @override
  String get helpCentre => 'مركز المساعدة';

  @override
  String get contactUs => 'اتصل بنا';

  @override
  String get accountSection => 'الحساب';

  @override
  String get bookingsSection => 'الحجوزات';

  @override
  String get preferencesSection => 'التفضيلات';

  @override
  String get supportSection => 'الدعم';

  @override
  String get language => 'اللغة';

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountTitle => 'هل تريد حذف حسابك؟';

  @override
  String get deleteAccountBody =>
      'تتم إزالة ملفك الشخصي من هذا الجهاز ويتم تسجيل خروجك. تبقى الحجوزات التي أُرسلت بالفعل إلى المستشفيات لديها.';

  @override
  String get keepMyAccount => 'الاحتفاظ بحسابي';

  @override
  String get comingSoonSheetBody => 'هذا القسم قادم في تحديث لاحق. يمكن لدعم Doctrip مساعدتك في هذا الأمر في هذه الأثناء.';

  @override
  String get savedHospitalsTitle => 'المستشفيات المحفوظة';

  @override
  String get savedHospitalsEmpty => 'اضغط على القلب في أحد المستشفيات لحفظه هنا.';

  @override
  String mobileValue(String mobile) {
    return '+91 $mobile';
  }

  @override
  String get enterNameAndValidEmail => 'أدخل اسمك وعنوان بريد إلكتروني صالحًا.';

  @override
  String get popularHeartBypass => 'جراحة مجازة القلب';

  @override
  String get popularIvf => 'علاج أطفال الأنابيب';

  @override
  String get popularHospitalsKochi => 'مستشفيات في كوتشي';

  @override
  String get popularAyurveda => 'باقات العافية الأيورفيدية';

  @override
  String get languagesSpokenHeading => 'اللغات المتحدثة';

  @override
  String stepOf(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get consultationLabel => 'استشارة';

  @override
  String featureComingSoonTitle(String label) {
    return '$label قادم قريبًا';
  }

  @override
  String featureComingSoonBody(String label) {
    return '$label جزء من إصدارنا القادم. الشاشة مصممة وفي طريقها إليك — ستجدها هنا في تحديث قادم.';
  }

  @override
  String get discardBookingTitle => 'هل تريد التخلي عن هذا الحجز؟';

  @override
  String get discardBookingBody => 'لم يُرسل أي شيء إلى المستشفى بعد، لذا لا يوجد ما يُلغى. سيتم إسقاط اختياراتك للعلاج والطبيب والموعد.';

  @override
  String get discardIt => 'تجاهله';

  @override
  String get keepEditing => 'مواصلة التحرير';
}
