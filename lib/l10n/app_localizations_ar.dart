// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get editProfileTitle => 'تعديل المعلومات الشخصية';

  @override
  String get firstNameLabel => 'الاسم الشخصي';

  @override
  String get alreadyscannedinotherdevice => 'على هاتف آخر';

  @override
  String get firstNameRequired => 'الاسم الشخصي مطلوب';

  @override
  String get firstNameLettersOnly => 'الاسم الشخصي يجب أن يحتوي على حروف فقط';

  @override
  String get firstNameMinLength => 'الاسم الشخصي يجب أن يحتوي على حرفين على الأقل';

  @override
  String get lastNameLabel => 'الإسم العائلي';

  @override
  String get lastNameRequired => 'الإسم العائلي مطلوب';

  @override
  String get lastNameLettersOnly => 'الإسم العائلي يجب أن يحتوي على حروف فقط';

  @override
  String get lastNameMinLength => 'الإسم العائلي يجب أن يحتوي على حرفين على الأقل';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get phoneLabel => 'رقم الهاتف';

  @override
  String get phoneRequired => 'رقم الهاتف مطلوب';

  @override
  String get phoneInvalid => 'يجب أن يبدأ الرقم بـ 6 أو 7 ويتكون من 9 أرقام';

  @override
  String get phoneHint => '6 12 34 56 78';

  @override
  String get cinLabel => 'رقم البطاقة الوطنية';

  @override
  String get cinMinLength => '5 أحرف على الأقل';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get currentPasswordRequired => 'كلمة المرور الحالية مطلوبة لتغيير كلمة المرور';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get passwordMinLength => 'يجب أن تحتوي كلمة المرور على 6 أحرف على الأقل';

  @override
  String get passwordRequirements => 'يجب أن تحتوي كلمة المرور على حرف صغير وحرف كبير ورقم واحد على الأقل';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get errorLoadingProfile => 'خطأ في تحميل الملف الشخصي';

  @override
  String get profileUpdatedSuccess => 'تم تحديث الملف الشخصي بنجاح';

  @override
  String get updateProfileFailed => 'فشل تحديث الملف الشخصي';

  @override
  String get errorUpdatingProfile => 'خطأ في تحديث الملف الشخصي';

  @override
  String get emailCannotBeChanged => 'لا يمكن تغيير البريد الإلكتروني. اتصل بالدعم لتعديل عنوان البريد الإلكتروني.';

  @override
  String get emailCannotBeChangedShort => 'لا يمكن تغيير البريد الإلكتروني';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get darkMode => 'الوضع المظلم';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'عربي';

  @override
  String get english => 'English';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String enterYour(String label) {
    return 'أدخل $label الخاص بك';
  }

  @override
  String get allCategories => 'جميع الفئات';

  @override
  String get allSizes => 'جميع المقاسات';

  @override
  String get seeMyOrders => 'عرض طلباتي';

  @override
  String get store => 'المتجر';

  @override
  String get storeTitle => 'المتجر';

  @override
  String get outOfStock => 'نفد من المخزون';

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String get viewCart => 'عرض السلة';

  @override
  String get noProductsFound => 'لم يتم العثور على منتجات';

  @override
  String get productAddedToCart => 'تمت إضافة المنتج إلى السلة';

  @override
  String get orderSummary => 'ملخص طلبك';

  @override
  String get verifyItemsBeforeContinuing => 'تحقق من العناصر المحددة قبل المتابعة:';

  @override
  String get cartIsEmpty => 'سلتك فارغة';

  @override
  String get size => 'المقاس';

  @override
  String get sizeLabel => 'المقاس:';

  @override
  String get quantity => 'الكمية';

  @override
  String get productsTotal => 'إجمالي المنتجات';

  @override
  String get modify => 'تعديل';

  @override
  String get continueText => 'متابعة';

  @override
  String get deliveryInformation => 'معلومات التسليم';

  @override
  String get fullNameHint => 'اسمك الكامل';

  @override
  String get fullAddress => 'العنوان الكامل';

  @override
  String get addressHint => 'الشارع، المدينة، الرمز البريدي...';

  @override
  String get deliveryType => 'نوع التوصيل';

  @override
  String get casablanca => 'الدار البيضاء';

  @override
  String get otherCities => 'مدن أخرى';

  @override
  String get productsSubtotal => 'المجموع الفرعي للمنتجات';

  @override
  String get deliveryFee => 'رسوم التوصيل';

  @override
  String get total => 'الإجمالي';

  @override
  String get back => 'رجوع';

  @override
  String get finalOrderSummary => 'الملخص النهائي للطلب';

  @override
  String get orderedItems => 'العناصر المطلوبة';

  @override
  String get verifyOrderInfo => 'يرجى التحقق من جميع المعلومات قبل تأكيد طلبك.';

  @override
  String get pay => 'ادفع';

  @override
  String get orderConfirmed => 'تم تأكيد الطلب!';

  @override
  String get orderSuccessMessage => 'تم تقديم طلبك بنجاح. ستتلقى اتصالاً لتأكيد التوصيل.';

  @override
  String get close => 'إغلاق';

  @override
  String get error => 'خطأ';

  @override
  String get ok => 'حسناً';

  @override
  String get unavailableProducts => 'منتجات غير متوفرة';

  @override
  String get loginRequired => 'تسجيل الدخول مطلوب';

  @override
  String get loginToAccess => 'سجل الدخول للوصول إلى هذه الميزة.';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get noAccountSignUp => 'ليس لديك حساب؟ سجل الآن';

  @override
  String get productDetails => 'تفاصيل المنتج';

  @override
  String get description => 'الوصف';

  @override
  String get availableSizes => 'المقاسات المتاحة';

  @override
  String get fullNameRequired => 'الاسم الكامل *';

  @override
  String get fullNameLettersOnly => 'يجب أن يحتوي الاسم الكامل على حروف فقط';

  @override
  String get fullNameMinLength => 'يجب أن يحتوي الاسم الكامل على حرفين على الأقل';

  @override
  String get addressRequired => 'عنوان التسليم مطلوب';

  @override
  String get addressMinLength => 'يجب أن يكون العنوان أكثر تفصيلاً (10 أحرف على الأقل)';

  @override
  String get errorLoadingProductDetails => 'خطأ في تحميل تفاصيل المنتج';

  @override
  String get confirmDelete => 'تأكيد الحذف';

  @override
  String get confirmRemoveProduct => 'هل تريد حقًا إزالة هذا المنتج من السلة؟';

  @override
  String get delete => 'حذف';

  @override
  String get productImage => 'صورة المنتج';

  @override
  String get totalAmount => 'المبلغ الإجمالي';

  @override
  String get fees => 'الرسوم';

  @override
  String get delivery => 'التوصيل';

  @override
  String get selectSize => 'اختر المقاس';

  @override
  String get selectQuantity => 'اختر الكمية';

  @override
  String get price => 'السعر';

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String get orderNumber => 'رقم الطلب';

  @override
  String get orderDate => 'تاريخ الطلب';

  @override
  String get orderStatus => 'حالة الطلب';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get paymentStatus => 'حالة الدفع';

  @override
  String get trackOrder => 'تتبع الطلب';

  @override
  String get contactSupport => 'اتصل بالدعم إذا كنت تعتقد أن هذا خطأ.';

  @override
  String get termsAndConditions => 'الشروط والأحكام';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get aboutUs => 'معلومات عنا';

  @override
  String get contactUs => 'اتصل بنا';

  @override
  String get faq => 'الأسئلة الشائعة';

  @override
  String get help => 'المساعدة';

  @override
  String get settings => 'الإعدادات';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get language => 'اللغة';

  @override
  String get theme => 'المظهر';

  @override
  String get version => 'الإصدار';

  @override
  String get rateApp => 'قيم التطبيق';

  @override
  String get shareApp => 'شارك التطبيق';

  @override
  String get followUs => 'تابعنا';

  @override
  String get search => 'بحث';

  @override
  String get filter => 'تصفية';

  @override
  String get sort => 'ترتيب';

  @override
  String get apply => 'تطبيق';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get success => 'نجاح';

  @override
  String get warning => 'تحذير';

  @override
  String get info => 'معلومات';

  @override
  String get confirm => 'تأكيد';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get next => 'التالي';

  @override
  String get previous => 'السابق';

  @override
  String get done => 'تم';

  @override
  String get submit => 'إرسال';

  @override
  String get update => 'تحديث';

  @override
  String get create => 'إنشاء';

  @override
  String get edit => 'تعديل';

  @override
  String get add => 'إضافة';

  @override
  String get remove => 'إزالة';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get discardChanges => 'تجاهل التغييرات';

  @override
  String get confirmDeleteAccount => 'هل أنت متأكد من رغبتك في حذف حسابك؟ هذا الإجراء لا يمكن التراجع عنه.';

  @override
  String get deleteAccountWarning => 'تحذير: حذف الحساب سيؤدي إلى فقدان جميع بياناتك بشكل دائم.';

  @override
  String get accountDeletedSuccess => 'تم حذف الحساب بنجاح';

  @override
  String get accountDeletionFailed => 'فشل حذف الحساب';

  @override
  String get sessionExpired => 'انتهت الجلسة، يرجى تسجيل الدخول مرة أخرى';

  @override
  String get networkError => 'خطأ في الشبكة، يرجى التحقق من اتصالك بالإنترنت';

  @override
  String get serverError => 'خطأ في الخادم';

  @override
  String get unauthorized => 'غير مصرح به، يرجى تسجيل الدخول';

  @override
  String get forbidden => 'ليس لديك صلاحية للوصول إلى هذا المورد';

  @override
  String get notFound => 'المورد غير موجود';

  @override
  String get validationError => 'خطأ في التحقق من صحة البيانات';

  @override
  String get uploadImage => 'رفع صورة';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromGallery => 'اختر من المعرض';

  @override
  String get cameraPermissionRequired => 'صلاحية الكاميرا مطلوبة';

  @override
  String get galleryPermissionRequired => 'صلاحية المعرض مطلوبة';

  @override
  String get home => 'الرئيسية';

  @override
  String get events => 'المبارايات';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get shopUnderMaintenance => 'المتجر قيد الصيانة حالياً.';

  @override
  String get upcoming => 'القادمة';

  @override
  String get past => 'السابقة';

  @override
  String get all => 'الكل';

  @override
  String get noEventsAvailable => 'لا توجد فعاليات متاحة!';

  @override
  String get closedOn => 'أغلق في';

  @override
  String get startsOn => 'يبدأ في';

  @override
  String get closed => 'مغلق';

  @override
  String get buy => 'شراء';

  @override
  String get vote => 'تصويت';

  @override
  String get myTickets => 'تذاكري';

  @override
  String get ticket => 'تذكرة';

  @override
  String get maxPerOrder => 'الحد الأقصى لكل طلب:';

  @override
  String get buyTickets => 'شراء التذاكر';

  @override
  String get eventNotFound => 'المباراة غير موجودة!';

  @override
  String get pleaseTryAgainLater => 'يرجى المحاولة مرة أخرى لاحقاً';

  @override
  String get eventClosed => 'المباراة مغلقة';

  @override
  String get eventClosedMessage => 'هذه المباراة لم تعد تقبل حجوزات جديدة.';

  @override
  String get availableTickets => 'التذاكر المتاحة';

  @override
  String get selectNumberOfTickets => 'اختر عدد التذاكر المطلوبة';

  @override
  String get proceedToPayment => 'المتابعة للدفع';

  @override
  String get personalInformation => 'المعلومات الشخصية';

  @override
  String get enterPersonalInfoToFinalizeOrder => 'يرجى إدخال معلوماتك لإتمام طلبك';

  @override
  String get fullNameInvalid => 'الاسم الكامل غير صالح (4 أحرف على الأقل، كلمتان على الأقل، بدون أرقام)';

  @override
  String get cinRequired => 'بطاقة الهوية الوطنية (CIN) *';

  @override
  String get cinHint => 'مثال: BK122456';

  @override
  String get cinInvalid => 'CIN غير صالح: يجب أن يبدأ بحرف أو حرفين، متبوعاً بـ 5 أرقام على الأقل';

  @override
  String get orderNumberMissing => 'خطأ: رقم الطلب مفقود';

  @override
  String get orderCreationFailed => 'فشل إنشاء الطلب';

  @override
  String get orderCreationError => 'خطأ في إنشاء الطلب';

  @override
  String get connectionError => 'خطأ في الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get categoryRestriction => 'تقييد الفئة';

  @override
  String get categoryRestrictionMessage => 'يمكنك شراء فئة تذكرة واحدة فقط. يرجى إعادة تعيين كمية تذكرتك السابقة إلى 0 لإضافة هذه التذكرة.';

  @override
  String get event => 'مباراة';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get enterEmailToReceiveCode => 'أدخل عنوان بريدك الإلكتروني لتلقي رمز إعادة التعيين.';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String get enterCodeAndNewPassword => 'أدخل الرمز المستلم عبر البريد الإلكتروني وكلمة المرور الجديدة.';

  @override
  String get resetCode => 'رمز إعادة التعيين';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get resetPassword => 'إعادة تعيين كلمة المرور';

  @override
  String get changeEmail => 'تغيير البريد الإلكتروني';

  @override
  String get resetCodeInfo => 'رمز إعادة التعيين صالح لمدة ساعة واحدة. تأكد من التحقق من صندوق الوارد والبريد المزعج.';

  @override
  String get emailRequired => 'البريد الإلكتروني مطلوب';

  @override
  String get invalidEmail => 'يرجى إدخال بريد إلكتروني صحيح';

  @override
  String get resetCodeRequired => 'رمز إعادة التعيين مطلوب';

  @override
  String get resetCodeLength => 'يجب أن يحتوي الرمز على 6 أرقام';

  @override
  String get resetCodeDigitsOnly => 'يجب أن يحتوي الرمز على أرقام فقط';

  @override
  String get passwordRequired => 'كلمة المرور مطلوبة';

  @override
  String get confirmPasswordRequired => 'تأكيد كلمة المرور مطلوب';

  @override
  String get passwordsDoNotMatch => 'كلمات المرور غير متطابقة';

  @override
  String get codeSentToEmail => 'تم إرسال الرمز إلى بريدك الإلكتروني';

  @override
  String get errorSendingCode => 'خطأ في إرسال الرمز';

  @override
  String get passwordResetSuccess => 'تم إعادة تعيين كلمة المرور بنجاح';

  @override
  String get errorResettingPassword => 'خطأ في إعادة تعيين كلمة المرور';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get order => 'طلب';

  @override
  String get tickets => 'تذاكر';

  @override
  String get noOrdersFound => 'لم يتم العثور على طلبات';

  @override
  String get noOrdersForThisEvent => 'لم تقم بإجراء أي طلبات لهذه المباراة بعد.';

  @override
  String get ordersFor => 'طلبات لـ';

  @override
  String get myOrders => 'طلباتي';

  @override
  String get endedOn => 'انتهى في';

  @override
  String get ticketPlural => 'فئة/فئات';

  @override
  String get forYou => 'لك';

  @override
  String get transfer => 'تحويل';

  @override
  String get transferPending => 'تحويل قيد الانتظار';

  @override
  String get transferAccepted => 'تم قبول التحويل';

  @override
  String get transferRejected => 'تم رفض التحويل';

  @override
  String get transferred => 'تم التحويل';

  @override
  String get registerTitle => 'تسجيل';

  @override
  String get emailAddress => 'عنوان البريد الإلكتروني';

  @override
  String get firstName => 'الإسم الشخصي';

  @override
  String get lastName => 'الإسم العائلي';

  @override
  String get password => 'كلمة المرور';

  @override
  String get registerButton => 'تسجيل';

  @override
  String get registrationError => 'خطأ في التسجيل';

  @override
  String get registrationSuccess => 'تم التسجيل بنجاح!';

  @override
  String get verifyEmailMessage => 'يرجى التحقق من بريدك الإلكتروني لتفعيل حسابك قبل تسجيل الدخول.';

  @override
  String get registrationErrorGeneric => 'حدث خطأ أثناء التسجيل.';

  @override
  String get internetConnectionError => 'مشكلة في اتصال الإنترنت. يرجى التحقق من اتصالك.';

  @override
  String get loginToAccount => 'سجل الدخول إلى حسابك';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get guestAccess => 'الدخول كزائر';

  @override
  String get noAccount => 'ليس لديك حساب؟ ';

  @override
  String get signUp => 'سجل الآن';

  @override
  String get loginError => 'خطأ في تسجيل الدخول';

  @override
  String get loginSuccess => 'تم تسجيل الدخول بنجاح!';

  @override
  String get invalidServerResponse => 'رد غير صالح من الخادم';

  @override
  String get incorrectCredentials => 'بيانات الدخول غير صحيحة';

  @override
  String get details => 'تفاصيل';

  @override
  String get cannotOpenWebsite => 'تعذر فتح الموقع الإلكتروني';

  @override
  String get productNotFound => 'المنتج غير موجود';

  @override
  String get failedToLoadProductDetails => 'فشل تحميل تفاصيل المنتج';

  @override
  String get noDescriptionAvailable => 'لا يوجد وصف متاح';

  @override
  String get categories => 'الفئات';

  @override
  String get manOfTheMatch => 'رجل المباراة';

  @override
  String get voteManOfTheMatch => 'التصويت لرجل المباراة';

  @override
  String get errorLoadingData => 'خطأ في تحميل البيانات';

  @override
  String get failedToLoadEventDetails => 'فشل تحميل تفاصيل المباراة';

  @override
  String get failedToLoadPlayers => 'فشل تحميل بيانات اللاعبين';

  @override
  String get loginRequiredToVote => 'يجب تسجيل الدخول للتصويت';

  @override
  String get failedToSubmitVote => 'فشل إرسال التصويت';

  @override
  String get errorSubmittingVote => 'خطأ في إرسال التصويت';

  @override
  String get alreadyVotedForEvent => 'لقد قمت بالفعل بإرسال تصويت لهذه المباراة';

  @override
  String get alreadySelectedPlayer => 'لقد قمت بالفعل باختيار لاعب';

  @override
  String get confirmVote => 'تأكيد تصويتك';

  @override
  String get voteFor => 'هل تريد التصويت لـ';

  @override
  String get voteConfirmationMessage => 'بتأكيدك، سيتم إرسال تصويتك فوراً ولن يمكن تعديله.';

  @override
  String get confirmAndSubmit => 'تأكيد وإرسال';

  @override
  String get addCommentOptional => 'أضف تعليقاً (اختياري)';

  @override
  String get yourComment => 'تعليقك...';

  @override
  String get skip => 'تخطي';

  @override
  String get votedForPlayer => 'تم التصويت';

  @override
  String get voted => 'تم التصويت';

  @override
  String get thankYouForVote => 'شكراً لتصويتك!';

  @override
  String get youVotedFor => 'لقد صوتت لـ';

  @override
  String get unknown => 'غير معروف';

  @override
  String get unknownPlayer => 'لاعب غير معروف';

  @override
  String get nationality => 'الجنسية';

  @override
  String get age => 'العمر';

  @override
  String get notAvailable => 'غير متوفر';

  @override
  String get yearsOld => 'سنة';

  @override
  String get votes => 'تصويتات';

  @override
  String get loginToVote => 'سجل الدخول للتصويت';

  @override
  String get eventFinishedVotesClosed => 'انتهت المباراة - التصويت مغلق';

  @override
  String get alreadyVotedForEventMessage => 'لقد قمت بالفعل بإرسال تصويت لهذه المباراة. شكراً لمشاركتك!';

  @override
  String get onlyOneVoteAllowed => 'يمكنك التصويت للاعب واحد فقط.';

  @override
  String get substitutes => 'البدلاء';

  @override
  String get players => 'لاعبين';

  @override
  String get number => 'رقم';

  @override
  String get youVoted => 'لقد صوتت';

  @override
  String get seeSubstitutes => 'عرض البدلاء';

  @override
  String get alreadyVotedMessage => 'لقد قمت بالفعل بإرسال تصويت لهذه المباراة. شكراً لمشاركتك!';

  @override
  String get loginToVoteMessage => 'سجل الدخول للتصويت للاعبك المفضل';

  @override
  String get manOfTheMatchUnavailable => 'رجل المباراة غير متاح';

  @override
  String get manOfTheMatchUnavailableMessage => 'البيانات غير متاحة لهذه المباراة';

  @override
  String get infoTapPlayer => 'انقر على لاعب لرؤية تفاصيله';

  @override
  String get infoVoteFavorite => 'صوت للاعبك المفضل (تصويت واحد فقط)';

  @override
  String get infoAddComment => 'أضف تعليقاً (اختياري)';

  @override
  String get infoTopThree => 'أفضل 3 لاعبين على منصة التتويج';

  @override
  String get infoSingleVote => 'تصويت واحد نهائي';

  @override
  String get infoVotingOpen => 'التصويت مفتوح حتى نهاية المباراة';

  @override
  String get gotIt => 'فهمت';

  @override
  String get ticketPendingAcceptance => 'تذكرة في انتظار القبول';

  @override
  String get noTicketsAvailable => 'لا توجد تذاكر متاحة';

  @override
  String get transferInProgress => 'جاري التحويل...';

  @override
  String get transferredSuccessfullyTo => 'تم التحويل بنجاح إلى';

  @override
  String get transferError => 'خطأ في التحويل';

  @override
  String get enterRecipientEmail => 'يرجى إدخال عنوان البريد الإلكتروني للشخص الذي تريد تحويل تذاكرك إليه';

  @override
  String get emailExample => 'مثال@mail.com';

  @override
  String get enterValidEmail => 'يرجى إدخال بريد إلكتروني صحيح.';

  @override
  String get userNotFound => 'المستخدم غير موجود';

  @override
  String get userNotFoundMessage => 'لم نتمكن من العثور على المستخدم';

  @override
  String get inviteQuestion => 'هل تريد دعوته؟';

  @override
  String get invite => 'دعوة';

  @override
  String get invitationSentSuccess => 'تم إرسال الدعوة بنجاح';

  @override
  String get invitationError => 'خطأ في الدعوة';

  @override
  String get confirmationSend => 'تأكيد الإرسال';

  @override
  String get aboutToSend => 'أنت على وشك إرسال';

  @override
  String get irreversibleAction => 'هذا الإجراء لا يمكن التراجع عنه.';

  @override
  String get continueQuestion => 'هل تريد المتابعة؟';

  @override
  String get selected => 'تم التحديد';

  @override
  String get select => 'تحديد';

  @override
  String get transferTickets => 'تحويل التذاكر';

  @override
  String get eventEnded => 'انتهت المباراة';

  @override
  String get qrCodeNotAuthorized => 'الوصول عبر رمز QR غير مسموح لهذه الفئة من التذاكر';

  @override
  String get ticketAlreadyUsed => 'تم استخدام هذه التذكرة بالفعل';

  @override
  String get ticketAlreadyTransferred => 'تم تحويل هذه التذكرة بالفعل';

  @override
  String get usePhysicalTicket => 'يرجى استخدام تذكرتك الفعلية';

  @override
  String get qrCodeWillAppearBeforeMatch => 'سيظهر رمز QR لتذكرتك قبل المباراة';

  @override
  String get qrCodeNotAvailableForCategory => 'رمز QR غير متاح لهذه الفئة من التذاكر';

  @override
  String get receivedTransferPending => 'لقد تلقيت تحويل تذكرة. يرجى القبول أو الرفض.';

  @override
  String get ticketNotTransferable => 'تذكرة غير قابلة للتحويل';

  @override
  String get ticketStatus => 'حالة التذكرة';

  @override
  String get statusNotPrinted => 'غير مطبوعة';

  @override
  String get statusPrinted => 'مطبوعة';

  @override
  String get statusTransferred => 'تم التحويل';

  @override
  String get statusUsed => 'تم الاستخدام';

  @override
  String get statusUnknown => 'غير معروف';

  @override
  String get eventStartsIn => 'تبدأ المباراة خلال:';

  @override
  String get eventOngoing => 'فعالية جارية';

  @override
  String get invalidDate => 'تاريخ غير صالح';

  @override
  String get days => 'أيام';

  @override
  String get hours => 'س';

  @override
  String get min => 'د';

  @override
  String get sec => 'ث';

  @override
  String get at => 'الساعة';

  @override
  String get gate => 'بوابة';

  @override
  String get access => 'مدخل';

  @override
  String get block => 'قطاع';

  @override
  String get seat => 'مقعد';

  @override
  String get category => 'فئة';

  @override
  String get used => 'مستخدم';

  @override
  String get acceptTransfer => 'قبول التحويل';

  @override
  String get rejectTransfer => 'رفض التحويل';

  @override
  String get transferAcceptedSuccess => 'تم قبول التحويل بنجاح';

  @override
  String get acceptTransferError => 'خطأ أثناء القبول';

  @override
  String get rejectTransferError => 'خطأ أثناء الرفض';

  @override
  String get noTicketFound => 'لم يتم العثور على تذكرة';

  @override
  String get loadingError => 'خطأ في التحميل';

  @override
  String get transferredTicketWillAppearAfterAcceptance => 'ستظهر التذكرة المحولة فقط بعد أن يقبلها المستلم';

  @override
  String get acceptingTransfer => 'جاري قبول التحويل...';

  @override
  String get rejectingTransfer => 'جاري رفض التحويل...';

  @override
  String get accept => 'قبول';

  @override
  String get reject => 'رفض';

  @override
  String get transferInformation => 'معلومات التحويل';

  @override
  String get from => 'من';

  @override
  String get numberOfTickets => 'عدد التذاكر';

  @override
  String get unknownError => 'خطأ غير معروف';

  @override
  String get transferRejectedSuccess => 'تم رفض التحويل بنجاح';

  @override
  String get pendingTransferReceived => 'لقد تلقيت تحويلاً معلقاً.';

  @override
  String get myTransfers => 'تحويلاتي';

  @override
  String get loadingTransfers => 'جاري تحميل تحويلاتك...';

  @override
  String get userNotConnected => 'المستخدم غير متصل. يرجى إعادة الاتصال.';

  @override
  String get unknownDate => 'تاريخ غير معروف';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusAccepted => 'مقبول';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get noTransfersSent => 'لا توجد تحويلات مرسلة';

  @override
  String get noTransfersSentMessage => 'التذاكر التي قمت بتحويلها ستظهر هنا';

  @override
  String get totalTransfers => 'إجمالي التحويلات';

  @override
  String get accepted => 'مقبولة';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get rejected => 'مرفوضة';

  @override
  String get recipient => 'المستلم';

  @override
  String get winTickets => 'اربح تذاكر';

  @override
  String get noQuizAvailableToday => 'لا يوجد اختبار متاح اليوم';

  @override
  String get unableToLoadQuizzes => 'تعذر تحميل الاختبارات';

  @override
  String get alreadyParticipated => 'لقد شاركت بالفعل';

  @override
  String get alreadyParticipatedMessage => 'لقد شاركت بالفعل في هذا الاختبار.';

  @override
  String get missingInformation => 'معلومات ناقصة';

  @override
  String get loginToSaveScore => 'سجل الدخول لحفظ نتيجتك';

  @override
  String get yourScoreOf => 'نتيجتك هي';

  @override
  String get hasBeenSaved => 'تم حفظها';

  @override
  String get scoreNotSaved => 'لم يتم حفظ نتيجتك لأنك لعبت مسبقا';

  @override
  String get easy => 'سهل';

  @override
  String get medium => 'متوسط';

  @override
  String get hard => 'صعب';

  @override
  String get expert => 'خبير';

  @override
  String get veryGood => 'جيد جداً';

  @override
  String get notBad => 'ليس سيئاً';

  @override
  String get studyMore => 'تحتاج إلى مزيد من المراجعة';

  @override
  String get keepGoing => 'واصل التقدم';

  @override
  String get winnersList => 'قائمة الفائزين';

  @override
  String get youParticipatedInQuiz => 'لقد شاركت في الاختبار';

  @override
  String get ticketsWillBeTransferred => 'سنقوم بتحويل التذاكر تلقائياً للفائزين';

  @override
  String get questions => 'أسئلة';

  @override
  String get levels => 'مستويات';

  @override
  String get minutes => 'دقائق';

  @override
  String get secondsPerQuestion => '20 ثانية لكل سؤال';

  @override
  String get questionsToTestYourKnowledge => 'سؤال لاختبار معرفتك';

  @override
  String get sponsor => 'الراعي';

  @override
  String get thisQuizIsSponsoredBy => 'هذا الاختبار برعاية';

  @override
  String get youHaveAlreadyParticipated => 'لقد شاركت بالفعل في هذا الاختبار';

  @override
  String get startQuiz => 'ابدأ الاختبار';

  @override
  String get first => 'الأول';

  @override
  String get second => 'الثاني';

  @override
  String get third => 'الثالث';

  @override
  String get fourth => 'الرابع';

  @override
  String get fifth => 'الخامس';

  @override
  String get th => '';

  @override
  String get place => 'المركز';

  @override
  String get correctAnswer => 'إجابة صحيحة';

  @override
  String get wrongAnswer => 'إجابة خاطئة';

  @override
  String get results => 'النتائج';

  @override
  String get errorLoadingOrders => 'خطأ في تحميل الطلبات';

  @override
  String get failedToLoadOrderDetails => 'فشل تحميل تفاصيل الطلب';

  @override
  String get orderDeletedSuccess => 'تم حذف الطلب بنجاح';

  @override
  String get failedToDeleteOrder => 'فشل حذف الطلب';

  @override
  String get errorDeletingOrder => 'خطأ في حذف الطلب';

  @override
  String get statusNotProcessed => 'غير معالج';

  @override
  String get statusProcessing => 'قيد المعالجة';

  @override
  String get statusProcessed => 'تمت المعالجة';

  @override
  String get statusDelivered => 'تم التوصيل';

  @override
  String get statusCancelled => 'ملغي';

  @override
  String get statusNotPaid => 'غير مدفوع';

  @override
  String get statusPaid => 'مدفوع';

  @override
  String get errorLoadingOrderDetails => 'خطأ في تحميل تفاصيل الطلب';

  @override
  String get ordersWillAppearHere => 'ستظهر طلباتك هنا';

  @override
  String get goToStore => 'اذهب إلى المتجر';

  @override
  String get inProgress => 'قيد المعالجة';

  @override
  String get delivered => 'تم التوصيل';

  @override
  String get items => 'عناصر';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get orderDetails => 'تفاصيل الطلب';

  @override
  String get createdOn => 'تم الإنشاء في';

  @override
  String get paidOn => 'تم الدفع في';

  @override
  String get noItemsFound => 'لم يتم العثور على عناصر';

  @override
  String get unknownProduct => 'منتج غير معروف';

  @override
  String get unit => 'وحدة';

  @override
  String get payNow => 'ادفع الآن';

  @override
  String get whatWouldYouLikeToDo => 'ماذا تريد أن تفعل؟';

  @override
  String get chooseAnOptionBelow => 'اختر خياراً أدناه';

  @override
  String get featureComingSoon => 'هذه الميزة ستكون متاحة قريباً.';

  @override
  String get news => 'الأخبار';

  @override
  String get quiz => 'اختبار';

  @override
  String get loginToAccessQuiz => 'يجب تسجيل الدخول للوصول إلى الاختبار.';

  @override
  String get logoutConfirmation => 'هل أنت متأكد من رغبتك في تسجيل الخروج؟';

  @override
  String get paymentSuccess => 'تم الدفع بنجاح';

  @override
  String get paymentSuccessful => 'تم الدفع بنجاح!';

  @override
  String get amount => 'المبلغ';

  @override
  String get paymentType => 'طريقة الدفع';

  @override
  String get viewMyOrders => 'عرض طلباتي';

  @override
  String get continueShoppingMessage => 'واصل تجربتك وقم بزيارة المتجر الرسمي للوداد';

  @override
  String get cmiPayment => 'دفع آمن';

  @override
  String get connectingToPaymentGateway => 'الاتصال ببوابة الدفع...';

  @override
  String get paymentAcceptedMessage => 'تم قبول دفعتك بنجاح.';

  @override
  String get visitStore => 'زيارة المتجر';

  @override
  String get browserInitError => 'خطأ في تهيئة المتصفح';

  @override
  String get browserNotInitialized => 'المتصفح غير مهيأ';

  @override
  String get unexpectedCmiResponse => 'استجابة غير متوقعة من CMI';

  @override
  String get paymentLoadError => 'خطأ في تحميل الدفع';

  @override
  String get initializingBrowser => 'جاري تهيئة المتصفح...';

  @override
  String get paymentConfirmed => 'تم تأكيد الدفع!';

  @override
  String get paymentProcessedSuccess => 'تمت معالجة دفعتك بنجاح';

  @override
  String get orderNumberTitle => 'رقم الطلب';

  @override
  String get orderIdTitle => 'معرف الطلب';

  @override
  String get amountTitle => 'المبلغ';

  @override
  String get paymentDate => 'تاريخ الدفع';

  @override
  String get orderProcessedSuccess => 'تمت معالجة طلب المتجر الخاص بك بنجاح.';

  @override
  String get backToHome => 'العودة إلى الرئيسية';

  @override
  String get byPmg => 'By PMG';

  @override
  String get ticketAlreadyScanned => 'تم التحقق من هذه التذكرة';

  @override
  String get scannedFromOtherDevice => 'تم التحقق من هذه التذكرة عبر جهاز آخر';

  @override
  String get scanDate => 'تاريخ المسح';

  @override
  String get scanDoor => 'بوابة المسح';

  @override
  String get scanDevice => 'الجهاز';

  @override
  String get otherDevice => 'جهاز آخر';

  @override
  String get unknownDoor => 'بوابة غير معروفة';

  @override
  String get shareMyProfile => 'مشاركة ملفي الشخصي';

  @override
  String get myProfile => 'ملفي الشخصي';

  @override
  String get scanToGetContact => 'امسح هذا الرمز للحصول على معلومات الاتصال الخاصة بي';

  @override
  String get shareProfile => 'مشاركة';

  @override
  String shareProfileMessage(String email) {
    return 'مرحبًا، لتحويل التذاكر إليّ، هذا هو ملفي الشخصي على تطبيق Wydad Ticketing : $email';
  }

  @override
  String get whatsappNotInstalled => 'تطبيق WhatsApp غير مثبت على جهازك';

  @override
  String get user => 'مستخدم';

  @override
  String get phone => 'الهاتف';

  @override
  String get scanQRCode => 'مسح رمز QR';

  @override
  String get positionQRCodeInFrame => 'ضع رمز QR في الإطار';

  @override
  String get invalidEmailFormat => 'تنسيق البريد الإلكتروني غير صالح';

  @override
  String get userNotInOrganization => 'هذا المستخدم لا ينتمي إلى مؤسستك';

  @override
  String get errorCheckingEmail => 'خطأ في التحقق من البريد الإلكتروني';

  @override
  String get individualTicketInfo => 'كل تذكرة مخصصة لشخص واحد فقط. يجب على كل من يصطحب طفلًا شراء تذكرة له.';

  @override
  String get confirmTransfer => 'تأكيد التحويل';

  @override
  String get to => 'إلى';

  @override
  String get confirmTransferButton => 'نعم، تحويل';

  @override
  String get confirmTransferQuestion => 'هل أنت متأكد من إجراء هذا التحويل؟';

  @override
  String get day => 'يوم';

  @override
  String get day_plural => 'أيام';

  @override
  String get hour => 'ساعة';

  @override
  String get hour_plural => 'ساعات';

  @override
  String get minute => 'دقيقة';

  @override
  String get minute_plural => 'دقائق';

  @override
  String get justNow => 'الآن';

  @override
  String get emailVerifiedSuccessfully => '✅ تم التحقق من البريد الإلكتروني بنجاح';

  @override
  String get selectForTransfer => 'اختر للتحويل';

  @override
  String get scannedAtBarrier => 'تم التحقق من التذكرة عند الحاجز';

  @override
  String get scannedAtDoor => 'تم التحقق من التذكرة عند الباب';

  @override
  String get updateRequired => 'التحديث مطلوب';

  @override
  String get updateRequiredMessage => 'تتوفر نسخة جديدة من التطبيق. يرجى التحديث للمتابعة.';

  @override
  String get updateNow => 'تحديث الآن';

  @override
  String get alreadyConnected => 'أنت متصل بالفعل على جهاز آخر.';

  @override
  String get alreadyConnectedMessage => 'أنت متصل بالفعل على جهاز آخر.';

  @override
  String get disconnectInstructions => 'لإعادة الاتصال، انتقل إلى الموقع Wydad.ticketing.ma، ثم إلى ملفي -> الأمان -> تسجيل الخروج من جميع الأجهزة.';

  @override
  String get checkBackLater => 'ارجع لاحقًا';

  @override
  String get ongoing => 'جارٍ';

  @override
  String get cartTitle => 'السلة';

  @override
  String get sizeGuide => 'دليل المقاسات';

  @override
  String get deliveryHomeMorocco => 'توصيل إلى المنزل في جميع أنحاء المغرب';

  @override
  String get deliveryAndPayment => 'التوصيل والدفع';

  @override
  String get deliveryAddress => 'عنوان التوصيل';

  @override
  String get estimatedDelivery => 'التوصيل المتوقع';

  @override
  String get payWith => 'الدفع بواسطة';

  @override
  String get balance => 'الرصيد';

  @override
  String get bankCard => 'بطاقة بنكية';

  @override
  String get totalInclDelivery => 'المجموع، شامل التوصيل';

  @override
  String get payOrder => 'ادفع الطلب';

  @override
  String get wydadAc => 'WYDAD AC';

  @override
  String get officialTicketing => 'التذاكر الرسمية';

  @override
  String get eventsTitle => 'المبارايات';

  @override
  String get reserveSeats => 'احجز مقعدك واشتراكك';

  @override
  String get reserve => 'احجز';

  @override
  String get wydadPay => 'WYDAD PAY';

  @override
  String get walletTagline => 'اشحن، حوّل، وادفع';

  @override
  String get activate => 'تفعيل';

  @override
  String get balanceLabel => 'الرصيد';

  @override
  String get ticketplace => 'إعادة بيع التذاكر';

  @override
  String get ticketplaceSub => ' منصة إعادة البيع بين المشجعين';

  @override
  String get storeSub => 'القمصان والمنتجات الرسمية';

  @override
  String get newsSub => 'تابعوا مستجدات النادي كل يوم';

  @override
  String get fanZone => 'منطقة المشجعين';

  @override
  String get fanZoneSub => 'مسابقات، تصويت، لاعب المباراة';

  @override
  String get chooseStore => 'اختر متجراً';

  @override
  String get chooseStoreSubtitle => 'اختر المتجر الرسمي لنادي الوداد الرياضي';

  @override
  String get kappaSubtitle => 'متجر Kappa الرسمي';

  @override
  String get wacBrand => 'WAC BRAND';

  @override
  String get wacBrandSubtitle => 'wacofficialbrand.com';

  @override
  String get ticketplaceLabel => 'إعادة بيع التذاكر';

  @override
  String get howToTopUpQuestion => 'كيف تريد تعبئة حسابك؟';

  @override
  String currentBalanceFormat(String balance) {
    return 'الرصيد الحالي: $balance درهم';
  }

  @override
  String get bankCardMethod => 'بطاقة بنكية';

  @override
  String get bankCardMethodSubtitle => 'اشحن رصيدك باستخدام بطاقتك البنكية';

  @override
  String get bankTransferMethod => 'تحويل بنكي';

  @override
  String get bankTransferMethodSubtitle => 'اشحن رصيدك عن طريق تحويل بنكي';

  @override
  String get cashAtAgency => 'نقداً في الوكالة';

  @override
  String get cashAgencyMethodSubtitle => 'اشحن رصيدك في إحدى الوكالات';

  @override
  String get topUpMyAccount => 'إعادة شحن حسابي';

  @override
  String get bankTransferTitle => 'تحويل بنكي';

  @override
  String get bankTransferDescription => 'قم بتحويل بنكي إلى حسابك في Wydad Pay.';

  @override
  String get ribCopied => 'تم نسخ المعلومات البنكية';

  @override
  String get copyRib => 'نسخ المعلومات';

  @override
  String get share => 'مشاركة';

  @override
  String get shareComingSoon => 'ميزة المشاركة ستكون متاحة قريباً';

  @override
  String get addBankAccount => 'إضافة حساب بنكي';

  @override
  String get addBankAccountDescription => 'أضف حساباً بنكياً باسمك لإجراء العمليات.';

  @override
  String get accountName => 'اسم الحساب';

  @override
  String get accountNameHint => 'مثال: حسابي البنكي';

  @override
  String ribWithLength(String length) {
    return 'رقم الحساب البنكي ($length رقماً)';
  }

  @override
  String get ribHint => 'أدخل رقم حسابك البنكي';

  @override
  String get associatedPhoneNumber => 'رقم الهاتف المرتبط';

  @override
  String get phoneNumberHint => 'مثال: 0612345678';

  @override
  String get accountNameRequired => 'اسم الحساب مطلوب';

  @override
  String get ribMustContain24Digits => 'يجب أن يتكون رقم الحساب البنكي من 24 رقماً';

  @override
  String get phoneNumberRequired => 'رقم الهاتف مطلوب';

  @override
  String get addFailed => 'تعذرت إضافة الحساب';

  @override
  String get saveBankAccount => 'حفظ هذا الحساب';

  @override
  String get deleteAccountConfirmationTitle => 'حذف هذا الحساب؟';

  @override
  String deleteAccountConfirmationMessage(String name) {
    return 'هل أنت متأكد أنك تريد حذف الحساب \"$name\"؟';
  }

  @override
  String get deleteFailed => 'تعذر حذف الحساب';

  @override
  String get noBankAccount => 'لا يوجد حساب بنكي مسجل';

  @override
  String get noBankAccountDescription => 'أضف حساباً بنكياً باسمك لاستقبال التحويلات وإجراء عمليات السحب.';

  @override
  String get myBankAccounts => 'حساباتي البنكية';

  @override
  String get defaultAccountName => 'حسابي';

  @override
  String ribMaskedFormat(String rib) {
    return '•••• $rib';
  }

  @override
  String get myWalletRib => 'معلومات حسابي البنكي في Wydad Pay';

  @override
  String get accountHolder => 'صاحب الحساب';

  @override
  String get defaultAccountHolder => 'صاحب الحساب';

  @override
  String get bank => 'البنك';

  @override
  String get defaultBank => 'البنك';

  @override
  String get transferInfo1 => 'استخدم هذه المعلومات البنكية لتحويل الأموال إلى محفظتك في Wydad Pay.';

  @override
  String get transferInfo2 => 'تحقق من المعلومات البنكية قبل تأكيد التحويل.';

  @override
  String get transferInfo3 => 'تعتمد مدة استلام التحويل على البنك الذي تتعامل معه.';

  @override
  String get walletTransferInvalidPhone => 'رقم الهاتف غير صالح';

  @override
  String get walletTransferMinimumAmount => 'الحد الأدنى للمبلغ هو 10 دراهم';

  @override
  String get walletTransferPinFourDigits => 'يجب أن يتكون رمز PIN من 4 أرقام';

  @override
  String get walletTransferFailed => 'فشل التحويل. يرجى المحاولة مرة أخرى.';

  @override
  String get walletTransferSuccess => 'تم التحويل بنجاح';

  @override
  String get walletTransferTitle => 'تحويل الأموال';

  @override
  String get walletTransferRecipientQuestion => 'إلى من تريد إرسال الأموال؟';

  @override
  String get walletTransferRecipientWalletActive => 'يجب أن يكون لدى المستفيد حساب Wydad Pay نشط.';

  @override
  String get walletTransferPhoneNumber => 'رقم الهاتف';

  @override
  String get walletTransferContinue => 'متابعة';

  @override
  String get walletTransferAmountToSend => 'المبلغ المراد إرساله';

  @override
  String get walletTransferOptionalMessage => 'رسالة اختيارية';

  @override
  String get walletTransferNoteHint => 'أضف رسالة';

  @override
  String get walletTransferYouSend => 'أنت ترسل';

  @override
  String get walletTransferBeneficiary => 'المستفيد';

  @override
  String get walletTransferMessage => 'الرسالة';

  @override
  String get walletTransferEnterPin => 'أدخل رمز PIN الخاص بك';

  @override
  String get walletTransferConfirm => 'تأكيد التحويل';

  @override
  String get walletTransferCreditSent => 'تم إرسال تحويلك بنجاح';

  @override
  String get walletTransferDate => 'التاريخ';

  @override
  String get walletTransferPhone => 'الهاتف';

  @override
  String get walletTransferReference => 'المرجع';

  @override
  String get walletTransferBackToWallet => 'العودة إلى المحفظة';

  @override
  String walletTransferToRecipient(String recipient) {
    return 'تحويل إلى $recipient';
  }

  @override
  String get walletWithdrawMyWydadPayAccount => 'حسابي في Wydad Pay';

  @override
  String get walletWithdrawBankAccount => 'حساب بنكي';

  @override
  String get walletWithdrawNoBankAccount => 'لا يوجد حساب بنكي مسجل';

  @override
  String get walletWithdrawPinFourDigits => 'يجب أن يتكون رمز PIN من 4 أرقام';

  @override
  String get walletWithdrawMinimumAmount => 'الحد الأدنى للمبلغ هو 50 درهماً';

  @override
  String get walletWithdrawInsufficientBalance => 'الرصيد غير كافٍ';

  @override
  String get walletWithdrawTransferFailed => 'فشل التحويل البنكي. يرجى المحاولة مرة أخرى.';

  @override
  String get walletWithdrawDeleteAccountTitle => 'حذف هذا الحساب البنكي؟';

  @override
  String walletWithdrawDeleteAccountMessage(String name) {
    return 'هل أنت متأكد أنك تريد حذف الحساب \"$name\"؟';
  }

  @override
  String get walletWithdrawCancel => 'إلغاء';

  @override
  String get walletWithdrawDelete => 'حذف';

  @override
  String get walletWithdrawDeleteFailed => 'تعذر حذف الحساب';

  @override
  String get walletWithdrawBankTitle => 'السحب إلى حساب بنكي';

  @override
  String get walletWithdrawDestinationAccount => 'الحساب المستلم';

  @override
  String get walletWithdrawAddAnotherAccount => 'إضافة حساب آخر';

  @override
  String get walletWithdrawAmount => 'المبلغ المراد سحبه';

  @override
  String walletWithdrawBalance(String amount) {
    return 'الرصيد: $amount درهم';
  }

  @override
  String get walletWithdrawEstimatedReception => 'موعد الاستلام المتوقع';

  @override
  String get walletWithdrawEnterPin => 'أدخل رمز PIN الخاص بك';

  @override
  String walletWithdrawButton(String amount) {
    return 'سحب $amount درهم';
  }

  @override
  String get walletWithdrawInMyName => 'باسمي';

  @override
  String walletWithdrawRib(String rib) {
    return 'رقم الحساب البنكي: $rib';
  }

  @override
  String get walletWithdrawDefault => 'افتراضي';

  @override
  String get walletWithdrawEmptyAccounts => 'لا توجد حسابات بنكية متاحة';

  @override
  String get walletWithdrawTransferSent => 'تم إرسال طلب السحب الخاص بك';

  @override
  String walletWithdrawToAccount(String name) {
    return 'إلى الحساب $name';
  }

  @override
  String get walletWithdrawStatus => 'الحالة';

  @override
  String get walletWithdrawProcessing => 'قيد المعالجة';

  @override
  String get walletWithdrawDate => 'التاريخ';

  @override
  String get walletWithdrawEstimatedReceptionLabel => 'مدة المعالجة المتوقعة';

  @override
  String get walletWithdrawEstimatedReceptionValue => 'حسب مدة المعالجة لدى البنك';

  @override
  String get walletWithdrawBackToWallet => 'العودة إلى المحفظة';

  @override
  String get walletWithdrawCashTitle => 'السحب نقداً';

  @override
  String get walletWithdrawAmountToWithdraw => 'المبلغ المراد سحبه';

  @override
  String walletWithdrawCashBalance(String balance) {
    return 'الرصيد: $balance درهم';
  }

  @override
  String get walletWithdrawCashDescription => 'اسحب أموالك من أي وكالة Chaabi Cash أو Damane Cash أو Tashilat.';

  @override
  String get walletWithdrawFailed => 'فشلت عملية السحب. يرجى المحاولة مرة أخرى.';

  @override
  String get walletWithdrawConnectionError => 'خطأ في الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get walletWithdrawAgencyInstructions => 'قدم هذا الرمز وبطاقة هويتك الوطنية عند الشباك لاستلام أموالك.';

  @override
  String get walletWithdrawGetCode => 'الحصول على رمز السحب';

  @override
  String get walletWithdrawCodeInstructions => 'قدم هذا الرمز وبطاقة هويتك الوطنية عند الشباك لاستلام أموالك.';

  @override
  String get walletWithdrawCodeLabel => 'رمز السحب';

  @override
  String get walletWithdrawAmountLabel => 'المبلغ';

  @override
  String get walletWithdrawBlockedAmountInfo => 'تم حجز المبلغ من رصيدك. إذا لم تسحبه قبل انتهاء صلاحيته، فسيتم إرجاعه إلى رصيدك.';

  @override
  String get walletWithdrawBackToHome => 'العودة إلى الصفحة الرئيسية';

  @override
  String get walletWithdrawChooseMethod => 'اختر طريقة السحب';

  @override
  String walletWithdrawAvailableBalance(String balance) {
    return 'الرصيد المتاح: $balance درهم';
  }

  @override
  String get walletWithdrawBankSubtitle => 'استلام الأموال في حسابك البنكي';

  @override
  String get walletWithdrawCashAgency => 'السحب نقداً';

  @override
  String get walletWithdrawCashSubtitle => 'اسحب أموالك من وكالة شريكة';

  @override
  String get walletWithdrawTitle => 'سحب الأموال';

  @override
  String get quizLoading => 'جارٍ تحميل الاختبار...';

  @override
  String quizQuestionProgress(String current, String total) {
    return 'السؤال $current من $total';
  }

  @override
  String get quizOfTheDay => 'اختبار اليوم';

  @override
  String quizQuestionsAboutClub(String count) {
    return '$count أسئلة حول النادي';
  }

  @override
  String quizQuestionsCount(String count) {
    return '$count أسئلة';
  }

  @override
  String get quizRewards => 'المكافآت';

  @override
  String get quizQuestionsLabel => 'الأسئلة';

  @override
  String get quizPerQuestion => 'لكل سؤال';

  @override
  String get quizDuration => 'المدة';

  @override
  String get quizSeconds => 'ثوانٍ';

  @override
  String quizMinutes(String count) {
    return '$count دقائق';
  }

  @override
  String get quizCorrectAnswerLabel => 'الإجابة الصحيحة';

  @override
  String get quizYourAnswerLabel => 'إجابتك';

  @override
  String get quizAnswerQuickly => 'أجب بسرعة!';

  @override
  String get quizGoodAnswers => 'الإجابات الصحيحة';

  @override
  String quizPoints(String points) {
    return '$points نقطة';
  }

  @override
  String get quizParticipatingInDraw => 'أنت الآن مشارك في السحب على الجوائز';

  @override
  String get quizDefaultReward => 'جائزة الاختبار';

  @override
  String get quizBackHome => 'العودة إلى الصفحة الرئيسية';

  @override
  String quizScoreSaved(String score, String total) {
    return 'تم حفظ نتيجتك: $score/$total';
  }

  @override
  String get quizTomorrowAt => 'الاختبار القادم غداً على الساعة';

  @override
  String quizCorrectAnswerExplanation(String answer) {
    return 'الإجابة الصحيحة هي: $answer';
  }

  @override
  String get myAccount => 'حسابي';

  @override
  String get defaultAccountType => 'حساب';

  @override
  String get namePlaceholder => 'الاسم الكامل';

  @override
  String get verified => 'موثق';

  @override
  String get accountType => 'نوع الحساب';

  @override
  String get accountLevel => 'مستوى الحساب';

  @override
  String accountLevelWithValue(String level) {
    return 'المستوى $level';
  }

  @override
  String get accountLimit => 'الحد الأقصى';

  @override
  String get identityVerification => 'التحقق من الهوية';

  @override
  String get kycPhoneVerified => 'الهاتف موثق';

  @override
  String get kycPersonalInfo => 'المعلومات الشخصية';

  @override
  String get kycAddress => 'العنوان';

  @override
  String get kycCin => 'البطاقة الوطنية';

  @override
  String get kycSelfie => 'صورة شخصية';

  @override
  String get changePin => 'تغيير رمز PIN';

  @override
  String get logoutWalletSession => 'تسجيل الخروج من المحفظة';

  @override
  String get walletSessionClosed => 'تم إغلاق جلسة المحفظة';

  @override
  String get addAccountInMyName => 'إضافة حساب باسمي';

  @override
  String get addAccountSubtitle => 'أضف حساباً بنكياً باسمك لإجراء عملياتك بسهولة.';

  @override
  String get accountNameLabel => 'اسم الحساب';

  @override
  String get ribLabel => 'رقم الحساب البنكي (RIB)';

  @override
  String get useWalletPhone => 'استخدام رقم هاتف المحفظة';

  @override
  String get associatedPhoneLabel => 'رقم الهاتف المرتبط';

  @override
  String get phoneHintShort => '6 12 34 56 78';

  @override
  String get ribWarning => 'تحقق جيداً من رقم الحساب البنكي قبل الحفظ. لا يمكن تعديله بعد ذلك.';

  @override
  String get saveThisAccount => 'حفظ هذا الحساب';

  @override
  String get newBankAccount => 'حساب بنكي جديد';

  @override
  String get ribMustBe24Digits => 'يجب أن يتكون رقم الحساب البنكي من 24 رقماً';

  @override
  String get addBeneficiaryFailed => 'تعذرت إضافة الحساب';

  @override
  String get receivePayment => 'استلام دفعة';

  @override
  String get accountManagement => 'إدارة الحساب';

  @override
  String get payBill => 'دفع فاتورة';

  @override
  String get payMerchant => 'الدفع لدى تاجر';

  @override
  String get giftCards => 'بطاقات الهدايا';

  @override
  String get myCards => 'بطاقاتي';

  @override
  String get availableSection => 'متاحة';

  @override
  String get soonSection => 'قريباً';

  @override
  String get soonLabel => 'قريباً';

  @override
  String comingSoonMessage(String label) {
    return '$label قادم قريباً';
  }

  @override
  String get allServices => 'جميع الخدمات';

  @override
  String get mobileRecharge => 'شحن الهاتف';

  @override
  String get topUp => 'إعادة الشحن';

  @override
  String get transferAction => 'تحويل';

  @override
  String get withdraw => 'سحب';

  @override
  String get history => 'السجل';

  @override
  String get myWalletAccounts => 'حسابات محفظتي';

  @override
  String get eachAccountLinkedToPhone => 'كل حساب مرتبط برقم هاتف.';

  @override
  String get phoneMaskPlaceholder => '•••• •••• ••';

  @override
  String accountHolderBalance(String holder, String balance) {
    return '$holder · $balance درهم';
  }

  @override
  String get holder => 'صاحب الحساب';

  @override
  String get balancePlaceholder => '—';

  @override
  String get accountAddSoon => 'إضافة حساب آخر ستكون متاحة قريباً';

  @override
  String get addWalletAccount => 'إضافة حساب محفظة';

  @override
  String get historyTitle => 'السجل';

  @override
  String get today => 'اليوم';

  @override
  String get filterRecharges => 'إعادة الشحن';

  @override
  String get filterSent => 'المرسلة';

  @override
  String get filterReceived => 'المستلمة';

  @override
  String get filterCashOut => 'السحب';

  @override
  String get noTransactions => 'لا توجد عمليات';

  @override
  String get levelLabel => 'المستوى';

  @override
  String get subscriptionComingSoonMessage => 'الاشتراك في Wydad Pay سيصبح متاحاً قريباً. ابقَ على اطلاع!';

  @override
  String get digitalWallet => 'المحفظة الرقمية';

  @override
  String get verifiedBadge => 'موثق';

  @override
  String get availableBalanceLabel => 'الرصيد المتاح';

  @override
  String get moreAction => 'المزيد';

  @override
  String get latestOperations => 'آخر العمليات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get noOperation => 'لا توجد عمليات';

  @override
  String get subscriptionLabel => 'الاشتراك';

  @override
  String get season2026_27 => 'موسم 2026/27';

  @override
  String get supporterNamePlaceholder => 'اسم المشجع';

  @override
  String get tribuneInfoPlaceholder => 'المدرج • المقعد';

  @override
  String get showQRAccess => 'عرض رمز QR';

  @override
  String get nextMatch => 'المباراة القادمة';

  @override
  String get resellMatch => 'إعادة بيع المباراة';

  @override
  String get subscriptionDetails => 'تفاصيل الاشتراك';

  @override
  String get renewSubscription => 'تجديد الاشتراك';

  @override
  String get amountToDeposit => 'المبلغ المراد إيداعه';

  @override
  String get cashAgencyDescription => 'إيداع نقدي في الوكالة';

  @override
  String get minAmount50 => 'الحد الأدنى للمبلغ هو 50 درهماً';

  @override
  String get operationFailedContactSupport => 'فشلت العملية. يرجى الاتصال بالدعم.';

  @override
  String get connectionErrorRetry => 'خطأ في الاتصال. يرجى المحاولة مرة أخرى.';

  @override
  String get cashAgencyInfo => 'قدم الرمز وبطاقة الهوية في أي وكالة شريكة (Chaabi Cash, Damane Cash, Tashilat) لإتمام الإيداع.';

  @override
  String get getMyDepositCode => 'الحصول على رمز الإيداع';

  @override
  String get presentCodeAndCin => 'قدم هذا الرمز وبطاقة هويتك الوطنية عند الشباك.';

  @override
  String get depositCodeLabel => 'رمز الإيداع';

  @override
  String get amountLabel => 'المبلغ';

  @override
  String get balanceWillBeCredited => 'سيتم إضافة المبلغ إلى رصيدك بعد التحقق من الإيداع.';

  @override
  String get cardsLoadFailed => 'تعذر تحميل البطاقات';

  @override
  String get amountBetween50And1000 => 'يجب أن يكون المبلغ بين 50 و 1000 درهم';

  @override
  String get loadingCardsInProgress => 'جاري تحميل البطاقات...';

  @override
  String get noSavedCard => 'لا توجد بطاقة محفوظة';

  @override
  String get pleaseSelectCard => 'يرجى اختيار بطاقة';

  @override
  String get invalidCvv => 'رمز CVV غير صالح';

  @override
  String get genericErrorContactSupport => 'حدث خطأ. يرجى الاتصال بالدعم.';

  @override
  String get paymentCancelledOrFailed => 'تم إلغاء الدفع أو فشل';

  @override
  String get updatingBalance => 'جاري تحديث الرصيد...';

  @override
  String get rechargeAction => 'إعادة الشحن';

  @override
  String get topUpYourWalletAmount => 'اشحن محفظتك';

  @override
  String get transactionLimitLevel1 => 'الحد الأقصى للمعاملة: 1000 درهم (المستوى 1)';

  @override
  String get totalToPay => 'الإجمالي المستحق';

  @override
  String get loadingCards => 'جاري تحميل البطاقات...';

  @override
  String get retryLoadCards => 'إعادة محاولة تحميل البطاقات';

  @override
  String get noCardRefresh => 'لا توجد بطاقة. اضغط للتحديث';

  @override
  String get paymentCard => 'بطاقة الدفع';

  @override
  String selectCardToPay(String amount) {
    return 'اختر البطاقة لدفع $amount درهم';
  }

  @override
  String get noSavedCards => 'لا توجد بطاقات محفوظة';

  @override
  String get addCardFromProfile => 'أضف بطاقة من ملفك الشخصي';

  @override
  String get refresh => 'تحديث';

  @override
  String get cardDefault => 'بطاقة';

  @override
  String get maskedPanPlaceholder => '•••• •••• •••• ••••';

  @override
  String get confirmationTitle => 'تأكيد الدفع';

  @override
  String get enterCvvPrompt => 'أدخل رمز CVV الخاص ببطاقتك';

  @override
  String get cvvHint => 'CVV';

  @override
  String get rechargeDone => 'تمت إعادة الشحن!';

  @override
  String get rechargeSuccessMessage => 'تمت إعادة شحن محفظتك بنجاح.';

  @override
  String get rechargedAmount => 'المبلغ المشحون';

  @override
  String get newBalance => 'الرصيد الجديد';

  @override
  String get later => 'لاحقاً';

  @override
  String get createYourAccount => 'أنشئ حسابك';

  @override
  String get registerSubtitle => 'انضم إلى مجتمع الوداد واستفد من جميع الميزات';

  @override
  String get emailHint => 'your@email.com';

  @override
  String get phoneVerificationNote => 'سيتم إرسال رمز التحقق إلى هذا الرقم';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordMinHint => '6 أحرف على الأقل';

  @override
  String get passwordStrengthHint => 'استخدم الحروف والأرقام والرموز لكلمة مرور قوية';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get acceptTermsText => 'أوافق على الشروط والأحكام';

  @override
  String get acceptTermsRequired => 'يجب الموافقة على الشروط والأحكام';

  @override
  String get createMyAccount => 'إنشاء حسابي';

  @override
  String get alreadyRegistered => 'مسجل بالفعل؟ ';

  @override
  String get loginLink => 'تسجيل الدخول';

  @override
  String get welcomeBack => 'مرحبًا بعودتك';

  @override
  String get loginSubtitle => 'سجّل الدخول للوصول إلى تذاكرك ومحفظتك';

  @override
  String get passwordHintLogin => 'أدخل كلمة المرور';

  @override
  String get noAccountYet => 'ليس لديك حساب؟ ';

  @override
  String get createAccountLink => 'سجل الآن';

  @override
  String get onboardingSlide1Title => 'جميع تذاكرك في مكان واحد';

  @override
  String get onboardingSlide1Text => 'اشترِ، حوّل، وأدر تذاكر مباريات الوداد مباشرة من التطبيق.';

  @override
  String get onboardingSlide2Title => 'Wydad Pay، محفظتك الرقمية';

  @override
  String get onboardingSlide2Text => 'اشحن، حوّل، وادفع بسهولة مع محفظة Wydad Pay الآمنة.';

  @override
  String get onboardingSlide3Title => 'عِش تجربة الوداد';

  @override
  String get onboardingSlide3Text => 'صوّت لرجل المباراة، شارك في الاختبارات، واربح جوائز حصرية.';

  @override
  String get alreadyHaveAccount => 'لدي حساب بالفعل';

  @override
  String get continueWithoutAccount => 'المتابعة بدون حساب';

  @override
  String get mockTicketplace => 'إعادة بيع التذاكر';

  @override
  String get mockResale => ' منصة إعادة البيع بين المشجعين';

  @override
  String get mockFrom => 'ابتداءً من';

  @override
  String get mockFanZone => 'منطقة المشجعين';

  @override
  String get mockManOfMatch => 'رجل المباراة';

  @override
  String get mockLiveVote => 'تصويت مباشر';

  @override
  String get mockTicket => 'تذكرة';

  @override
  String get mockPremium => 'بريميوم';

  @override
  String get mockStadium => 'الملعب';

  @override
  String get mockGateSeat => 'البوابة A · المقعد 24';

  @override
  String get mockSubscription => 'اشتراك';

  @override
  String get mockSeason => 'موسم 2026/27';

  @override
  String get mockWydadPay => 'WYDAD PAY';

  @override
  String get mockAvailableBalance => 'الرصيد المتاح';

  @override
  String get mockTopUp => 'إعادة الشحن';

  @override
  String get mockTransfer => 'تحويل';

  @override
  String get mockWithdraw => 'سحب';

  @override
  String get mockMore => 'المزيد';

  @override
  String get mockMatchPlayer => 'رجل المباراة';

  @override
  String get mockLive => 'مباشر';

  @override
  String get mockQuizOfDay => 'اختبار اليوم';

  @override
  String get mockWinTickets => 'اربح تذاكر';

  @override
  String get chooseCategory => 'اختر فئة';

  @override
  String quantityRequestedExceedsStock(String requested, String available) {
    return 'المطلوب: $requested، المتاح: $available';
  }

  @override
  String get productUnavailable => 'المنتج غير متاح';

  @override
  String get maillotsOfficiel => 'القميص الرسمي';

  @override
  String get visaMastercard3ds => 'Visa / Mastercard · 3D Secure';

  @override
  String get wydadPayLabel => 'Wydad Pay';

  @override
  String get stadiumName => 'ملعب محمد الخامس';

  @override
  String get transfersButton => 'التحويلات';

  @override
  String get matchPlaceholder => 'مباراة';

  @override
  String pendingTransferLabel(String count) {
    return 'التحويلات المعلقة ($count)';
  }

  @override
  String get senderPlaceholder => 'مشجع';

  @override
  String receivedTicketFrom(String name) {
    return 'تذكرة مستلمة من $name';
  }

  @override
  String get inPendingLabel => 'قيد الانتظار';

  @override
  String get transferAcceptInfo => 'اقبل التحويل لاستلام التذكرة في حسابك.';

  @override
  String get refuse => 'رفض';

  @override
  String myOrdersSection(String count) {
    return 'طلباتي ($count)';
  }

  @override
  String get paidLabel => 'مدفوع';

  @override
  String get receivedLabel => 'مستلم';

  @override
  String get transferredLabel => 'محوّل';

  @override
  String get walletLabel => 'Wydad Pay';

  @override
  String paidOnPayment(String date, String method) {
    return 'تم الدفع في $date · عبر $method';
  }

  @override
  String get ticketFallback => 'تذكرة';

  @override
  String get validLabel => 'صالح';

  @override
  String ticketNumberLabel(String number) {
    return 'رقم $number';
  }

  @override
  String get billetterie => 'التذاكر';

  @override
  String get maxPerAccount => 'الأقصى لكل حساب';

  @override
  String get available => 'متاح';

  @override
  String get soldOut => 'نفد';

  @override
  String get fewSeatsLeft => 'بقي عدد قليل من المقاعد';

  @override
  String get paymentMethodLabel => 'طريقة الدفع';

  @override
  String get insufficientBalance => 'الرصيد غير كافٍ';

  @override
  String get pinCodeLabel => 'رمز PIN';

  @override
  String get pinCodeHint => 'رمز PIN مكون من 4 أرقام';

  @override
  String get cardBankLabel => 'بطاقة بنكية';

  @override
  String get payByCard => 'الدفع بأمان بالبطاقة';

  @override
  String get pinRequired => 'يرجى إدخال رمز PIN المكون من 4 أرقام';

  @override
  String get genericErrorMsg => 'حدث خطأ. يرجى المحاولة مرة أخرى.';

  @override
  String get processingTitle => 'جاري معالجة الدفع...';

  @override
  String get processingSubtitle => 'يرجى الانتظار لحظة';

  @override
  String get paymentSuccessTitle => 'تم الدفع بنجاح';

  @override
  String get paymentSuccessMessage => 'تمت معالجة دفعتك بنجاح.';

  @override
  String get backToEvents => 'العودة إلى المبارايات';

  @override
  String get myInfoSection => 'معلوماتي';

  @override
  String get passwordSection => 'كلمة المرور';

  @override
  String get supporterWac => 'مشجع الوداد';

  @override
  String get cinHintFull => 'مثال: BK123456';

  @override
  String get newPasswordHintMin => '8 أحرف على الأقل، حرف كبير، حرف صغير، ورقم';

  @override
  String get inProgressSection => 'قيد المعالجة';

  @override
  String get previousSection => 'السابقة';

  @override
  String get myOrdersTitle => 'طلباتي';

  @override
  String get orderLabel => 'طلب';

  @override
  String itemsCount(String count) {
    return '$count عنصر';
  }

  @override
  String get passedOn => 'تم في';

  @override
  String get deliveryExpected => 'التوصيل المتوقع';

  @override
  String get carrier => 'الناقل';

  @override
  String get carrierName => 'Wydad Express';

  @override
  String get deliveredStatus => 'تم التوصيل';

  @override
  String get stepConfirmed => 'مؤكد';

  @override
  String get stepPrepared => 'تم التجهيز';

  @override
  String get stepShipped => 'تم الإرسال';

  @override
  String get stepDelivered => 'تم التوصيل';

  @override
  String get statusLabel => 'الحالة';

  @override
  String get paymentLabel => 'الدفع';

  @override
  String get deliveryInfoSection => 'معلومات التوصيل';

  @override
  String get daysShort => 'ي';

  @override
  String get hoursShort => 'س';

  @override
  String get transferTicketTitle => 'تحويل التذكرة';

  @override
  String get transferTicketPrompt => 'أدخل بريد المستلم';

  @override
  String get errorCustomerId => 'خطأ: معرف العميل مفقود';

  @override
  String get transferDone => 'تم التحويل';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get ticketDetailTitle => 'تفاصيل التذكرة';

  @override
  String get ticketStatusLabel => 'حالة التذكرة';

  @override
  String get transferTicket => 'تحويل';

  @override
  String get wallet => 'المحفظة';

  @override
  String get referenceLabel => 'المرجع';

  @override
  String get maintenanceTitle => 'صيانة جارية';

  @override
  String get maintenanceMessage => 'التطبيق حالياً في وضع الصيانة. يرجى المحاولة لاحقاً.';

  @override
  String get updateRequiredTitle => 'تحديث مطلوب';

  @override
  String get updateOpenStore => 'جارٍ فتح المتجر...';

  @override
  String get supportUnavailableTitle => 'الدعم غير متوفر';

  @override
  String get supportUnavailableMessage => 'خدمة العملاء غير متوفرة حالياً. يرجى المحاولة لاحقاً.';

  @override
  String get transferTicketsButton => 'نقل التذاكر';

  @override
  String get receivedTicketsSection => 'التذاكر المستلمة';

  @override
  String get receivedFrom => 'مستلمة من';

  @override
  String get transferTicketsTitle => 'نقل التذاكر';

  @override
  String get selectTicketsHint => 'حدد التذاكر المراد إرسالها، واحدة تلو الأخرى أو طلبًا كاملًا دفعة واحدة.';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get deselectAll => 'إلغاء تحديد الكل';

  @override
  String get unavailable => 'غير متوفر';

  @override
  String get selectionLabel => 'التحديد';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get selectAtLeastOneTicket => 'اختر تذكرة واحدة على الأقل';

  @override
  String get unselectableNotice => 'لا يمكن اختيار التذاكر التي تم نقلها بالفعل أو المعروضة لإعادة البيع.';

  @override
  String get qrWillAppear => 'سيظهر رمز QR قبل المباراة بثلاث ساعات';

  @override
  String get availableIn => 'متاح في غضون';

  @override
  String get kickoffIn => 'انطلاق المباراة بعد';

  @override
  String get matchStarted => 'بدأت المباراة';

  @override
  String get presentCodeAtEntrance => 'اعرض هذا الرمز عند المدخل. يتم رفع السطوع تلقائيًا.';

  @override
  String get transferExplanation => 'نقل مجاني إلى شخص قريب. بمجرد الإرسال، لا يمكن إلغاؤه: يمكن للمستلم فقط قبوله أو رفضه.';

  @override
  String get ticketsToTransfer => 'التذاكر المراد نقلها';

  @override
  String get recipientEmail => 'بريد المستلم الإلكتروني';

  @override
  String get or => 'أو';

  @override
  String get scanProfileQR => 'مسح رمز QR الخاص بملفه الشخصي';

  @override
  String get youWillSend => 'أنت على وشك إرسال';

  @override
  String get irreversibleWarning => 'إجراء لا رجعة فيه. بمجرد الإرسال، لن تتمكن من إلغاء هذا النقل. يمكن للمستلم فقط قبوله أو رفضه.';

  @override
  String get transferHistory => 'سجل النقل';

  @override
  String get sent => 'المرسلة';

  @override
  String get received => 'المستلمة';

  @override
  String get noTransfers => 'لا توجد عمليات نقل';

  @override
  String get transferHistoryExplanation => 'يبقى النقل \"قيد الانتظار\" حتى يرد المستلم. هو الوحيد الذي يمكنه قبوله أو رفضه: لا يمكن إلغاء النقل المرسل. بمجرد القبول، تُصدر التذكرة باسمه ولن يعود رمز QR القديم صالحًا. في حالة الرفض، تعود التذكرة إليك.';

  @override
  String get ticketSingularLower => 'تذكرة';

  @override
  String get saleOpenLabel => 'التذاكر متوفرة';

  @override
  String get saleClosedLabel => 'التذاكر مغلقة';

  @override
  String get readMore => 'اقرأ الخبر';

  @override
  String get allEvents => 'كل المباريات';

  @override
  String get allNews => ' الخبر';

  @override
  String get wpPhoneNumber => 'رقم الهاتف';

  @override
  String get wpAll => 'الكل';

  @override
  String get wpCopy => 'نسخ';

  @override
  String get wpShare => 'مشاركة';

  @override
  String get wpPinCode => 'الرمز السري';

  @override
  String get wpEnterPinToValidate => 'أدخل رمزك السري لتأكيد ';

  @override
  String get wpForgotPinQ => 'نسيت الرمز السري؟';

  @override
  String get wpErrServer => 'الخادم لا يستجيب. حاول مرة أخرى.';

  @override
  String get wpErrNetwork => 'تعذر الاتصال. تحقق من شبكتك.';

  @override
  String get wpErrLoad => 'تعذر التحميل.';

  @override
  String get wpErrOperation => 'تعذرت العملية.';

  @override
  String get wpErrDelete => 'تعذر الحذف.';

  @override
  String get wpErrCreate => 'فشل إنشاء المحفظة.';

  @override
  String get wpErrOtp => 'رمز غير صالح أو منتهي الصلاحية.';

  @override
  String get wpErrSetPin => 'تعذر حفظ الرمز السري.';

  @override
  String get wpErrLogin => 'تعذر تسجيل الدخول.';

  @override
  String get wpErrSendCode => 'تعذر إرسال الرمز.';

  @override
  String get wpErrResetPin => 'تعذرت إعادة تعيين الرمز السري.';

  @override
  String get wpErrChangePin => 'تعذر تغيير الرمز السري.';

  @override
  String get wpErrLogout => 'تعذر تسجيل الخروج.';

  @override
  String get wpErrClose => 'لا يمكن إغلاق المحفظة.';

  @override
  String get wpErrCardTopup => 'فشل الشحن بالبطاقة.';

  @override
  String get wpErrReference => 'تعذر إنشاء المرجع.';

  @override
  String get wpErrRecipient => 'المستلم غير موجود.';

  @override
  String get wpErrNumberNotFound => 'هذا الرقم غير موجود.';

  @override
  String get wpErrSend => 'فشل الإرسال.';

  @override
  String get wpErrTransferImpossible => 'التحويل غير ممكن.';

  @override
  String get wpErrTransfer => 'فشل التحويل البنكي.';

  @override
  String get wpErrWithdrawCode => 'تعذر إنشاء رمز السحب.';

  @override
  String get wpErrAddAccount => 'تعذرت إضافة الحساب.';

  @override
  String get wpErrKyc => 'التحقق غير متاح.';

  @override
  String get wpErrStatus => 'الحالة غير متاحة.';

  @override
  String get wpErrUpgrade => 'فشلت الترقية.';

  @override
  String get wpEnterAmount => 'أدخل مبلغًا.';

  @override
  String wpMinAmount(String tpMad) {
    return 'الحد الأدنى للمبلغ: $tpMad.';
  }

  @override
  String wpLimitPerOpLevel(String tpMad, String level) {
    return 'الحد لكل عملية: $tpMad (المستوى $level).';
  }

  @override
  String wpInsufficientBalance(String tpMad) {
    return 'رصيد غير كافٍ: لديك $tpMad.';
  }

  @override
  String get wpOpResale => 'إعادة بيع Ticketplace';

  @override
  String get wpTickets => 'التذاكر';

  @override
  String get wpTopup => 'شحن';

  @override
  String get wpSend => 'إرسال';

  @override
  String get wpReceived => 'مستلم';

  @override
  String get wpWithdrawToBank => 'سحب إلى بنكي';

  @override
  String get wpCashWithdrawal => 'سحب نقدي';

  @override
  String get wpMobileTopup => 'تعبئة الهاتف';

  @override
  String get wpWacTicketing => 'شباك تذاكر الوداد';

  @override
  String get wpWalletTopup => 'شحن المحفظة';

  @override
  String get wpBankTransfer => 'تحويل بنكي';

  @override
  String get wpAgentCode => 'رمز الوكيل';

  @override
  String get wpPending => 'قيد المعالجة';

  @override
  String get wpFailed => 'فشلت';

  @override
  String get wpResaleCredit => 'رصيد إعادة البيع';

  @override
  String get wpTicketPayment => 'دفع التذاكر';

  @override
  String get wpReception => 'استلام';

  @override
  String get wpWithdrawal => 'سحب';

  @override
  String get wpToday => 'اليوم';

  @override
  String get wpYesterday => 'أمس';

  @override
  String wpPinWrongLeft(String left) {
    return 'رمز سري غير صحيح. تبقى $left محاولة.';
  }

  @override
  String get wpPinWrong => 'رمز سري غير صحيح.';

  @override
  String get wpLockedLong => 'تم قفل محفظتك مؤقتًا بعد عدة رموز خاطئة. أعد تعيين رمزك السري.';

  @override
  String get wpPinWillBeAsked => 'سيُطلب منك رمزك السري.';

  @override
  String get wpBackToWallet => 'العودة إلى المحفظة';

  @override
  String get wpReceiptTitle => 'إيصال Wydad Pay';

  @override
  String get wpShareReceipt => 'إبلاغ المستلم';

  @override
  String get wpDownloadReceipt => 'تحميل الإيصال';

  @override
  String get wpCodesMismatch => 'الرمزان غير متطابقين. أعد المحاولة.';

  @override
  String get wpPinReset => 'تمت إعادة تعيين الرمز السري.';

  @override
  String get wpForgotPin => 'نسيت الرمز السري';

  @override
  String get wpSmsCode => 'الرمز المستلم عبر SMS';

  @override
  String wpEnterCodeSentTo(String wpMaskPhone) {
    return 'أدخل الرمز المكون من 6 أرقام المرسل إلى $wpMaskPhone.';
  }

  @override
  String wpEnterCodeSentToPretty(String wpPrettyPhone) {
    return 'أدخل الرمز المكون من 6 أرقام المرسل إلى $wpPrettyPhone.';
  }

  @override
  String get wpEnterSmsCode => 'أدخل الرمز المكون من 6 أرقام المستلم عبر SMS.';

  @override
  String get wpResendCode => 'إعادة إرسال الرمز';

  @override
  String get wpContinue => 'متابعة';

  @override
  String get wpNewCodeCaps => 'رمز جديد';

  @override
  String get wpNewPin => 'رمز سري جديد';

  @override
  String get wpConfirmCode => 'أكد الرمز';

  @override
  String get wpAvoidSimple => 'تجنب التسلسلات البسيطة مثل 1234';

  @override
  String get wpEnterAgain => 'أدخله مرة ثانية';

  @override
  String get wpAvoidSame => 'تجنب 4 أرقام متطابقة (مثل 1111).';

  @override
  String get wpAvoidSequence => 'تجنب تسلسل الأرقام (مثل 1234).';

  @override
  String get wpWelcomeTitle => 'مرحبًا بك في Wydad Pay';

  @override
  String get wpWelcomeText => 'ادفع ثمن تذاكرك ومشترياتك من المتجر، واستلم أموال إعادة البيع، وأرسل الرصيد إلى أحبائك.';

  @override
  String get wpSignIn => 'تسجيل الدخول';

  @override
  String get wpHaveAccount => 'لدي حساب Wydad Pay بالفعل';

  @override
  String get wpCreateAccount => 'إنشاء حساب';

  @override
  String get wpQuickSignup => 'تسجيل سريع ومجاني في دقيقة واحدة';

  @override
  String get wpPerkPay => 'دفع بلمسة واحدة، مؤكد برمزك السري.';

  @override
  String get wpPerkResale => 'تصل أموال إعادة بيعك على Ticketplace إلى رصيدك.';

  @override
  String get wpMobileNumber => 'رقم الهاتف المحمول';

  @override
  String get wpFirstName => 'الاسم الشخصي';

  @override
  String get wpLastName => 'الاسم العائلي';

  @override
  String get wpCinNumber => 'رقم البطاقة الوطنية';

  @override
  String get wpCreateMyWallet => 'إنشاء Wydad Pay الخاص بي';

  @override
  String get wpStep1of4 => 'الخطوة 1 من 4';

  @override
  String get wpCreateYourWallet => 'أنشئ محفظتك';

  @override
  String get wpFillDetails => 'أدخل بياناتك لتفعيل حسابك.';

  @override
  String get wpCinHint => 'مثال: BK123456';

  @override
  String get wpPhoneIdNote => 'يصبح رقم الهاتف هذا معرّف محفظتك: على هذا الرقم يرسل لك أحباؤك المال.';

  @override
  String get wpContinueSignup => 'متابعة التسجيل';

  @override
  String get wpAlreadyRegistered => 'مسجل بالفعل؟ ';

  @override
  String get wpNewCodeSent => 'تم إرسال رمز جديد.';

  @override
  String get wpStep2of4 => 'الخطوة 2 من 4';

  @override
  String get wpEditMyInfo => 'تعديل معلوماتي';

  @override
  String get wpVerify => 'تحقق';

  @override
  String get wpReady => 'Wydad Pay الخاص بك جاهز. اشحنه لدفع ثمن تذاكرك.';

  @override
  String get wpLastStep => 'الخطوة الأخيرة';

  @override
  String wpStepXof4(String confirm43) {
    return 'الخطوة $confirm43 من 4';
  }

  @override
  String get wpCreatePin => 'أنشئ رمزك السري';

  @override
  String get wpPinUsage => 'سيُطلب لتأكيد عملياتك';

  @override
  String wpConnectedTo(String wpMaskPhone) {
    return 'متصل بالمحفظة $wpMaskPhone.';
  }

  @override
  String get wpLockedShort => 'المحفظة مقفلة مؤقتًا. استخدم «نسيت الرمز السري؟».';

  @override
  String get wpVerificationCaps => 'التحقق';

  @override
  String get wpYourPin => 'رمزك السري';

  @override
  String wpEnterPinOf(String wpMaskPhone) {
    return 'أدخل الرمز السري لـ Wydad Pay $wpMaskPhone';
  }

  @override
  String get wpLoginTitle => 'الدخول إلى محفظتك';

  @override
  String get wpLoginSub => 'أدخل رقم الهاتف المرتبط بـ Wydad Pay الخاص بك.';

  @override
  String get wpNoWalletYet => 'لا تملك محفظة بعد؟ ';

  @override
  String get wpTopUp => 'شحن';

  @override
  String get wpHowTopup => 'كيف تريد شحن Wydad Pay الخاص بك؟';

  @override
  String get wpBankCard => 'بطاقة بنكية';

  @override
  String get wpInstantCards => 'فوري · Visa، Mastercard';

  @override
  String get wpFromYourBank => 'من بنكك إلى RIB المحفظة';

  @override
  String get wpCashAtAgency => 'نقدًا في وكالة';

  @override
  String wpLimitAtLevel(String tpMad, String level) {
    return 'الحد لكل عملية: $tpMad في المستوى $level.';
  }

  @override
  String wpAvailableBalanceX(String tpMad) {
    return 'الرصيد المتاح: $tpMad';
  }

  @override
  String wpLimitPerOpLevel2(String tpMad, String level) {
    return 'الحد لكل عملية: $tpMad (المستوى $level)';
  }

  @override
  String get wpByCard => 'بالبطاقة البنكية';

  @override
  String get wpAmountToTopup => 'المبلغ المراد شحنه';

  @override
  String get wpPayWith => 'الدفع بـ';

  @override
  String get wpCards3ds => 'Visa، Mastercard · دفع آمن 3D Secure';

  @override
  String get wpCardNextStep => 'أدخل بطاقتك أو اختر بطاقة محفوظة في الخطوة التالية.';

  @override
  String get wpPaymentCancelled => 'تم إلغاء الدفع أو رفضه من قبل بنكك.';

  @override
  String wpCardEnding(String substring) {
    return 'بطاقة •••• $substring';
  }

  @override
  String get wpTopupDone => 'تم الشحن';

  @override
  String wpNewBalanceX(String tpMad) {
    return 'الرصيد الجديد: $tpMad';
  }

  @override
  String get wpDate => 'التاريخ';

  @override
  String get wpMethod => 'الوسيلة';

  @override
  String get wpReference => 'المرجع';

  @override
  String get wpFees => 'الرسوم';

  @override
  String get wpTotalToTopup => 'المجموع المراد شحنه';

  @override
  String get wpMyCards => 'بطاقاتي';

  @override
  String wpExpiresOn(String ccardExpiryDate) {
    return 'تنتهي في $ccardExpiryDate';
  }

  @override
  String get wpNewCard => 'بطاقة جديدة';

  @override
  String get wpEnterAnotherCard => 'إدخال بطاقة أخرى';

  @override
  String get wpCardNumber => 'رقم البطاقة';

  @override
  String get wpExpiry => 'تاريخ الانتهاء';

  @override
  String get wpSecure3ds => 'دفع آمن 3D Secure · Visa · Mastercard';

  @override
  String get wpConfirmTopup => 'تأكيد وشحن';

  @override
  String get wpEditAmount => 'تعديل المبلغ';

  @override
  String get wpPartnerInstitution => 'مؤسسة دفع شريكة';

  @override
  String get wpByBankTransfer => 'بالتحويل البنكي';

  @override
  String get wpRibTopupText => 'قم بتحويل من بنكك إلى RIB محفظتك. يُضاف المبلغ إلى رصيدك فور استلامه.';

  @override
  String get wpDelayByBank => 'مدة الاستلام حسب بنكك.';

  @override
  String get wpTransferOwnName => 'يجب أن يأتي التحويل من حساب باسمك.';

  @override
  String get wpNotifiedCredited => 'يتم إشعارك فور إضافة المبلغ.';

  @override
  String get wpMyWalletRibCaps => 'RIB محفظتي';

  @override
  String get wpRibPending => 'RIB قيد التخصيص';

  @override
  String get wpRibCopied => 'تم نسخ RIB';

  @override
  String wpRibShare(String fullName, String wpPrettyRib) {
    return 'RIB الخاص بـ Wydad Pay ($fullName): $wpPrettyRib';
  }

  @override
  String get wpPaymentRefCaps => 'مرجع الدفع';

  @override
  String get wpShowRefPay => 'قدّم هذا المرجع في الوكالة وادفع ';

  @override
  String get wpInCash => ' نقدًا.';

  @override
  String get wpValidUntil => 'صالح حتى';

  @override
  String get wpAcceptedAgencies => 'الوكالات المقبولة';

  @override
  String get wpAmountToPay => 'المبلغ المراد دفعه';

  @override
  String get wpCreditedOnAgencyPay => 'يُضاف المبلغ إلى رصيدك فور الدفع في الوكالة. ستتلقى إشعارًا.';

  @override
  String get wpAmountToDeposit => 'المبلغ المراد إيداعه';

  @override
  String get wpDepositAtAgency => 'أودع هذا المبلغ نقدًا في وكالة ';

  @override
  String get wpWithRefYouGet => '، بالمرجع الذي ستتلقاه.';

  @override
  String get wpGetMyReference => 'الحصول على مرجعي';

  @override
  String get wpOr => ' أو ';

  @override
  String get wpRefCopied => 'تم نسخ المرجع';

  @override
  String get wpTransferVerb => 'تحويل';

  @override
  String get wpWhoSendMoney => 'إلى من تريد إرسال المال؟';

  @override
  String get wpByPhone => 'برقم الهاتف';

  @override
  String get wpInstantToWallet => 'فوري، إلى Wydad Pay آخر';

  @override
  String get wpByRib => 'عبر RIB';

  @override
  String get wpTransferToBankAccount => 'تحويل إلى حساب بنكي';

  @override
  String get wpSendCredit => 'إرسال رصيد';

  @override
  String get wpSendToWhom => 'إلى من ترسل؟';

  @override
  String get wpRecipientActive => 'يجب أن يكون لدى المستلم Wydad Pay نشط.';

  @override
  String get wpRecent => 'الأخيرة';

  @override
  String get wpConfirmSend => 'تأكيد الإرسال';

  @override
  String get wpYouSend => 'أنت ترسل';

  @override
  String get wpSendWarn => 'لا يمكن إلغاء الإرسال بعد تأكيده. تحقق جيدًا من المستلم.';

  @override
  String get wpRecipient => 'المستلم';

  @override
  String get wpPhone => 'الهاتف';

  @override
  String get wpMessage => 'رسالة';

  @override
  String get wpFree => 'مجاني';

  @override
  String get wpBalanceAfterSend => 'الرصيد بعد الإرسال';

  @override
  String get wpCreditSent => 'تم إرسال الرصيد';

  @override
  String get wpNewBalance => 'الرصيد الجديد';

  @override
  String get wpNewRecipient => 'مستلم جديد';

  @override
  String get wpAmountToSend => 'المبلغ المراد إرساله';

  @override
  String get wpMessageOptional => 'رسالة (اختياري)';

  @override
  String get wpMessageHint => 'مثال: مقعدك ليوم السبت';

  @override
  String get wpConfirmTransfer => 'تأكيد التحويل';

  @override
  String get wpYouTransfer => 'أنت تحوّل';

  @override
  String get wpTransferWarn => 'تحقق جيدًا من الاسم وRIB: لا يمكن إلغاء التحويل بعد تأكيده.';

  @override
  String get wpBeneficiary => 'المستفيد';

  @override
  String get wpEstimatedReceipt => 'الاستلام المتوقع';

  @override
  String get wpDependsOnBank => 'حسب البنك';

  @override
  String get wpBalanceAfterTransfer => 'الرصيد بعد التحويل';

  @override
  String get wpTransferSent => 'تم إرسال التحويل';

  @override
  String get wpStatus => 'الحالة';

  @override
  String get wpProcessing => 'قيد المعالجة';

  @override
  String get wpRibTransferTitle => 'تحويل عبر RIB';

  @override
  String get wpBeneficiaryName => 'اسم المستفيد';

  @override
  String get wpFullNameHint => 'الاسم الكامل';

  @override
  String get wpRib24 => 'RIB (24 رقمًا)';

  @override
  String wpDigitsOf24(String n) {
    return '$n رقم من 24';
  }

  @override
  String wpDigitsOf24b(String length) {
    return '$length رقم من 24';
  }

  @override
  String get wpEnter24Digits => 'أدخل أرقام RIB الـ 24.';

  @override
  String get wpAmountToTransfer => 'المبلغ المراد تحويله';

  @override
  String get wpReviewTransfer => 'مراجعة التحويل';

  @override
  String get wpWithdrawVerb => 'سحب';

  @override
  String get wpAvailableBalanceColon => 'الرصيد المتاح: ';

  @override
  String get wpToMyBankAccount => 'إلى حسابي البنكي';

  @override
  String get wpTransferToOwnAccount => 'تحويل إلى حساب باسمك';

  @override
  String get wpCashAtAgent => 'نقدًا لدى وكيل';

  @override
  String get wpAddOwnAccount => 'إضافة حساب باسمي';

  @override
  String get wpAccountHolder => 'صاحب الحساب';

  @override
  String get wpSaveAccount => 'حفظ الحساب';

  @override
  String get wpConfirmWithdraw => 'تأكيد السحب';

  @override
  String get wpYouWithdraw => 'أنت تسحب';

  @override
  String wpWithdrawX(String tpMad) {
    return 'سحب $tpMad';
  }

  @override
  String get wpTo => 'إلى';

  @override
  String get wpDependsOnYourBank => 'حسب بنكك';

  @override
  String get wpBalanceAfterWithdraw => 'الرصيد بعد السحب';

  @override
  String get wpWithdrawRequested => 'تم طلب السحب';

  @override
  String get wpToYourBankAccount => 'إلى حسابك البنكي';

  @override
  String get wpDestinationAccount => 'الحساب المستلم';

  @override
  String get wpDefaultCaps => 'افتراضي';

  @override
  String get wpAddMyBankAccount => 'إضافة حسابي البنكي';

  @override
  String get wpAddAnotherOwnAccount => 'إضافة حساب آخر باسمي';

  @override
  String get wpAmountToWithdraw => 'المبلغ المراد سحبه';

  @override
  String get wpGetMyCode => 'الحصول على رمزي';

  @override
  String get wpAgencies => 'الوكالات';

  @override
  String get wpCodeValidity => 'صلاحية الرمز';

  @override
  String get wpWithdrawCodeCaps => 'رمز السحب';

  @override
  String get wpShowCodeCin => 'قدّم هذا الرمز وبطاقتك الوطنية في الشباك لاستلام ';

  @override
  String get wpAmountBlocked => 'المبلغ المحجوز';

  @override
  String get wpBlockedNote => 'المبلغ محجوز من رصيدك. إذا لم يُسحب قبل انتهاء الصلاحية، يُعاد إليك.';

  @override
  String get wpWithdrawAtAgency => 'اسحب أموالك نقدًا من وكالة ';

  @override
  String get wpWithCodeYouGet => '، بالرمز الذي ستتلقاه.';

  @override
  String get wpGetWithdrawCode => 'الحصول على رمز السحب';

  @override
  String get wpCard => 'بطاقة';

  @override
  String get wpMyAccount => 'حسابي';

  @override
  String get wpCompleted => 'مكتملة';

  @override
  String get wpSwitchWalletQ => 'تغيير المحفظة؟';

  @override
  String get wpSwitchText1 => 'سيتم تسجيل خروجك من المحفظة ';

  @override
  String get wpSwitchText2 => '. يمكنك بعد ذلك الدخول إلى حساب آخر برقمه ورمزه السري.';

  @override
  String get wpSignOutAndSwitch => 'تسجيل الخروج والتغيير';

  @override
  String get wpCancel => 'إلغاء';

  @override
  String get wpCloseWalletQ => 'إغلاق محفظتي؟';

  @override
  String get wpWithdrawFirst => 'اسحب رصيدك أولًا (';

  @override
  String get wpCloseFinal => 'الإغلاق نهائي: سيتم إلغاء تفعيل حسابك وخدمات الدفع.';

  @override
  String get wpWithdrawMyBalance => 'سحب رصيدي';

  @override
  String get wpClosePermanently => 'إغلاق نهائي';

  @override
  String get wpAccountManagement => 'إدارة الحساب';

  @override
  String get wpMyWydadPay => 'Wydad Pay الخاص بي';

  @override
  String get wpMyInfo => 'معلوماتي';

  @override
  String get wpInfoFromCreation => 'تم إدخالها عند إنشاء المحفظة.';

  @override
  String get wpLimitUpgrade => 'ترقية الحد';

  @override
  String get wpLimitUpgradeText => 'انتقل من 1000 درهم إلى 4000 أو 20000 درهم بفضل التحقق البيومتري من هويتك.';

  @override
  String get wpUpgradeVerb => 'ترقية';

  @override
  String wpLevelReviewCaps(String level) {
    return 'المستوى $level · قيد التحقق';
  }

  @override
  String wpLevelCaps(String level) {
    return 'المستوى $level';
  }

  @override
  String get wpSecretPin => 'الرمز السري';

  @override
  String get wpChangePinText => 'غيّر رمزك السري المكون من 4 أرقام، المستخدم لتأمين عملياتك وتأكيدها.';

  @override
  String get wpChangePinBtn => 'تغيير الرمز السري';

  @override
  String get wpPinChanged => 'تم تغيير رمزك السري.';

  @override
  String get wpSavedCards => 'البطاقات المحفوظة';

  @override
  String get wpSavedCardsText => 'اطلع على البطاقات البنكية المحفوظة لعمليات الشحن واحذفها.';

  @override
  String get wpManageCards => 'إدارة بطاقاتي';

  @override
  String get wpSwitchWallet => 'تغيير المحفظة';

  @override
  String get wpSwitchWalletText => 'سجّل الخروج من هذه المحفظة للدخول إلى حساب Wydad Pay آخر.';

  @override
  String get wpWalletClosure => 'إغلاق المحفظة';

  @override
  String get wpWalletClosureText => 'أغلق حساب Wydad Pay نهائيًا. يجب سحب رصيدك مسبقًا.';

  @override
  String get wpCloseMyWallet => 'إغلاق محفظتي';

  @override
  String get wpLevel1Req => 'رقم الهاتف والبطاقة الوطنية';

  @override
  String get wpLevel2Req => 'تحقق بيومتري: البطاقة الوطنية + صورة ذاتية';

  @override
  String get wpLevel3Req => 'تحقق بيومتري كامل';

  @override
  String get wpKycLinkMissing => 'لم يتم استلام رابط التحقق. حاول مرة أخرى.';

  @override
  String wpNowLevel(String target) {
    return 'تهانينا! أنت الآن في المستوى $target.';
  }

  @override
  String get wpKycSent => 'تم إرسال التحقق. سنُعلمك فور الموافقة عليه.';

  @override
  String get wpUpgrade => 'الترقية';

  @override
  String get wpRaiseLimit => 'ارفع حدك';

  @override
  String get wpLimitByLevel => 'الحد لكل عملية حسب مستوى التحقق من هويتك.';

  @override
  String get wpCurrent => 'الحالي';

  @override
  String get wpPerOperation => 'لكل عملية';

  @override
  String get wpDocsEncrypted => 'وثائقك مشفرة وتُستخدم فقط للتحقق من هويتك.';

  @override
  String get wpMaxLevel => 'تم بلوغ أعلى مستوى';

  @override
  String get wpVerificationPending => 'التحقق قيد المعالجة';

  @override
  String wpGoToLevel(String level1) {
    return 'الانتقال إلى المستوى $level1';
  }

  @override
  String get wpIdVerification => 'التحقق من الهوية';

  @override
  String get wpKycDone => 'أنهيت التحقق';

  @override
  String get wpPinDifferent => 'اختر رمزًا مختلفًا عن الحالي.';

  @override
  String get wpLockedTooMany => 'تم قفل المحفظة بعد محاولات كثيرة. أعد تعيين رمزك السري.';

  @override
  String wpCurrentPinWrong(String remainingAttempts) {
    return 'الرمز السري الحالي غير صحيح. تبقى $remainingAttempts محاولة.';
  }

  @override
  String get wpEnter4DigitPin => 'أدخل رمزك السري المكون من 4 أرقام';

  @override
  String get wpCurrentPin => 'الرمز السري الحالي';

  @override
  String get wpChangeMyPin => 'تغيير رمزي السري';

  @override
  String wpStepXof3(String step) {
    return 'الخطوة $step من 3';
  }

  @override
  String get wpDeleteCardQ => 'حذف هذه البطاقة؟';

  @override
  String wpCardWillBeRemoved(String cardschemeCarte, String cardmaskedPan) {
    return 'لن تُقترح $cardschemeCarte $cardmaskedPan بعد الآن لعمليات الشحن.';
  }

  @override
  String wpCardWillBeRemoved2(String cardscheme, String cardmaskedPan) {
    return 'لن تُقترح $cardscheme $cardmaskedPan بعد الآن لعمليات الشحن.';
  }

  @override
  String get wpDeleteCard => 'حذف البطاقة';

  @override
  String get wpCardDeleted => 'تم حذف البطاقة.';

  @override
  String get wpSavedCardsSub => 'البطاقات البنكية المحفوظة لعمليات الشحن.';

  @override
  String get wpNoSavedCard => 'لا توجد بطاقة محفوظة';

  @override
  String get wpEnterCardNextTopup => 'ستدخل بطاقتك عند الشحن القادم.';

  @override
  String wpExpiresOn2(String cardcardExpiryDate) {
    return 'تنتهي في $cardcardExpiryDate';
  }

  @override
  String get wpDelete => 'حذف';

  @override
  String get wpCardNotStored => 'لا يُحفظ رقم البطاقة الكامل أبدًا في التطبيق.';

  @override
  String get wpChoosePinToFinish => 'اختر رمزك السري لإكمال التفعيل.';

  @override
  String get wpLatestOpsCaps => 'آخر العمليات';

  @override
  String get wpSeeAll => 'عرض الكل ›';

  @override
  String get wpNoOperation => 'لا توجد عمليات';

  @override
  String get wpTopupToStart => 'اشحن محفظتك للبدء.';

  @override
  String get wpAvailableBalanceCaps => 'الرصيد المتاح';

  @override
  String wpLevelLimit(String level, String tpMad) {
    return 'المستوى $level · الحد $tpMad ›';
  }

  @override
  String get wpMore => 'المزيد';

  @override
  String get wpTopups => 'الشحنات';

  @override
  String get wpSends => 'المرسلة';

  @override
  String get wpReceivedPl => 'المستلمة';

  @override
  String get wpWithdrawals => 'السحوبات';

  @override
  String get wpHistory => 'السجل';

  @override
  String get wpTotalInCaps => 'مجموع المداخيل';

  @override
  String get wpTotalOutCaps => 'مجموع المصاريف';

  @override
  String get wpNoOpOfType => 'لا توجد عمليات من هذا النوع حاليًا.';

  @override
  String get wpLabel => 'الوصف';

  @override
  String get wpDetail => 'التفاصيل';

  @override
  String get wpResaleNote => 'سعر البيع مطروحًا منه رسوم إعادة البيع (5٪). التفاصيل في «إعلاناتي» على Ticketplace.';

  @override
  String get wpTicketsNote => 'تذاكرك موجودة في «تذاكري» الخاصة بالمباراة، من قسم الأحداث.';

  @override
  String get wpReportProblem => 'الإبلاغ عن مشكلة';

  @override
  String wpComplaintBody(String receipt) {
    return 'شكوى Wydad Pay\n$receipt';
  }

  @override
  String get wpComplaint => 'شكوى Wydad Pay';

  @override
  String get wpTransferInitiated => 'تم بدء التحويل';

  @override
  String get wpBankProcessing => 'قيد المعالجة من طرف البنك';

  @override
  String get wpReceivedOnAccount => 'تم الاستلام في حسابك';

  @override
  String get wpCardTransferCash => 'بطاقة أو تحويل أو نقدًا';

  @override
  String get wpToNumberOrRib => 'إلى رقم أو RIB';

  @override
  String get wpToBankOrAgent => 'إلى بنكي أو لدى وكيل';

  @override
  String get wpReceive => 'استلام';

  @override
  String get wpByPhoneOrRib => 'برقم الهاتف أو RIB';

  @override
  String get wpAllYourOps => 'جميع عملياتك';

  @override
  String get wpLevelPinInfo => 'المستوى، الرمز السري، المعلومات';

  @override
  String get wpPayBill => 'أداء فاتورة';

  @override
  String get wpPayMerchant => 'الدفع لتاجر';

  @override
  String get wpGiftCards => 'بطاقات الهدايا';

  @override
  String get wpAllServices => 'جميع الخدمات';

  @override
  String get wpReceivePayment => 'استلام دفعة';

  @override
  String get wpSoonCaps => 'قريبًا';

  @override
  String wpSoonAvailable(String s1) {
    return '$s1: متاح قريبًا في محفظتك.';
  }

  @override
  String get wpReceiveText => 'لتتلقى المال، أعطِ أحباءك رقم الهاتف المرتبط بمحفظتك أو RIB الخاص بها.';

  @override
  String get wpMyNumber => 'رقمي';

  @override
  String get wpMyRib => 'RIB الخاص بي';

  @override
  String get wpMyWalletNumberCaps => 'رقم محفظتي';

  @override
  String get wpNumberCopied => 'تم نسخ الرقم';

  @override
  String wpSendMeMoney(String wpPrettyPhone) {
    return 'أرسل لي المال على Wydad Pay الخاص بي: $wpPrettyPhone';
  }

  @override
  String get wpReceivePhoneNote => 'فوري من Wydad Pay آخر: يختار المرسل «تحويل › برقم الهاتف».';

  @override
  String get wpReceiveRibNote => 'من أي بنك، عبر التحويل. المدة حسب بنك المرسل.';

  @override
  String get wpNotifiedMoneyArrives => 'يتم إشعارك فور وصول المال إلى رصيدك.';

  @override
  String wpOpsRange(String v, String v2, String total) {
    return 'العمليات $v إلى $v2 من $total';
  }

  @override
  String wpCardWillBeRemoved3(String wpCard, String cardmaskedPan) {
    return 'لن تُقترح $wpCard $cardmaskedPan بعد الآن لعمليات الشحن.';
  }

  @override
  String get wpOperation => 'عملية';

  @override
  String get wpLevel1 => 'المستوى 1';

  @override
  String get wpLevel2 => 'المستوى 2';

  @override
  String get wpLevel3 => 'المستوى 3';

  @override
  String get tpAll => 'الكل';

  @override
  String get tpFootball => 'كرة القدم';

  @override
  String get tpBasketball => 'كرة السلة';

  @override
  String get tpEvents => 'الأحداث';

  @override
  String get tpEventTypeCaps => 'نوع الحدث';

  @override
  String get tpTicketing => 'شباك التذاكر';

  @override
  String get tpTickets => 'التذاكر';

  @override
  String get tpPrice => 'السعر';

  @override
  String get tpReview => 'المراجعة';

  @override
  String get tpPinCode => 'الرمز السري';

  @override
  String get tpEnterPinToPay => 'أدخل رمزك السري لدفع ';

  @override
  String get tpWithWydadPay => ' عبر Wydad Pay.';

  @override
  String get tpNothingDebited => 'لا يُخصم أي مبلغ قبل التأكيد.';

  @override
  String get tpRemoveOfferQ => 'سحب العرض؟';

  @override
  String get tpRemoveOfferText => 'لن يظهر عرضك بعد الآن على Ticketplace. تصبح تذاكرك صالحة فورًا ويظهر رمز QR الخاص بها من جديد.';

  @override
  String get tpRemoveOffer => 'سحب العرض';

  @override
  String get tpKeepOffer => 'الإبقاء على العرض';

  @override
  String get tpRemoveOfferFailed => 'تعذر سحب العرض (تم بيعه أو حجزه).';

  @override
  String get tpEnterValidAmount => 'أدخل مبلغًا صحيحًا.';

  @override
  String tpMinimumX(String tpMad) {
    return 'الحد الأدنى $tpMad.';
  }

  @override
  String tpMaximumX(String tpMad) {
    return 'الحد الأقصى $tpMad (2 × السعر المدفوع).';
  }

  @override
  String get tpEditPrice => 'تعديل السعر';

  @override
  String tpBetweenXY(String tpMad, String tpMad2) {
    return 'بين $tpMad و$tpMad2';
  }

  @override
  String get tpServiceFee5 => 'رسوم الخدمة (5٪)';

  @override
  String get tpYouWillReceive => 'ستتلقى';

  @override
  String get tpSavePrice => 'حفظ السعر';

  @override
  String get tpEditImpossible => 'التعديل غير ممكن: اسحب العرض ثم أعد عرض تذاكرك للبيع.';

  @override
  String get tpEditFailed => 'تعذر تعديل العرض.';

  @override
  String get tpRepublishFailed => 'تم سحب العرض لكن فشلت إعادة نشره.';

  @override
  String get tpResellTickets => 'إعادة بيع التذاكر';

  @override
  String get tpNeedWalletTitle => 'تحتاج إلى Wydad Pay لإعادة البيع';

  @override
  String get tpNeedWalletText => 'تُدفع أموال مبيعاتك إلى Wydad Pay الخاص بك. ليس لديك واحد بعد: أنشئه ثم تابع إعادة البيع.';

  @override
  String get tpPaidOnSale => 'الدفع فور البيع';

  @override
  String get tpPaidOnSaleText => 'يُضاف المبلغ فور شراء أحد المشجعين لتذاكرك.';

  @override
  String get tpUsableEverywhere => 'قابل للاستخدام في كل التطبيق';

  @override
  String get tpUsableEverywhereText => 'التذاكر، المتجر، تعبئة الهاتف، أو السحب إلى بنكك.';

  @override
  String get tpPinSecured => 'مؤمن بالرمز السري';

  @override
  String get tpPinSecuredText => 'كل عملية صادرة يتم تأكيدها برمزك.';

  @override
  String get tpOpensCreation => 'يفتح إنشاء المحفظة ثم يعيدك إلى هنا.';

  @override
  String get tpLater => 'لاحقًا';

  @override
  String get tpMatchesOnResale => 'مباريات معروضة لإعادة البيع';

  @override
  String tpNMatches(String length) {
    return '$length مباراة';
  }

  @override
  String get tpNoMatchOnResale => 'لا توجد مباريات معروضة لإعادة البيع حاليًا.';

  @override
  String get tpNoMatchTypeOnResale => 'لا توجد مباريات من هذا النوع معروضة لإعادة البيع حاليًا.';

  @override
  String get tpOfficialResale => 'إعادة البيع الرسمية';

  @override
  String get tpHeroTitle => 'فاتك البيع، لا المباراة!';

  @override
  String get tpHeroText => 'يعيد المشجعون بيع تذاكرهم بأسعار مؤطرة وبأمان تام.';

  @override
  String get tpSeeOffersDown => 'عرض العروض ↓';

  @override
  String get tpMyListings => 'إعلاناتي';

  @override
  String get tpCheckedTickets => 'تذاكر مراقبة';

  @override
  String get tpSecureTransfer => 'تحويل آمن';

  @override
  String get tpProtectedPayment => 'دفع مؤطر';

  @override
  String get tpSeeOffers => 'عرض العروض';

  @override
  String tpResaleUntil(String close) {
    return 'إعادة البيع حتى $close';
  }

  @override
  String get tpSupporter => 'مشجع';

  @override
  String get tpASupporter => 'مشجع';

  @override
  String get tpSortRecent => 'الأحدث';

  @override
  String get tpSortPriceAsc => 'السعر تصاعديًا';

  @override
  String get tpSortPriceDesc => 'السعر تنازليًا';

  @override
  String get tpFilterSort => 'التصفية والترتيب';

  @override
  String get tpSortByCaps => 'ترتيب حسب';

  @override
  String get tpCategoryCaps => 'الفئة';

  @override
  String get tpAllFem => 'الكل';

  @override
  String get tpTicketCountCaps => 'عدد التذاكر';

  @override
  String get tpAllMasc => 'الكل';

  @override
  String get tpMaxBudgetCaps => 'الميزانية القصوى (العرض كاملًا)';

  @override
  String get tpNoLimit => 'بدون حد';

  @override
  String tpShowNOffers(String length) {
    return 'عرض $length عرض';
  }

  @override
  String get tpReset => 'إعادة التعيين';

  @override
  String get tpOfferDetails => 'تفاصيل العرض';

  @override
  String get tpMatch => 'المباراة';

  @override
  String get tpCategory => 'الفئة';

  @override
  String get tpAccess => 'المدخل';

  @override
  String get tpTicketCount => 'عدد التذاكر';

  @override
  String get tpSeller => 'البائع';

  @override
  String tpSellerVerified(String tpSupporter) {
    return '$tpSupporter · موثق';
  }

  @override
  String get tpOfferPrice => 'سعر العرض';

  @override
  String get tpServiceFee7 => 'رسوم الخدمة (7٪)';

  @override
  String get tpTotalAmount => 'المبلغ الإجمالي';

  @override
  String get tpWholeOfferNote => 'يُشترى العرض كاملًا. يُعاد إصدار التذاكر باسمك وتُلغى تذاكر البائع.';

  @override
  String get tpBuy => 'شراء';

  @override
  String tpResaleOpenUntil(String close) {
    return 'إعادة البيع مفتوحة حتى $close';
  }

  @override
  String get tpNoOfferForMatch => 'لا توجد عروض لهذه المباراة حاليًا.';

  @override
  String get tpNoOfferFilters => 'لا توجد عروض تطابق مرشحاتك.';

  @override
  String get tpResetFilters => 'إعادة تعيين المرشحات';

  @override
  String get tpFilters => 'المرشحات';

  @override
  String tpNOffers(String count) {
    return '$count عروض';
  }

  @override
  String tpNOffer(String count) {
    return '$count عرض';
  }

  @override
  String tpBySeller(String tpASupporter) {
    return 'من $tpASupporter';
  }

  @override
  String tpPerTicket(String tpMad) {
    return '$tpMad / تذكرة';
  }

  @override
  String get tpOneTicket => 'تذكرة واحدة';

  @override
  String tpOffersRange(String v, String v2, String total) {
    return 'العروض $v إلى $v2 من $total';
  }

  @override
  String get tpRedirectBank => 'ستتم إعادة توجيهك إلى صفحة الدفع الآمن للبنك لأداء ';

  @override
  String get tpContinueToPayment => 'المتابعة إلى الدفع';

  @override
  String get tpPaymentFailedRetry => 'لم يكتمل الدفع. حاول مرة أخرى.';

  @override
  String get tpPaymentNotConfirmed => 'لم يتم تأكيد الدفع.';

  @override
  String get tpCardOrderFailed => 'تعذر إنشاء الطلب للدفع بالبطاقة.';

  @override
  String tpErrorOccurred(String e) {
    return 'حدث خطأ: $e';
  }

  @override
  String get tpPaymentFailed => 'لم يكتمل الدفع';

  @override
  String get tpSummaryPayment => 'الملخص والدفع';

  @override
  String get tpOfferNotFound => 'العرض غير موجود';

  @override
  String get tpReservationExpired => 'انتهى الحجز: العرض متاح من جديد.';

  @override
  String get tpReservedFor => 'العرض محجوز لك لمدة ';

  @override
  String get tpYourOrder => 'طلبك';

  @override
  String get tpIssuedAfterPayment => 'تُصدر التذاكر باسمك بعد الدفع. وتُلغى تذاكر البائع.';

  @override
  String get tpPaymentMethod => 'وسيلة الدفع';

  @override
  String get tpLoadingBalance => 'جارٍ تحميل الرصيد…';

  @override
  String get tpWalletNotActive => 'Wydad Pay غير مفعّل';

  @override
  String get tpCardsSecure => 'Visa، Mastercard · دفع آمن';

  @override
  String tpInsufficientMissing(String tpMad) {
    return 'رصيد غير كافٍ: ينقص $tpMad. اشحن Wydad Pay أو ادفع بالبطاقة.';
  }

  @override
  String get tpAcceptTerms => 'أوافق على شروط Ticketplace. التذاكر المشتراة عبر إعادة البيع لا تُستبدل ولا تُسترد.';

  @override
  String tpPayX(String tpMad) {
    return 'ادفع $tpMad';
  }

  @override
  String get tpBackToOffers => 'العودة إلى العروض';

  @override
  String get tpPaymentConfirmed => 'تم تأكيد الدفع';

  @override
  String tpTicketsInYourName(String n, String cat) {
    return 'تذاكرك الـ $n ($cat) باسمك. تجدها في «تذاكري» الخاصة بهذه المباراة.';
  }

  @override
  String tpTicketInYourName(String cat) {
    return 'تذكرتك ($cat) باسمك. تجدها في «تذاكري» الخاصة بهذه المباراة.';
  }

  @override
  String get tpOrder => 'الطلب';

  @override
  String get tpPaidWith => 'تم الدفع بـ';

  @override
  String get tpSeeMyTickets => 'عرض تذاكري';

  @override
  String get tpBackToTicketplace => 'العودة إلى Ticketplace';

  @override
  String tpNewPriceSaved(String tpMad) {
    return 'تم حفظ السعر الجديد: $tpMad.';
  }

  @override
  String get tpOfferRemoved => 'تم سحب العرض. تذاكرك صالحة من جديد.';

  @override
  String get tpMyListingsSub => 'التذاكر التي تعيد بيعها على Ticketplace.';

  @override
  String tpActiveN(String length) {
    return 'جارية ($length)';
  }

  @override
  String tpEndedN(String length) {
    return 'منتهية ($length)';
  }

  @override
  String get tpNoActiveListing => 'لا توجد إعلانات جارية';

  @override
  String get tpNoEndedListing => 'لا توجد إعلانات منتهية';

  @override
  String get tpHowToResell => 'لإعادة بيع التذاكر، افتح «تذاكري» من بطاقة مباراتك في شباك التذاكر.';

  @override
  String get tpGoToTicketing => 'الذهاب إلى شباك التذاكر';

  @override
  String get tpReserved => 'محجوز';

  @override
  String tpListedOn(String d) {
    return 'عُرض للبيع في $d';
  }

  @override
  String get tpSoldPaid => 'مباع · مدفوع';

  @override
  String tpSoldOn(String d) {
    return 'بيع في $d';
  }

  @override
  String get tpRemoved => 'مسحوب';

  @override
  String tpRemovedOn(String d) {
    return 'سُحب في $d';
  }

  @override
  String get tpExpired => 'منتهي';

  @override
  String tpNoBuyerRemovedOn(String d) {
    return 'بدون مشترٍ، سُحب في $d';
  }

  @override
  String get tpOnSale => 'معروض للبيع';

  @override
  String tpAutoRemoveOn(String replaceAll) {
    return 'سحب تلقائي في $replaceAll';
  }

  @override
  String get tpRemove => 'سحب';

  @override
  String get tpSeeOrder => 'عرض الطلب ›';

  @override
  String get tpBeingPaid => 'يقوم مشجع بدفع ثمن عرضك. لا يمكن تعديله خلال ذلك (10 دقائق كحد أقصى).';

  @override
  String tpTicketNName(String i1, String ticketName) {
    return 'تذكرة $i1 · $ticketName';
  }

  @override
  String tpTicketN(String i1) {
    return 'تذكرة $i1';
  }

  @override
  String tpMinPricePl(String tpMad) {
    return 'لا يمكن أن يقل المبلغ عن $tpMad، وهو السعر المدفوع لهذه التذاكر.';
  }

  @override
  String tpMinPriceSg(String tpMad) {
    return 'لا يمكن أن يقل المبلغ عن $tpMad، وهو السعر المدفوع لهذه التذكرة.';
  }

  @override
  String tpMaxPrice(String tpMad) {
    return 'لا يمكن أن يتجاوز المبلغ $tpMad، أي ضعف السعر المدفوع.';
  }

  @override
  String get tpListingFailed => 'فشل العرض للبيع. حاول مرة أخرى.';

  @override
  String tpContinueWithN(String n) {
    return 'المتابعة بـ $n تذاكر';
  }

  @override
  String get tpContinueWith1 => 'المتابعة بتذكرة واحدة';

  @override
  String get tpChooseAtLeastOne => 'اختر تذكرة واحدة على الأقل';

  @override
  String get tpPutOnSale => 'عرض للبيع';

  @override
  String get tpSeeMyOrder => 'عرض طلبي';

  @override
  String get tpWhichTickets => 'ما التذاكر التي تريد إعادة بيعها؟';

  @override
  String tpOrderX(String orderRef) {
    return 'الطلب $orderRef';
  }

  @override
  String get tpTicketsToResell => 'التذاكر المراد إعادة بيعها';

  @override
  String get tpOneOfferNote => 'تشكل التذاكر المختارة عرضًا واحدًا يُشترى كاملًا.';

  @override
  String get tpPricePaid => 'السعر المدفوع';

  @override
  String get tpMaximum => 'الحد الأقصى';

  @override
  String get tpAtWhatPrice => 'بأي سعر؟';

  @override
  String tpOriginalPriceNCaps(String n) {
    return 'السعر الأصلي · $n تذاكر';
  }

  @override
  String get tpOriginalPrice1Caps => 'السعر الأصلي · تذكرة واحدة';

  @override
  String get tpMaxAllowedCaps => 'أقصى مبلغ مسموح';

  @override
  String get tpOfferTotal => 'المبلغ الإجمالي للعرض';

  @override
  String get tpBetween => 'بين ';

  @override
  String get tpAnd => ' و';

  @override
  String tpForTheseN(String n) {
    return ' لهذه التذاكر الـ $n.';
  }

  @override
  String get tpForThisTicket => ' لهذه التذكرة.';

  @override
  String get tpWhatYouGet => 'ما ستتلقاه';

  @override
  String tpServiceFeeX(String feePct) {
    return 'رسوم الخدمة ($feePct)';
  }

  @override
  String get tpYouGetAfterResale => 'ستتلقى بعد إعادة البيع';

  @override
  String get tpPricePerTicket => 'السعر لكل تذكرة';

  @override
  String get tpBlockedDuringSale => 'خلال البيع، تكون هذه التذاكر مقفلة: رمز QR مخفي والتحويل غير ممكن.';

  @override
  String tpNoBuyerAt(String close) {
    return 'إذا لم يوجد مشترٍ بحلول $close (ساعتان قبل انطلاق المباراة)، يُسحب العرض وتعود تذاكري صالحة.';
  }

  @override
  String get tpNoBuyer2h => 'إذا لم يوجد مشترٍ قبل ساعتين من انطلاق المباراة، يُسحب العرض وتعود تذاكري صالحة.';

  @override
  String get tpCheckYourOffer => 'تحقق من عرضك';

  @override
  String get tpSeats => 'المقاعد';

  @override
  String tpNTicketsOnSale(String n) {
    return 'تذاكرك الـ $n معروضة للبيع';
  }

  @override
  String get tpTicketOnSale => 'تذكرتك معروضة للبيع';

  @override
  String get tpOfferVisible => 'عرضك ظاهر على Ticketplace. ستتلقى إشعارًا فور شراء أحد المشجعين له.';

  @override
  String get tpAutoRemoval => 'السحب التلقائي';

  @override
  String get btNoCardStored => '. لا تُحفظ أي بطاقة.';

  @override
  String get btOrderFailed => 'تعذر إنشاء الطلب. حاول مرة أخرى.';

  @override
  String get btServerCheckTickets => 'الخادم لا يستجيب. تحقق من «تذاكري» قبل إعادة المحاولة.';

  @override
  String btTopupX(String tpMad) {
    return 'شحن $tpMad';
  }

  @override
  String get btBackToMatches => 'العودة إلى المباريات';

  @override
  String get btBuyTickets => 'شراء التذاكر';

  @override
  String get btMatchLoadFailed => 'تعذر تحميل هذه المباراة.';

  @override
  String get btRetry => 'إعادة المحاولة';

  @override
  String get btChooseCategory => 'اختر فئتك';

  @override
  String get btNoCategory => 'لا توجد فئة معروضة للبيع لهذه المباراة.';

  @override
  String get btSoldOut => 'نفدت';

  @override
  String get btFewSeats => 'مقاعد قليلة';

  @override
  String get btAvailable => 'متاح';

  @override
  String btMaxPerFan(String maxQty) {
    return '$maxQty كحد أقصى لكل مشجع ولكل مباراة';
  }

  @override
  String get btPayment => 'الدفع';

  @override
  String get btUnitPrice => 'سعر الوحدة';

  @override
  String get btTotalToPay => 'المجموع المراد دفعه';

  @override
  String get btCreateWalletOneTap => 'أنشئ Wydad Pay لتدفع بلمسة واحدة.';

  @override
  String get btCreate => 'إنشاء';

  @override
  String btMissingOnWallet(String tpMad) {
    return 'ينقص $tpMad في Wydad Pay الخاص بك.';
  }

  @override
  String get btCashReservedNote => 'تذاكرك محجوزة ريثما تدفع في الوكالة. إذا لم يتم الدفع في الأجل المحدد، يُلغى الحجز.';

  @override
  String get btCashPayment => 'الدفع نقدًا';

  @override
  String get btYourPaymentRefCaps => 'مرجع الدفع الخاص بك';

  @override
  String get btShowRefAgency => 'قدّم هذا المرجع في وكالة Chaabi Cash أو Damane Cash مع ';

  @override
  String get btReservedUntil => 'التذاكر محجوزة حتى ';

  @override
  String get btToPayAtAgency => 'للدفع في الوكالة';

  @override
  String btTicketCatCaps(String toUpperCase) {
    return 'تذكرة · $toUpperCase';
  }

  @override
  String get btConfirmed => 'مؤكد';

  @override
  String get btBooked => 'تم الحجز!';

  @override
  String btNTicketsInMyTickets(String qty) {
    return 'تذاكرك الـ $qty موجودة في «تذاكري». سيتفعل رمز QR قبل انطلاق المباراة.';
  }

  @override
  String get btTicketInMyTickets => 'تذكرتك موجودة في «تذاكري». سيتفعل رمز QR قبل انطلاق المباراة.';

  @override
  String get btTicketForSomeone => 'هل التذكرة لشخص قريب؟';

  @override
  String get btTransferIt => 'حوّلها، وسيستلمها في تطبيقه.';

  @override
  String get btNoMatchType => 'لا توجد مباريات من هذا النوع حاليًا.';

  @override
  String get btUpcomingMatches => 'المباريات القادمة';

  @override
  String get btPastMatches => 'المباريات السابقة';

  @override
  String get btBook => 'احجز';

  @override
  String get btClosed => 'مغلق';

  @override
  String get btTransfers => 'التحويلات';

  @override
  String btGateX(String porte) {
    return 'الباب $porte';
  }

  @override
  String btBlockX(String bloc) {
    return 'المربع $bloc';
  }

  @override
  String btRowX(String rang) {
    return 'الصف $rang';
  }

  @override
  String btSeatX(String place) {
    return 'المقعد $place';
  }

  @override
  String get btTransferAccepted => 'تم قبول التحويل: التذاكر باسمك.';

  @override
  String get btTransferRejected => 'تم رفض التحويل.';

  @override
  String get btYourFanId => 'Fan ID الخاص بك';

  @override
  String get btFanIdRequired => 'تتطلب هذه المباراة Fan ID لقبول التذاكر.';

  @override
  String get btAcceptTransfer => 'قبول التحويل';

  @override
  String get btMyTicketsCaps => 'تذاكري';

  @override
  String get btChooseTicketsNext => 'تختار التذاكر في الخطوة التالية.';

  @override
  String get btBoughtOnTicketplace => 'تم شراؤها على Ticketplace';

  @override
  String btOrderRef(String ref) {
    return 'الطلب $ref';
  }

  @override
  String btTicketNName(String indexOf, String ticketName) {
    return 'تذكرة $indexOf · $ticketName';
  }

  @override
  String btTicketN(String indexOf) {
    return 'تذكرة $indexOf';
  }

  @override
  String get btOnResale => 'معروض لإعادة البيع';

  @override
  String btOrderRefCaps(String ref) {
    return 'الطلب $ref';
  }

  @override
  String get btChooseTicketsPriceNext => 'تختار التذاكر والسعر في الخطوة التالية.';

  @override
  String btOnSaleNCaps(String n) {
    return 'معروضة على Ticketplace · $n تذاكر';
  }

  @override
  String get btOnSale1Caps => 'معروضة على Ticketplace · تذكرة واحدة';

  @override
  String get btSalePriceCaps => 'سعر البيع';

  @override
  String get btYouWillReceiveCaps => 'ستتلقى';

  @override
  String get btBeingPaid => 'يقوم مشجع بدفع ثمن عرضك. لا يمكن تعديله خلال ذلك.';

  @override
  String btAutoRemoveAt(String close) {
    return 'سحب تلقائي في $close إذا لم يوجد مشترٍ. ستعود تذاكرك صالحة حينها.';
  }

  @override
  String get btAutoRemove2h => 'سحب تلقائي قبل ساعتين من المباراة إذا لم يوجد مشترٍ. ستعود تذاكرك صالحة حينها.';

  @override
  String get btCannotResellBought => 'التذاكر المشتراة من Ticketplace لا يمكن إعادة بيعها.';

  @override
  String get btResaleClosed => 'إعادة البيع مغلقة لهذه المباراة (تنتهي قبل ساعتين من انطلاقها).';

  @override
  String get btSeeTicket => 'عرض التذكرة ›';

  @override
  String get trToLine => ' إلى\n';

  @override
  String get trInvalidEmail => 'عنوان بريد إلكتروني غير صالح.';

  @override
  String get trNotToYourself => 'لا يمكنك تحويل التذاكر إلى نفسك.';

  @override
  String get trCannotVerifyEmail => 'تعذر التحقق من هذا البريد الإلكتروني.';

  @override
  String get trNotRegistered => 'هذا المشجع غير مسجل في تطبيق النادي.';

  @override
  String get trInviteFailed => 'تعذر إرسال الدعوة.';

  @override
  String get trTransferFailed => 'فشل التحويل.';

  @override
  String get trCannotCancel => 'تعذر إلغاء هذا التحويل.';

  @override
  String get trCannotAccept => 'تعذر قبول هذا التحويل.';

  @override
  String get trCannotReject => 'تعذر رفض هذا التحويل.';

  @override
  String trOrderX(String startsWith) {
    return 'الطلب $startsWith';
  }

  @override
  String trBlockX(String secteur) {
    return 'المربع $secteur';
  }

  @override
  String trTicketNCat(String counter, String cat) {
    return 'تذكرة $counter · $cat';
  }

  @override
  String trTicketN(String counter) {
    return 'تذكرة $counter';
  }

  @override
  String get trNoAccountEmail => 'لا يوجد حساب Wydad يستخدم هذا البريد الإلكتروني.';

  @override
  String get trConfirmQ => 'تأكيد التحويل؟';

  @override
  String get trYouWillSend => 'أنت على وشك إرسال ';

  @override
  String trNTickets(String n) {
    return '$n تذاكر';
  }

  @override
  String get trIrreversible => 'إجراء لا رجعة فيه. ';

  @override
  String get trOnceSent => 'بمجرد الإرسال، لن تتمكن من إلغاء هذا التحويل. وحده المستلم يمكنه قبوله أو رفضه.';

  @override
  String get trConfirm => 'تأكيد التحويل';

  @override
  String trSeatLine(String dataporte, String datasecteur, String dataplace) {
    return 'الباب $dataporte · المربع $datasecteur · المقعد $dataplace';
  }

  @override
  String get trTransferTickets => 'تحويل التذاكر';

  @override
  String get trFreeNote => 'تحويل مجاني إلى شخص قريب. بمجرد إرساله لا يمكن إلغاؤه: وحده المستلم يمكنه قبوله أو رفضه.';

  @override
  String get trTicketsToTransfer => 'التذاكر المراد تحويلها';

  @override
  String get trEdit => 'تعديل';

  @override
  String get trRecipientEmail => 'البريد الإلكتروني للمستلم';

  @override
  String get trEmailHint => 'example@mail.com';

  @override
  String trRecipientVerifiedX(String recipientName) {
    return 'تم التحقق من المستلم: $recipientName';
  }

  @override
  String get trRecipientVerified => 'تم التحقق من المستلم';

  @override
  String get trScanQr => 'امسح رمز QR الخاص بملفه';

  @override
  String get trSelectTicket => 'اختر تذكرة';

  @override
  String trTransferN(String n) {
    return 'تحويل $n تذاكر';
  }

  @override
  String get trTransfer1 => 'تحويل تذكرة واحدة';

  @override
  String get trUnknownDate => 'تاريخ غير معروف';

  @override
  String get trPendingStatus => 'في الانتظار';

  @override
  String get trAccepted => 'مقبول';

  @override
  String get trRejected => 'مرفوض';

  @override
  String get trUnknown => 'غير معروف';

  @override
  String get trDetails => 'تفاصيل التحويل';

  @override
  String get trEventCaps => 'الحدث';

  @override
  String get trInfoCaps => 'معلومات التحويل';

  @override
  String get trDate => 'تاريخ التحويل';

  @override
  String get trTicketCount => 'عدد التذاكر';

  @override
  String trTransferredCaps(String length) {
    return 'التذاكر المحولة · $length';
  }

  @override
  String get trUnknownNumber => 'رقم غير معروف';

  @override
  String trSeatLine2(String porte, String secteur, String place) {
    return 'الباب $porte • القطاع $secteur • المقعد $place';
  }

  @override
  String get trMustRegisterFirst => ' - يجب على المستخدم التسجيل أولًا';

  @override
  String trServerError(String statusCode) {
    return 'خطأ في الخادم: $statusCode';
  }

  @override
  String homeVersionLine(String currentAppVersion, String versionRequired) {
    return 'الإصدار الحالي: $currentAppVersion  •  المطلوب: $versionRequired';
  }

  @override
  String get homeSeeAll => 'عرض الكل';

  @override
  String get homeNews => 'الأخبار';

  @override
  String get homeWalletTagline => 'ادفع · حوّل · اشحن';

  @override
  String get home24OffersCaps => '24 عرضًا';

  @override
  String get homeStand => 'المدرجات';

  @override
  String get homePitch => 'جانب الملعب';

  @override
  String get homeNew2627 => 'جديد 26/27';

  @override
  String get homeKappaJerseys => 'أقمصة Kappa الرسمية';

  @override
  String get homeVipTicketCaps => 'تذكرة VIP للربح';

  @override
  String get homeQuizVoteCaps => 'مسابقة · التصويت لرجل المباراة';

  @override
  String get homeBrandText => 'مجموعة لايف ستايل على wacofficialbrand.com';

  @override
  String get homeSaleOpenCaps => 'البيع مفتوح';

  @override
  String get homeSaleClosedCaps => 'البيع مغلق';

  @override
  String get homeNewsOfficialCaps => 'الأخبار · الصفحة الرسمية';

  @override
  String get homeSeeNews => 'عرض الأخبار';

  @override
  String get homeVisitPage => 'زيارة الصفحة';

  @override
  String get homeClose => 'إغلاق';

  @override
  String get nwLink => 'رابط';

  @override
  String get nwRefresh => 'تحديث';

  @override
  String get nwOpenInBrowser => 'فتح في المتصفح';

  @override
  String get nwExternalLink => 'رابط خارجي';

  @override
  String get nwVideoLoadError => 'خطأ في تحميل الفيديو';

  @override
  String get nwVideo => 'فيديو';

  @override
  String get nwCannotLoadVideo => 'تعذر تحميل الفيديو';

  @override
  String get nwNoVideo => 'لا يوجد فيديو متاح';

  @override
  String get nwFullscreen => 'ملء الشاشة';

  @override
  String get nwLoadingVideo => 'جارٍ تحميل الفيديو...';

  @override
  String get nwNoDescription => 'لا يوجد وصف';

  @override
  String nwErrorCode(String statusCode) {
    return 'خطأ: $statusCode';
  }

  @override
  String nwErrorX(String e) {
    return 'خطأ: $e';
  }

  @override
  String nwYears(String y) {
    return '$y سنوات';
  }

  @override
  String nwYear(String y) {
    return '$y سنة';
  }

  @override
  String nwMonths(String v) {
    return '$v أشهر';
  }

  @override
  String nwDays(String inDays) {
    return '$inDays أيام';
  }

  @override
  String nwDay(String inDays) {
    return '$inDays يوم';
  }

  @override
  String get nwJustNow => 'الآن';

  @override
  String get nwWydadNews => 'أخبار الوداد';

  @override
  String get nwSearchNews => 'البحث في الأخبار...';

  @override
  String get nwLoadError => 'خطأ في التحميل';

  @override
  String get nwCannotLoadNews => 'تعذر تحميل الأخبار';

  @override
  String get nwNoNews => 'لم يتم العثور على أخبار';

  @override
  String nwNoResultFor(String searchQuery) {
    return 'لا توجد نتائج لـ \"$searchQuery\"';
  }

  @override
  String get nwNoPostsYet => 'لم تنشر صفحة الوداد أي أخبار بعد';

  @override
  String get nwClearSearch => 'مسح البحث';

  @override
  String get nwNewsItem => 'خبر';

  @override
  String get nwOfficialPage => 'الصفحة الرسمية للوداد';

  @override
  String get nwPhotos => 'صور';

  @override
  String get nwSeeOnFacebook => 'عرض على فيسبوك';

  @override
  String get qzQuiz => 'مسابقة';

  @override
  String qzCorrectAnswerX(String qcorrectAnswer) {
    return 'الإجابة الصحيحة: $qcorrectAnswer';
  }

  @override
  String get qzLoading => 'جارٍ تحميل المسابقة...';

  @override
  String qzQuestionXofY(String currentQuestionIndex1, String length) {
    return 'السؤال $currentQuestionIndex1 / $length';
  }

  @override
  String get qzToday => 'مسابقة اليوم';

  @override
  String qzNQuestionsClub(String length) {
    return '$length أسئلة حول النادي';
  }

  @override
  String qzNQuestions(String length) {
    return '$length أسئلة';
  }

  @override
  String get qzRewards => 'المكافآت';

  @override
  String get qzQuestions => 'الأسئلة';

  @override
  String get qzPerQuestion => 'لكل سؤال';

  @override
  String get qzDuration => 'المدة';

  @override
  String get qzCorrectAnswer => 'إجابة صحيحة';

  @override
  String get qzYourAnswer => 'إجابتك';

  @override
  String get qzAnswerFast => 'أجب بسرعة: كلما كنت أسرع، ربحت نقاطًا أكثر.';

  @override
  String get qzCorrectAnswers => 'إجابات صحيحة';

  @override
  String qzPlusPoints(String score30) {
    return '+$score30 نقطة';
  }

  @override
  String get qzInDraw => 'أنت مشارك في السحب';

  @override
  String get qz2Tickets => 'تذكرتان للمباراة القادمة';

  @override
  String get qzBackHome => 'العودة إلى الرئيسية';

  @override
  String qzScoreSaved(String yourScoreOf, String score, String length) {
    return 'تم حفظ النتيجة · $yourScoreOf $score/$length';
  }

  @override
  String get qzNewTomorrow => 'مسابقة جديدة غدًا على الساعة 12:00';

  @override
  String get cbCustomer => 'زبون';

  @override
  String get cbServiceUnavailable => 'الخدمة غير متاحة مؤقتًا.';

  @override
  String get cbConnectionError => 'خطأ في الاتصال. تحقق من شبكتك.';

  @override
  String get cbGreeting => 'أنا مستشار PMG ticketing، يرجى وصف مشكلتك.';

  @override
  String get cbSendFailed => 'تعذر إرسال الرسالة.';

  @override
  String get cbAdvisorUnavailable => 'المستشار غير متاح';

  @override
  String get cbHours => 'مستشارونا متاحون من 9 صباحًا إلى 11 ليلًا. يرجى المحاولة خلال ساعات العمل.';

  @override
  String get cbEnded => 'انتهت المحادثة';

  @override
  String get cbEndedText => 'أنهى المستشار المحادثة. شكرًا لزيارتك.';

  @override
  String get cbAdvisor => 'مستشار';

  @override
  String get cbAssistant => 'مساعد';

  @override
  String get cbOnline => 'متصل';

  @override
  String get cbWriteMessage => 'اكتب رسالة...';

  @override
  String get bqMainPartner => 'الشريك الرئيسي';

  @override
  String get bqOfficialPartner => 'الشريك الرسمي';

  @override
  String get bqOfficialBrand => 'العلامة الرسمية';

  @override
  String get bqOfficialKit => 'المورد الرسمي للمعدات · Official WAC Store';

  @override
  String bqLeavingApp(String nom) {
    return 'ستغادر تطبيق الوداد لفتح موقع $nom.';
  }

  @override
  String bqSiteUnavailable(String nom) {
    return 'موقع $nom غير متاح بعد.';
  }

  @override
  String get bqOpenSite => 'فتح الموقع';

  @override
  String get bqStayInApp => 'البقاء في التطبيق';

  @override
  String get bqWelcome => 'مرحبًا بك في متجر الوداد. اكتشف المتاجر الرسمية للنادي وعروض شركائنا.';

  @override
  String get bqWacStoresCaps => 'متاجر الوداد';

  @override
  String get bqIconView => 'عرض بالأيقونات';

  @override
  String get bqBannerView => 'عرض باللافتات';

  @override
  String get bqOurPartnersCaps => 'شركاؤنا';

  @override
  String get bqPartnersLoadFailed => 'تعذر تحميل الشركاء.';

  @override
  String get smSeatDetails => 'تفاصيل المقعد';

  @override
  String get smNumber => 'الرقم';

  @override
  String get smBuySeat => 'شراء هذا المقعد';

  @override
  String get smSeatReserved => 'هذا المقعد محجوز';

  @override
  String get smSeatUnavailable => 'هذا المقعد غير متاح';

  @override
  String get smSold => 'مباع';

  @override
  String get smSelected => 'محدد';

  @override
  String smSeatAdded(String label) {
    return 'تمت إضافة المقعد $label إلى السلة';
  }

  @override
  String get smChooseSeat => 'اختر مقعدك';

  @override
  String get epNamePlaceholder => '[الاسم الكامل]';

  @override
  String get prSlide1Title => 'مبارياتك في جيبك';

  @override
  String get prSlide1Text => 'التذاكر وإعادة البيع ورمز QR في مكان واحد.';

  @override
  String get prSlide2Title => 'ادفع كل شيء في كل مكان';

  @override
  String get prSlide2Text => 'اشحن وحوّل وادفع بلمسة واحدة.';

  @override
  String get prSlide3Title => 'عش كل مباراة';

  @override
  String get prSlide3Text => 'صوّت والعب واربح تذاكر.';

  @override
  String get prSkip => 'تخطي';

  @override
  String get prNext => 'التالي';

  @override
  String get prHaveAccount => 'لدي حساب بالفعل';

  @override
  String get prContinueNoAccount => 'المتابعة بدون حساب';

  @override
  String get fmGoalkeeper => 'حارس مرمى';

  @override
  String get fmMorocco => 'المغرب';

  @override
  String get fmCenterBack => 'قلب دفاع';

  @override
  String get fmNetherlands => 'هولندا';

  @override
  String get fmBrazil => 'البرازيل';

  @override
  String get fmLeftBack => 'ظهير أيسر';

  @override
  String get fmRightBack => 'ظهير أيمن';

  @override
  String get fmDefMid => 'وسط دفاعي';

  @override
  String get fmCenterMid => 'وسط ميدان';

  @override
  String get fmLeftWing => 'جناح أيسر';

  @override
  String get fmRightWing => 'جناح أيمن';

  @override
  String get fmStriker => 'قلب هجوم';

  @override
  String get fmLineupCaps => 'تشكيلة الفريق';

  @override
  String get fmSubstitute => 'احتياطي';

  @override
  String get fmUnknownPlayer => 'لاعب غير معروف';

  @override
  String get fmNationality => 'الجنسية';

  @override
  String get fmAge => 'العمر';

  @override
  String fmAgeYears(String player) {
    return '$player سنة';
  }

  @override
  String get fmRate => 'تقييم';

  @override
  String get fmReplace => 'استبدال';

  @override
  String get fpPaymentFailed => 'فشل الدفع';

  @override
  String get fpPaymentFailedExcl => 'فشل الدفع!';

  @override
  String get fpPaymentErrorText => 'حدث خطأ أثناء الدفع. يرجى المحاولة مرة أخرى.';

  @override
  String get fpBackToEvents => 'العودة إلى الأحداث';

  @override
  String get thEvent => 'حدث';

  @override
  String get ldLoading => 'جارٍ التحميل...';

  @override
  String fmAgeYears2(String playerage) {
    return '$playerage سنة';
  }

  @override
  String get mnPlayer => 'لاعب';

  @override
  String get swShowCode => 'قدّم هذا الرمز عند الدخول. يتم رفع السطوع تلقائيًا.';

  @override
  String swKickoffDH(String inDays, String remainder) {
    return 'انطلاق المباراة بعد $inDays ي $remainder س';
  }

  @override
  String swKickoffHM(String inHours, String remainder) {
    return 'انطلاق المباراة بعد $inHours س $remainder';
  }

  @override
  String swKickoffM(String inMinutes) {
    return 'انطلاق المباراة بعد $inMinutes د';
  }

  @override
  String get swKickoffSoon => 'انطلاق المباراة وشيك';

  @override
  String swHolder(String holder) {
    return '$holder · صاحب التذكرة';
  }

  @override
  String swAvailableIn(String remaining) {
    return 'متاح بعد $remaining';
  }

  @override
  String get swAccessCaps => 'المدخل';

  @override
  String swTicketXofY(String currentIndex1, String total) {
    return 'تذكرة $currentIndex1 / $total';
  }

  @override
  String get swIndividualTicket => 'كل تذكرة فردية وتسمح بدخول شخص واحد فقط. يجب أن يكون لكل طفل مرافق تذكرته الخاصة.';

  @override
  String swResellN(String length) {
    return 'إعادة بيع $length';
  }

  @override
  String get swResell => 'إعادة البيع';

  @override
  String get swResaleClosed => 'إعادة البيع مغلقة (أقل من ساعتين قبل المباراة).';

  @override
  String get swNowOnSale => 'تذاكرك معروضة الآن للبيع على Ticketplace!';

  @override
  String get swMon => 'الإثنين';

  @override
  String get swTue => 'الثلاثاء';

  @override
  String get swWed => 'الأربعاء';

  @override
  String get swThu => 'الخميس';

  @override
  String get swFri => 'الجمعة';

  @override
  String get swSat => 'السبت';

  @override
  String get swSun => 'الأحد';

  @override
  String swCountDHM(String days, String hours, String minutes) {
    return '$daysي $hoursس $minutesد';
  }

  @override
  String swCountHM(String hours, String minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String swCountMS(String minutes, String seconds) {
    return '$minutesد $secondsث';
  }

  @override
  String get swNothingToResell => 'لا توجد تذكرة في هذا الطلب يمكن إعادة بيعها.';

  @override
  String get pfErrLoad => 'تعذر تحميل ملفك الشخصي.';

  @override
  String get pfErrSave => 'تعذر حفظ معلوماتك.';

  @override
  String get pfErrLogoutOthers => 'تعذر تسجيل الخروج من الأجهزة الأخرى.';

  @override
  String get pfErrDelete => 'فشل حذف الحساب.';

  @override
  String get pfAppLanguage => 'لغة التطبيق';

  @override
  String get pfLangArabic => 'اللغة: العربية. يتحول التطبيق إلى العرض من اليمين إلى اليسار.';

  @override
  String pfLangX(String value) {
    return 'اللغة: $value.';
  }

  @override
  String get pfArabicRtl => 'بالعربية، يُعرض التطبيق كله من اليمين إلى اليسار.';

  @override
  String get pfLogoutQ => 'تسجيل الخروج؟';

  @override
  String get pfLogoutText => 'تبقى تذاكرك في حسابك. لعرضها يوم المباراة، سجّل الدخول من جديد ببريدك الإلكتروني وكلمة المرور.';

  @override
  String get pfSignMeOut => 'تسجيل خروجي';

  @override
  String get pfTermsSoon => 'ستتوفر شروط الاستخدام قريبًا في التطبيق.';

  @override
  String get pfProfile => 'الملف الشخصي';

  @override
  String get pfFanWac => 'مشجع · الوداد';

  @override
  String get pfShareProfile => 'مشاركة ملفي';

  @override
  String get pfInfoSub => 'الاسم، الهاتف، البطاقة الوطنية، كلمة المرور';

  @override
  String get pfSecurity => 'الأمان';

  @override
  String get pfSecuritySub => 'الجهاز المتصل، تسجيل الخروج من الأجهزة الأخرى';

  @override
  String get pfPreferences => 'التفضيلات';

  @override
  String get pfNotifications => 'الإشعارات';

  @override
  String get pfPushWhatsapp => 'الإشعارات وواتساب';

  @override
  String get pfLanguage => 'اللغة';

  @override
  String get pfHelp => 'المساعدة';

  @override
  String get pfHelpContact => 'المساعدة والتواصل';

  @override
  String get pfHelpSub => 'الأسئلة الشائعة، واتساب، البريد الإلكتروني';

  @override
  String get pfTerms => 'الشروط والخصوصية';

  @override
  String get pfLogout => 'تسجيل الخروج';

  @override
  String get pfAppWac => 'تطبيق الوداد';

  @override
  String pfAppVersion(String version) {
    return 'تطبيق الوداد · الإصدار $version';
  }

  @override
  String pfIdX(String id) {
    return 'المعرف · WAC-$id';
  }

  @override
  String get pfQrText => 'اطلب من أحد المقربين مسح هذا الرمز ليحوّل لك تذكرة. سيتعين عليك بعد ذلك قبول التحويل.';

  @override
  String pfShareIdText(String mail) {
    return 'مرحباً، لإرسال تذاكر إليّ عبر تطبيق Wydad Ticketing، يرجى استخدام البريد الإلكتروني التالي: $mail';
  }

  @override
  String get pfShareId => 'مشاركة معرّفي';

  @override
  String get pfEnterFirstName => 'أدخل اسمك الشخصي.';

  @override
  String get pfEnterLastName => 'أدخل اسمك العائلي.';

  @override
  String get pfMoroccanNumber => 'رقم مغربي من 9 أرقام.';

  @override
  String get pfCinFormat => 'الصيغة المطلوبة: حرف أو حرفان ثم أرقام، مثل BK123456.';

  @override
  String get pfEnterCurrentPw => 'أدخل كلمة المرور الحالية.';

  @override
  String get pfPwRules => '8 أحرف على الأقل، مع حرف كبير ورقم.';

  @override
  String get pfPwDifferent => 'اختر كلمة مرور مختلفة عن الحالية.';

  @override
  String get pfSavedWithPw => 'تم حفظ المعلومات وكلمة المرور.';

  @override
  String get pfSaved => 'تم حفظ المعلومات.';

  @override
  String get pfEmailLocked => 'لا يمكن تعديل البريد الإلكتروني. ';

  @override
  String get pfContactSupport => 'التواصل مع الدعم';

  @override
  String get pfIdCardNumber => 'رقم بطاقة التعريف';

  @override
  String get pfPassword => 'كلمة المرور';

  @override
  String get pfCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get pfNewPassword => 'كلمة المرور الجديدة';

  @override
  String get pf8Chars => '8 أحرف على الأقل';

  @override
  String get pfLeaveEmpty => 'اترك هذه الحقول فارغة إذا لم تغيّر كلمة المرور.';

  @override
  String get pfSave => 'حفظ';

  @override
  String get pfDeleteQ => 'حذف حسابي؟';

  @override
  String get pfDeleteText => 'الحذف نهائي. ستفقد تذاكرك القادمة وإعلاناتك على Ticketplace. يجب إغلاق Wydad Pay بشكل منفصل.';

  @override
  String get pfPwToConfirm => 'أدخل كلمة المرور للتأكيد';

  @override
  String get pfDeletePermanently => 'حذف نهائي';

  @override
  String get pfEnterPwToConfirm => 'أدخل كلمة المرور للتأكيد.';

  @override
  String get pfSecurityIntro => 'أدر أمان حسابك وجلساتك النشطة.';

  @override
  String get pfOneDevice1 => 'لا يمكن تسجيل الدخول إلى حسابك إلا على ';

  @override
  String get pfOneDevice2 => 'هاتف واحد في كل مرة';

  @override
  String get pfOneDevice3 => '. تسجيل الدخول على هاتف آخر يسجل خروج هذا الهاتف.';

  @override
  String get pfConnectedDevice => 'الجهاز المتصل';

  @override
  String get pfThisDevice => 'هذا الجهاز';

  @override
  String pfDeviceThis(String device) {
    return '$device · هذا الجهاز';
  }

  @override
  String get pfActiveSession => 'جلسة نشطة';

  @override
  String pfConnectedSince(String since) {
    return 'متصل منذ $since';
  }

  @override
  String get pfLogoutOthersTitle => 'تسجيل الخروج من الأجهزة الأخرى';

  @override
  String get pfLogoutOthersText => 'ينهي جميع جلساتك النشطة على الهواتف والمتصفحات الأخرى.';

  @override
  String get pfOthersClosed => 'تم إغلاق جميع الجلسات الأخرى.';

  @override
  String get pfLogoutOthersBtn => 'تسجيل الخروج من الأجهزة الأخرى';

  @override
  String get pfChangePw => 'تغيير كلمة المرور';

  @override
  String get pfChangePwSub => 'كلمة المرور الحالية ثم الجديدة';

  @override
  String get pfDeleteAccount => 'حذف حسابي';

  @override
  String get pfChannels => 'القنوات';

  @override
  String get pfPush => 'الإشعارات الفورية';

  @override
  String get pfOnThisPhone => 'على هذا الهاتف';

  @override
  String get pfWhatsapp => 'واتساب';

  @override
  String get pfWaSub => 'افتتاح شبابيك التذاكر فقط';

  @override
  String get pfNotifyMeOf => 'أريد أن أُبلَّغ بـ';

  @override
  String get pfSaleOpenings => 'افتتاح شبابيك التذاكر';

  @override
  String get pfAsSoonOnSale => 'فور طرح مباراة للبيع';

  @override
  String get pfMatchDay => 'تذكيرات يوم المباراة';

  @override
  String get pfMatchDaySub => 'رمز QR متاح، فتح الأبواب';

  @override
  String get pfTpSub => 'مبيعاتك ومشترياتك';

  @override
  String get pfPaySub => 'العمليات على محفظتك';

  @override
  String get pfNews => 'الأخبار';

  @override
  String get pfNewsSub => 'أهم أخبار النادي';

  @override
  String get pfFzSub => 'مسابقات وتصويت وجوائز';

  @override
  String get pfFaq1Q => 'كيف أشتري تذكرة؟';

  @override
  String get pfFaq1A => 'في الأحداث، اضغط «احجز» على بطاقة المباراة، اختر الفئة وعدد التذاكر (4 كحد أقصى لكل مباراة)، ثم ادفع عبر Wydad Pay أو بالبطاقة أو في وكالة.';

  @override
  String get pfFaq2Q => 'كيف أعيد بيع تذكرة؟';

  @override
  String get pfFaq2A => 'افتح «تذاكري» على بطاقة المباراة، اختر الطلب ثم «إعادة بيع التذاكر». تحتاج إلى Wydad Pay: يُدفع المال فيه فور البيع.';

  @override
  String get pfFaq3Q => 'كيف أستلم تذكرة من شخص قريب؟';

  @override
  String get pfFaq3A => 'في الملف الشخصي، اضغط «مشاركة ملفي» واجعلهم يمسحون رمز QR الخاص بك. ثم تقبل التحويل.';

  @override
  String get pfFaq4Q => 'تم تسجيل خروجي: حسابي مفتوح على هاتف آخر';

  @override
  String get pfFaq4A => 'لا يمكن تسجيل الدخول إلى الحساب إلا على هاتف واحد. سجّل الدخول من جديد؛ وإذا لم تكن أنت، غيّر كلمة المرور في الأمان.';

  @override
  String get pfFaq5Q => 'نسيت كلمة المرور';

  @override
  String get pfFaq5A => 'في شاشة تسجيل الدخول، اضغط «نسيت كلمة المرور؟»: يُرسل رمز إعادة التعيين إلى بريدك الإلكتروني.';

  @override
  String get pfContactSoon => 'ستتوفر وسيلة التواصل هذه قريبًا. استخدم المساعد في الأثناء.';

  @override
  String get pfReplyDaytime => 'الرد خلال اليوم';

  @override
  String get pfWithin48h => 'خلال 48 ساعة';

  @override
  String get pfImmediate => 'فوري';

  @override
  String get pfFaq => 'الأسئلة الشائعة';

  @override
  String get pfAlreadyTitle => 'أنت متصل بالفعل على هاتف آخر';

  @override
  String get pfAlreadyText => 'لا يمكن فتح حسابك إلا على هاتف واحد في كل مرة.';

  @override
  String get pfAlreadyNote => 'سجّل الخروج على الهاتف الآخر (الملف الشخصي › تسجيل الخروج)، ثم أعد المحاولة هنا. لم يعد الهاتف الآخر بحوزتك؟ أعد تعيين كلمة المرور.';

  @override
  String get pfRetryLogin => 'إعادة محاولة الدخول';

  @override
  String get pfForgotPw => 'نسيت كلمة المرور؟';

  @override
  String get pfSignedOutTitle => 'تم تسجيل خروجك';

  @override
  String get pfSignedOutText => 'تم فتح حسابك على هاتف آخر، أو انتهت صلاحية جلستك.';

  @override
  String get pfNotYou => 'لم تكن أنت؟ سجّل الدخول من جديد ثم غيّر كلمة المرور: سيؤدي ذلك إلى تسجيل خروج الهاتف الآخر.';

  @override
  String get pfSignInAgain => 'تسجيل الدخول من جديد';

  @override
  String get tpSeeEvents => 'عرض الأحداث';

  @override
  String get pfTermsSub => 'شروط الاستخدام والبيع، المعطيات الشخصية';

  @override
  String get pfFaq4Q2 => 'حسابي مفتوح على هاتف آخر، ماذا أفعل؟';

  @override
  String get pfFaq4A2 => 'لا يمكن تسجيل الدخول إلى حسابك إلا على هاتف واحد في كل مرة. لإعادة الدخول: افتح الملف الشخصي ثم الأمان (في التطبيق أو على الموقع)، أدخل كلمة المرور واضغط «تسجيل الخروج من الأجهزة الأخرى». يمكنك بعد ذلك تسجيل الدخول على هذا الهاتف. ملاحظة: يمكنك البقاء متصلًا في الوقت نفسه على الموقع وعلى التطبيق.';

  @override
  String get pfCguPreamble => 'تمهيد';

  @override
  String get pfCguP0 => 'تُقدَّم خدمات التذاكر في التطبيق الرسمي لنادي الوداد الرياضي («التطبيق») من طرف Play Management Group. بإنشائك حسابًا، فإنك تقبل هذه الشروط. ويُعدّ تأكيد الدفع قبولًا نهائيًا لهذه الشروط بالنسبة للطلب المعني.';

  @override
  String get pfCgu1 => '1 – أحكام عامة';

  @override
  String get pfCgu1a => '1-1 الأطراف. نادي الوداد الرياضي (WAC) – فرع كرة القدم، شركة مساهمة، شارع الرياضة، الدار البيضاء. Play Management Group (PMG)، شركة خاضعة للقانون المغربي، السجل التجاري بالدار البيضاء رقم 553419، زنقة سمية، إقامة شهرزاد 3، الطابق 5، رقم 22، النخيل، الدار البيضاء. تعمل PMG وسيطًا للوداد في البيع: تتعلق هذه الشروط بالبيع وخدمات التطبيق، وليس بتنظيم المباريات.';

  @override
  String get pfCgu1b => '1-2 الموضوع. تحديد حقوق والتزامات الأطراف في استخدام التطبيق والشراء عن بعد لتذاكر واشتراكات الوداد.';

  @override
  String get pfCgu1c => '1-3 التعديل. يمكن لـ PMG والوداد تعديل هذه الشروط في أي وقت؛ ويُبلَّغ العضو بذلك داخل التطبيق. الشروط المطبقة هي السارية في تاريخ الطلب. بطلان أحد البنود لا يؤدي إلى بطلان البنود الأخرى.';

  @override
  String get pfCgu2 => '2 – الحساب';

  @override
  String get pfCgu2a => '2-1 الإنشاء. يتطلب الشراء وإعادة البيع والتحويلات وWydad Pay حسابًا. بدون حساب، يتيح التطبيق تصفح الأخبار والرزنامة والمتجر. يقدّم العضو اسمًا شخصيًا وعائليًا مطابقين لوثيقة هويته، لأن التذاكر اسمية. ويُستخدم البريد الإلكتروني كمعرّف ولا يمكن تعديله إلا من طرف الدعم.';

  @override
  String get pfCgu2b => '2-2 هاتف واحد. لا يمكن تسجيل الدخول إلى الحساب إلا على هاتف واحد في كل مرة، لكن يمكن ذلك في الوقت نفسه على التطبيق وعلى الموقع. لتغيير الهاتف، يسجّل العضو الخروج من الأجهزة الأخرى من الملف الشخصي > الأمان، بكلمة المرور.';

  @override
  String get pfCgu2c => '2-3 الأمان. يحافظ العضو على سرية كلمة المرور. وتُعدّ كل عملية منجزة من حسابه صادرة عنه.';

  @override
  String get pfCgu2d => '2-4 الحذف والتعليق. يمكن للعضو حذف حسابه من الملف الشخصي > الأمان؛ وتضيع حينها تذاكره القادمة وإعلاناته الجارية. يمكن لـ PMG والوداد تعليق حساب في حالة الاحتيال أو إعادة البيع خارج Ticketplace أو عدم احترام هذه الشروط.';

  @override
  String get pfCgu3 => '3 – التذاكر';

  @override
  String get pfCgu3a => '3-1 الطلب. يصبح الطلب نهائيًا فور تأكيد الدفع، ويتم الإشعار به في التطبيق وعبر البريد الإلكتروني. يحوز العضو 4 تذاكر كحد أقصى لكل مباراة، بما في ذلك التحويلات وTicketplace. يمكن لـ PMG والوداد رفض طلب لسبب مشروع، خاصة الكميات غير العادية. في حالة الدفع نقدًا في وكالة، تُحجز التذاكر لمدة ساعتين.';

  @override
  String get pfCgu3b => '3-2 التذكرة. التذكرة اسمية ومتاحة فقط في التطبيق. يتفعّل رمز QR الخاص بها قبل 3 ساعات من انطلاق المباراة ويتجدد بانتظام: لقطة الشاشة لا تسمح بالدخول. لا تسمح التذكرة بالدخول إلا مرة واحدة؛ وكل خروج نهائي.';

  @override
  String get pfCgu3c => '3-3 الدخول إلى الملعب. قد يُطلب تقديم وثيقة هوية مطابقة لاسم التذكرة. يحترم العضو نظام الوداد وقواعد الجامعة الملكية المغربية لكرة القدم والعصبة الوطنية والكاف وتعليمات السلامة. لا يُسمح بدخول القاصرين غير المرفقين بأوليائهم.';

  @override
  String get pfCgu3d => '3-4 الإلغاء والاسترداد. لا يوجد حق في التراجع. لا تُسترجع التذكرة ولا تُستبدل ولا يُسترد ثمنها، بما في ذلك في حالة ضياع الهاتف، إلا في حالة إلغاء المباراة. وفي هذه الحالة، يُرد ثمن التذكرة فقط إلى حاملها، عبر وسيلة الدفع المستعملة أو على Wydad Pay، في أجل أقصاه 30 يومًا بعد التاريخ المقرر. يُبلَّغ العضو بكل إلغاء أو تعديل عبر إشعار وبريد إلكتروني.';

  @override
  String get pfCgu3e => '3-5 القوة القاهرة. لا يتحمل الوداد المسؤولية في حالة القوة القاهرة أو فعل الغير: سوء الأحوال الجوية، الإضرابات، تغيير التنظيم، توقيف الملعب، قرار سلطة، عدم توفر الملعب.';

  @override
  String get pfCgu4 => '4 – الاشتراك';

  @override
  String get pfCgu4a => 'تمنح بطاقة الاشتراك، المتوفرة في محفظة التطبيق، حق الدخول إلى مباريات الوداد على أرضه في البطولة الاحترافية إنوي للموسم المعني. وهي شخصية تمامًا وتفترض معرفة هوية المشترك وعنوانه. يؤدي كل احتيال أو مسّ بقواعد السلامة إلى فسخ الاشتراك دون استرداد ودون المساس بالمتابعات. يمكن للوداد تكييف استعمال الاشتراكات للأحداث الاستثنائية دون تعويض.';

  @override
  String get pfCgu5 => '5 – التحويلات وTicketplace';

  @override
  String get pfCgu5a => '5-1 إعادة البيع. يُمنع كل إعادة بيع للتذكرة خارج Ticketplace؛ ويمكن إلغاء التذكرة المعاد بيعها في مكان آخر دون استرداد.';

  @override
  String get pfCgu5b => '5-2 التحويل. يمكن تحويل التذكرة مجانًا إلى عضو آخر، يجب عليه قبولها قبل انطلاق المباراة؛ وإلا فإنها تعود إلى المرسل، الذي يمكنه الإلغاء ما دام التحويل لم يُقبل. بعد القبول، تُصدر تذكرة جديدة باسم المستلم.';

  @override
  String get pfCgu5c => '5-3 Ticketplace. خدمة رسمية لإعادة البيع بين الأعضاء، مخصصة للتذاكر المشتراة من الشباك الرسمي:';

  @override
  String get pfCgu5d => '• يجب أن يتوفر البائع على Wydad Pay، يُدفع فيه عائد البيع؛';

  @override
  String get pfCgu5e => '• يتراوح السعر بين السعر المدفوع وضعفه؛';

  @override
  String get pfCgu5f => '• رسوم الخدمة: 5٪ تُخصم من البائع و7٪ تُضاف على المشتري؛';

  @override
  String get pfCgu5g => '• يتوفر المشتري على 10 دقائق للدفع؛ وتُسحب العروض غير المباعة قبل ساعتين من المباراة؛';

  @override
  String get pfCgu5h => '• لا يمكن إعادة بيع تذكرة مشتراة من Ticketplace.';

  @override
  String get pfCgu6 => '6 – Wydad Pay';

  @override
  String get pfCgu6a => 'Wydad Pay محفظة إلكترونية مقدّمة بالشراكة مع Chari Money، مؤسسة أداء معتمدة، وفق شروطها العامة المقبولة عند فتح المحفظة. ترتبط المحفظة برقم هاتف العضو؛ ويتم تأكيد كل عملية صادرة برمز سري. تتوقف الحدود لكل عملية على مستوى التحقق: 1000 أو 4000 أو 20000 درهم.';

  @override
  String get pfCgu7 => '7 – المتجر وFan Zone والإشعارات';

  @override
  String get pfCgu7a => '7-1 المتجر. تُدار متاجر المتجر مباشرة من طرف شركائنا وفق شروطهم الخاصة. لأي شكاية، يتواصل العضو مباشرة مع المتجر المعني.';

  @override
  String get pfCgu7b => '7-2 Fan Zone. الألعاب مجانية ودون إلزام بالشراء. تُمنح الجوائز وفق نظام كل لعبة ولا يمكن استبدالها أو إعادة بيعها.';

  @override
  String get pfCgu7c => '7-3 الإشعارات. بموافقة العضو، يرسل التطبيق إشعارات فورية وعبر واتساب، يمكن تعديلها في الملف الشخصي > الإشعارات.';

  @override
  String get pfCgu8 => '8 – السعر والدفع والشكايات';

  @override
  String get pfCgu8a => '8-1 السعر. بالدرهم، شاملًا لجميع الرسوم؛ والسعر المؤكد عند الطلب نهائي.';

  @override
  String get pfCgu8b => '8-2 الدفع. عبر Wydad Pay أو البطاقة البنكية أو نقدًا في وكالة. تُؤمَّن المدفوعات بالبطاقة من طرف مركز النقديات (CMI). يضمن العضو أنه مخوّل لاستعمال وسيلة الدفع المختارة.';

  @override
  String get pfCgu8c => '8-3 الشكايات. خدمة الزبناء: contact@wydadticketing.com، أو الملف الشخصي > المساعدة والتواصل. يجب الإبلاغ عن أي خطأ في التذكرة داخل 48 ساعة.';

  @override
  String get pfCgu8d => '8-4 القانون المطبق. القانون المغربي؛ ويُعرض كل نزاع على المحكمة المختصة.';

  @override
  String get pfCgu9 => '9 – المعطيات الشخصية';

  @override
  String get pfCgu9a => 'تُستخدم المعطيات المجمّعة (الهوية، البريد الإلكتروني، الهاتف، الطلبات، التذاكر، التحويلات، عمليات إعادة البيع، التفضيلات، الجهاز المتصل) لتدبير الحساب وربط كل تذكرة بحاملها ومعالجة المدفوعات والاستردادات والوقاية من الاحتيال وإخبار العضو. وهي موجهة إلى الوداد وPMG، ولا تُنقل إلى مقدمي الخدمات التقنية والأداء إلا لتنفيذ الخدمات.';

  @override
  String get pfCgu9b => 'طبقًا للقانون 09-08، لك الحق في الولوج إلى معطياتك الشخصية وتصحيحها والتعرض على معالجتها، ويمكنك ممارسته من الملف الشخصي > معلوماتي أو عبر contact@wydadticketing.com. وقد تم التصريح بهذه المعالجة لدى اللجنة الوطنية لمراقبة حماية المعطيات ذات الطابع الشخصي تحت رقم D-GC-1279/2025.';

  @override
  String get pfCgu9c => 'يستخدم التطبيق معرّفات تقنية للجلسة والأمان وقياس اشتغاله. ولا تُستخدم المعرّفات الإشهارية للهاتف إلا بموافقة العضو.';

  @override
  String get pfTermsPdfSoon => 'ستتوفر نسخة PDF من الشروط قريبًا.';

  @override
  String get pfTermsTitle => 'الشروط العامة للاستخدام والبيع';

  @override
  String get pfTermsDate => 'سارية ابتداءً من 22/11/2026';

  @override
  String get pfTermsQuestion => 'لديك سؤال؟ contact@wydadticketing.com';

  @override
  String get pfWaMessage => 'أتواصل معكم من تطبيق Wydad Ticketing.';

  @override
  String get tpBaasFailed => 'فشل الدفع بالبطاقة.';

  @override
  String get tpBaasCard => 'البطاقة البنكية Chari';

  @override
  String get tpBaasCardSub => 'Visa، Mastercard · 3D Secure · البطاقات المحفوظة';

  @override
  String get tpBaas3ds => 'التحقق 3D Secure';

  @override
  String get tpNoPaymentMethod => 'لا توجد أي وسيلة دفع متاحة حاليا.';

  @override
  String get bqKappaSoon => 'سيكون متجر Kappa متاحا قريبا في التطبيق. ترقبوا!';

  @override
  String get fzSubtitle => 'العب، صوّت وحاول الفوز بمقاعدك.';

  @override
  String get fzLive => 'مباشر';

  @override
  String get fzVoteOpen => 'التصويت مفتوح';

  @override
  String get fzMotmTitle => 'رجل المباراة';

  @override
  String get fzMotmBadge => 'بعد كل مباراة';

  @override
  String get fzMotmSub => 'اختر أفضل لاعب في المباراة';

  @override
  String get fzVoteNow => 'صوّت الآن';

  @override
  String get fzSeeResults => 'عرض النتائج';

  @override
  String get fzVote => 'صوّت';

  @override
  String get fzQuizTitle => 'مسابقة اليوم';

  @override
  String get fzQuizBadge => 'اختبر نفسك';

  @override
  String get fzQuizSub => 'أسئلة حول النادي';

  @override
  String get fzPlay => 'العب';

  @override
  String get fzPotmTitle => 'لاعب الشهر';

  @override
  String fzPotmBadge(String month) {
    return 'تصويت · $month';
  }

  @override
  String get fzPotmSub => 'صوّت للاعب الشهر المفضل لديك';

  @override
  String get fzPotmSoon => 'التصويت على لاعب الشهر سيصل قريبا جدا إلى التطبيق.';

  @override
  String get fzMoreTitle => 'ألعاب أخرى قادمة';

  @override
  String get fzMoreSub => 'توقعات، تحديات، مسابقات… ابق على اطلاع حتى لا يفوتك شيء.';

  @override
  String fzUnavailable(String game) {
    return '$game غير متاح حاليا. عد قريبا!';
  }

  @override
  String get fzNoMatchVote => 'لا يوجد تصويت مفتوح حاليا. يفتح التصويت على رجل المباراة خلال كل مباراة للوداد.';

  @override
  String tpMatchesRange(String v, String v2, String total) {
    return 'المباريات $v إلى $v2 من $total';
  }

  @override
  String get tpBaasNoSavedCard => 'لا توجد بطاقة محفوظة في حسابك. أدخل بطاقتك: سيتم حفظها بعد أول عملية دفع ناجحة.';

  @override
  String get hmDiscover => 'اكتشف';

  @override
  String get hmOfficialPageCaps => '· الصفحة الرسمية';

  @override
  String get hmSeeArticle => 'عرض الخبر';

  @override
  String get nwFeaturedCaps => 'في الواجهة';

  @override
  String get nwFacebookCaps => 'على فيسبوك';

  @override
  String get nwOfficialCaps => 'خبر رسمي';

  @override
  String get tkEventEndedMsg => 'انتهى هذا الحدث: لم يعد بإمكانك إعادة بيع هذه التذاكر أو تحويلها.';

  @override
  String get hmEventEndedCaps => 'انتهى الحدث';

  @override
  String get obSelectHint => 'حدد التذاكر لتحويلها أو إعادة بيعها';

  @override
  String obSelectedCount(String n) {
    return '$n تذكرة محددة';
  }

  @override
  String get obNotTransferable => 'بعض التذاكر المحددة لا يمكن تحويلها.';

  @override
  String get obNotResellable => 'بعض التذاكر المحددة لا يمكن إعادة بيعها.';

  @override
  String get obResellSameCategory => 'اختر تذاكر من نفس الفئة لإعادة بيعها.';

  @override
  String obCannotResellX(String ticket, String reason) {
    return 'لا يمكن إعادة بيع $ticket: $reason';
  }

  @override
  String get obReasonEnded => 'انتهى الحدث.';

  @override
  String get obReasonClosed => 'إعادة البيع مغلقة (أقل من ساعتين قبل المباراة).';

  @override
  String get obReasonTicketplace => 'تم شراؤه من Ticketplace.';

  @override
  String get obReasonSentTransfer => 'لقد قمت بتحويله إلى شخص آخر.';

  @override
  String get obReasonOnResale => 'إنه معروض لإعادة البيع بالفعل.';

  @override
  String get obReasonPrinted => 'تمت طباعته بالفعل.';

  @override
  String get obReasonUsed => 'تم استخدامه بالفعل.';

  @override
  String get obReasonTransferPending => 'هناك تحويل قيد الانتظار لهذه التذكرة.';

  @override
  String get obReasonTransferRejected => 'تم رفض تحويلها.';

  @override
  String get obReasonInvalid => 'هذه التذكرة غير صالحة.';

  @override
  String wpTransferShareMsg(String amount, String date, String time, String sender) {
    return 'مرحبا 👋\nلقد أرسلت لك للتو $amount إلى محفظتك Wydad Pay.\nالمبلغ متوفر الآن في حسابك.\n📅 $date على الساعة $time\n— $sender\nافتح Wydad Pay في تطبيق Wydad Ticketing.';
  }

  @override
  String get hmHighlightsTitle => 'WAC HIGHLIGHTS';

  @override
  String get hmBook => 'احجز';

  @override
  String get smPlacementNumbered => 'مقاعد مرقمة';

  @override
  String smChooseSeatsTitle(String name) {
    return 'اختيار مقاعدي: $name';
  }

  @override
  String get smTapBlockToZoom => 'المس كتلة للتكبير';

  @override
  String get smTapAvailableSeats => 'المس المقاعد المتاحة';

  @override
  String get smSeatsChosen => 'المقاعد المختارة';

  @override
  String get smAvailable => 'متاح';

  @override
  String get smYourSelection => 'اختيارك';

  @override
  String get smAlreadyReserved => 'محجوز';

  @override
  String smSelectUpTo(String n) {
    return 'اختر حتى $n مقاعد.';
  }

  @override
  String smMaxSeats(String n) {
    return 'الحد الأقصى $n مقاعد لكل عملية شراء. أزل مقعدا للتغيير.';
  }

  @override
  String get smValidateSeats => 'تأكيد مقاعدي ←';

  @override
  String get smChooseSeatsOnMap => 'اختيار مقاعدي على المخطط';

  @override
  String get smEditSeats => 'تعديل مقاعدي';

  @override
  String get smLoadingMap => 'جار تحميل المخطط…';

  @override
  String get smMapError => 'تعذر تحميل مخطط المقاعد. حاول مرة أخرى.';

  @override
  String get smSoldOut => 'نفدت';

  @override
  String get smUnavailable => 'غير متاح';

  @override
  String get smSalesClosed => 'البيع مغلق';

  @override
  String get saleClosedMessage => 'بيع التذاكر مغلق لهذا الحدث.';

  @override
  String get smYourCategory => 'فئتك';

  @override
  String get smChooseHint => 'اختر من القائمة أو مباشرة على المخطط.';

  @override
  String get smSeats => 'المقاعد';

  @override
  String get smTotal => 'المجموع';

  @override
  String get smValidateSelection => 'تأكيد اختياري ←';

  @override
  String get smNoSeats => 'لا توجد مقاعد متاحة في هذا المخطط.';

  @override
  String smRemoveSeat(String label) {
    return 'إزالة المقعد $label';
  }

  @override
  String get smStadiumMap => 'مخطط الملعب';

  @override
  String get smTapZone => 'المس منطقة لاختيارها';

  @override
  String get wpSortBy => 'ترتيب حسب';

  @override
  String get wpSortNewest => 'الأحدث';

  @override
  String get wpSortOldest => 'الأقدم';

  @override
  String get wpSortAmountDesc => 'المبلغ: من الأعلى إلى الأدنى';

  @override
  String get wpSortAmountAsc => 'المبلغ: من الأدنى إلى الأعلى';

  @override
  String get wpSortCredits => 'المداخيل أولاً';

  @override
  String get wpSortDebits => 'المصاريف أولاً';

  @override
  String get wpSearchOps => 'ابحث بالاسم أو الرقم…';

  @override
  String get wpNoOpMatch => 'لا توجد عملية تطابق بحثك.';

  @override
  String get wpSortTopups => 'الشحن';

  @override
  String get wpSortGains => 'الأرباح';

  @override
  String get wpSortResale => 'إعادة البيع';

  @override
  String get hmPressAgainToExit => 'اضغط مرة أخرى للخروج';

  @override
  String get tkScannedAtEntry => 'تم مسح هذه التذكرة عند الدخول';

  @override
  String get tkPhysicalOnly => 'يرجى الدخول بتذكرتك الورقية';

  @override
  String get tkPhysicalOnlyHint => 'رمز QR غير مقبول لهذه الفئة: اطبع تذكرتك أو قدّم تذكرتك الورقية عند الدخول.';

  @override
  String get cmiPrintReceipt => 'طباعة الإيصال';

  @override
  String get btVisitStore => 'زيارة المتجر';

  @override
  String get btSeeMyTickets => 'عرض تذاكري';

  @override
  String kyCurrentLimit(String limit) {
    return 'سقفك الحالي: $limit';
  }

  @override
  String get kyChooseLevel => 'لرفع سقف حسابك، اختر المستوى الذي تريده';

  @override
  String kyLevelTitle(String level, String limit) {
    return 'المستوى $level: $limit';
  }

  @override
  String kyUpTo(String limit) {
    return 'ستتمكن من الاحتفاظ بما يصل إلى $limit في حسابك';
  }

  @override
  String get kyReq2 => 'البطاقة الوطنية + صورة ذاتية بيومترية (ShareID)';

  @override
  String get kyReq3 => 'البطاقة الوطنية + إثبات السكن';

  @override
  String get kyReq4 => 'ملف كامل + إثبات الدخل';

  @override
  String get kyTime2 => '~2 د';

  @override
  String get kyTime3 => '~24 س';

  @override
  String get kyTime4 => 'حسب الملف';

  @override
  String get kyCurrentBadge => 'المستوى الحالي';

  @override
  String get kyValidated => 'تم التحقق';

  @override
  String get kyNeedL3 => 'يتطلب المستوى 3';

  @override
  String get kyHowTo => 'كيف أرفع مستوى حسابي؟';

  @override
  String get kyGuideTitle => 'دليل المستويات والوثائق:';

  @override
  String get kyGuide2 => 'المستوى 2 (4000 درهم): تحقق بيومتري آلي عبر ShareID (مسح البطاقة الوطنية من الجهتين وصورة ذاتية مباشرة في أقل من دقيقتين).';

  @override
  String get kyGuide3 => 'المستوى 3 (20000 درهم): تحقق بيومتري مع إثبات سكن لا يتجاوز 3 أشهر (فاتورة ماء أو كهرباء أو هاتف أو شهادة).';

  @override
  String get kyGuide4 => 'المستوى 4 (100000 درهم): الحد الأقصى القانوني لبنك المغرب. يتطلب حساباً من المستوى 3 وإثبات الدخل (ورقة الأجر أو إشعار ضريبي أو حصيلة).';

  @override
  String get kyStart => 'ابدأ';

  @override
  String get kyConnecting => 'جارٍ الاتصال بـ ShareID…';

  @override
  String get kyInReviewTitle => 'قيد المراجعة';

  @override
  String get kyInReviewText => 'طلب رفع المستوى قيد المراجعة من طرف فريقنا. سيتم إشعارك فور الموافقة عليه.';

  @override
  String get kyMaxTitle => 'تم بلوغ المستوى الأقصى';

  @override
  String get kyMaxText => 'تهانينا! حسابك يستفيد بالفعل من السقف الأقصى (المستوى 4: 100000 درهم).';

  @override
  String get kyL4NeedsL3 => 'يتطلب المستوى 4 أن يكون حسابك مصادقاً عليه في المستوى 3 أولاً.';

  @override
  String get kySuccessTitle => 'تم التحقق بنجاح!';

  @override
  String get kyApplying => 'جارٍ تطبيق رفع مستوى حسابك…';

  @override
  String get kyInProgress => 'التحقق جارٍ… أبقِ هذه الصفحة مفتوحة.';

  @override
  String get kySubmitted => 'تم إرسال طلب رفع المستوى بنجاح.';

  @override
  String get kyErrPrepare => 'خطأ أثناء تحضير التحقق';

  @override
  String get kyRetry => 'أعد المحاولة';

  @override
  String wpTopupOverCap(String room, String level, String cap) {
    return 'المبلغ مرتفع جداً: برصيدك الحالي يمكنك الشحن بحد أقصى $room (سقف المستوى $level: $cap).';
  }

  @override
  String wpTopupRoomHelper(String room, String level, String cap) {
    return 'يمكنك الشحن حتى $room · سقف المستوى $level: $cap';
  }

  @override
  String wpTopupCapReached(String level, String cap) {
    return 'تم بلوغ سقف المستوى $level ($cap). ارفع مستوى حسابك لشحن المزيد.';
  }

  @override
  String get kyTryLater => 'الخدمة غير متاحة. يرجى المحاولة لاحقاً.';

  @override
  String tpCashplusSub(String fee) {
    return 'نقداً في وكالة CashPlus · رسوم $fee٪';
  }

  @override
  String get btCashplusNote => 'يُرسَل رمز CashPlus والتعليمات إلى البريد الإلكتروني لحسابك. ادفع المبلغ في الوكالة خلال 16 ساعة؛ تُصدر التذاكر بعد الأداء.';

  @override
  String btCashplusShare(String ref, String amount) {
    return 'مرجع الأداء CashPlus: $ref\nالمبلغ المطلوب: $amount';
  }

  @override
  String btAgencyShare(String ref, String amount) {
    return 'مرجع الأداء في الوكالة: $ref\nالمبلغ المطلوب: $amount';
  }

  @override
  String get btRefCopied => 'تم نسخ المرجع';

  @override
  String get wpChariRefCaps => 'مرجع CHARI';

  @override
  String get wpChariRefCopied => 'تم نسخ مرجع Chari';

  @override
  String get wpChariWithdrawCode => 'رمز السحب Chari';

  @override
  String get wpWithdrawCodeCopied => 'تم نسخ رمز السحب';

  @override
  String get obReasonReceivedTransfer => 'تم استلامها عبر تحويل: لا يمكن إعادة بيع التذاكر المحوّلة.';

  @override
  String get swTransferNoResell => 'لا يمكن إعادة بيع التذاكر المستلمة عبر تحويل.';

  @override
  String wpResaleNoteX(String pct) {
    return 'سعر البيع ناقص رسوم إعادة البيع ($pct). التفاصيل في «إعلاناتي» على Ticketplace.';
  }

  @override
  String homeHelloX(String name) {
    return 'مرحباً $name';
  }

  @override
  String get homeHello => 'مرحباً،';

  @override
  String get wpTopupClosed => 'لا يمكن شحن الحساب في الوقت الحالي.';

  @override
  String wpTopupOrgLeft(String left) {
    return 'لم يتبقَّ سوى $left متاحة لشحن محفظتك.';
  }

  @override
  String get wlLockedTitle => 'Wydad Pay مقفل';

  @override
  String get wlLockedText => 'أكّد هويتك ببصمتك أو Face ID أو رمز هاتفك للدخول إلى محفظتك.';

  @override
  String get wlUnlock => 'فتح القفل';

  @override
  String get wlPromptTitle => 'الدخول إلى Wydad Pay';

  @override
  String get wlPromptSub => 'أكّد هويتك';

  @override
  String get wlSettingTitle => 'قفل المحفظة';

  @override
  String get wlSettingText => 'البصمة أو Face ID أو رمز الهاتف عند كل فتح للمحفظة.';

  @override
  String get wlUnavailable => 'أضف بصمة أو Face ID أو رمز قفل على هاتفك لاستخدام هذا الخيار.';

  @override
  String get wlEnabled => 'تم تفعيل قفل المحفظة';

  @override
  String get wlDisabled => 'تم إيقاف قفل المحفظة';

  @override
  String get wlSection => 'أمان المحفظة';

  @override
  String get trAuthTitle => 'تحويل التذاكر';

  @override
  String get ntTitle => 'الإشعارات';

  @override
  String get ntEmpty => 'لا توجد إشعارات حالياً';

  @override
  String get ntEmptySub => 'ستظهر هنا إعلانات المباريات والتذاكر وWydad Pay.';

  @override
  String get ntMarkAllRead => 'تحديد الكل كمقروء';

  @override
  String get ntClear => 'مسح الكل';

  @override
  String get ntClearQ => 'مسح كل الإشعارات؟';

  @override
  String get ntCancel => 'إلغاء';

  @override
  String get hmMenu => 'القائمة';

  @override
  String get hmAssistance => 'المساعدة';

  @override
  String get hmChangeLanguage => 'تغيير اللغة';

  @override
  String get ntOpen => 'فتح';

  @override
  String get ntPermissionDenied => 'الإشعارات مرفوضة على هذا الهاتف. فعّلها من إعدادات التطبيق.';

  @override
  String get wnTitle => 'أهازيج الوينرز 2005';

  @override
  String get wnSub => 'استمع إلى أهازيج المدرجات على منصتك المفضلة.';

  @override
  String wnListenOn(String app) {
    return 'استمع على $app';
  }

  @override
  String get wnBanner => 'أهازيج الوينرز';

  @override
  String get wnPlaylist => 'الأهازيج';

  @override
  String get wnNowPlaying => 'قيد التشغيل';

  @override
  String get wnLoadError => 'تعذّر تحميل المحتوى حالياً.';

  @override
  String get wnOpenYoutube => 'فتح في YouTube';

  @override
  String get wnAlsoOn => 'متوفر أيضاً على';

  @override
  String get wpAuthTitle => 'تأكيد العملية';

  @override
  String get ytLatestVideos => 'أحدث الفيديوهات';

  @override
  String get homeCreateWallet => 'إنشاء محفظتي';

  @override
  String get netOffTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get netOffMsg => 'يرجى تفعيل اتصالك بالإنترنت (Wi-Fi أو بيانات الجوال) ثم المحاولة مرة أخرى.';

  @override
  String get netOffHome => 'العودة إلى الرئيسية';

  @override
  String get netOffWaiting => 'سيعود التطبيق للعمل تلقائيًا فور عودة الاتصال بالإنترنت.';

  @override
  String get tpEditKeptOldPrice => 'تعذّر حفظ السعر الجديد: أُعيد عرض إعلانك للبيع بالسعر السابق.';

  @override
  String get tpRepublishFailed2 => 'تعذّر تعديل السعر وإعادة عرض الإعلان. أصبحت تذاكرك متاحة من جديد في «تذاكري».';

  @override
  String get btCashplusRefCaps => 'مرجع كاش بلوس';

  @override
  String get btCashplusRefCopied => 'تم نسخ مرجع كاش بلوس';

  @override
  String get wpTransferReceived => 'تحويل مستلم';

  @override
  String wpTransferReceivedFrom(String name) {
    return 'تحويل مستلم من $name';
  }

  @override
  String get obReasonQrShown => 'رمز QR معروض: لم يعد البيع أو التحويل ممكناً.';

  @override
  String get scanOtherTicketDevice => 'للوصول إلى التذاكر المتبقية، استخدم الهاتف الذي تم به المسح الأول.';

  @override
  String get scanOtherTicketTitle => 'الطلب مرتبط بهاتف آخر';
}
