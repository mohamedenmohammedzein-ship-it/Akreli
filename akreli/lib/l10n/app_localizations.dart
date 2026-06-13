import 'package:flutter/widgets.dart';

abstract class AppLocalizations {
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  String get appTitle;
  String get homeTitle;
  String get homeSubtitle;
  String get searchHint;
  String maxBudget(int price);
  String carsAvailable(int count);
  String get noCarsFound;
  String get reserveNow;
  String get categoryAll;
  String get categoryEco;
  String get categorySuv;
  String get categoryPremium;
  String get categoryElectric;
  String get securePayment;
  String get customerReviews;
  String get available;
  String get unavailable;
  String get seats;
  String get gearbox;
  String get energy;
  String get clientReviews;
  String get includedEquipment;
  String get yourBooking;
  String get pickup;
  String get returnDate;
  String get serviceFeesIncluded;
  String get included;
  String get totalToPay;
  String get confirm;
  String get share;
  String get shareComingSoon;
  String bookingConfirmed(String id, int price);
  String get myBookings;
  String get noBookings;
  String get cancel;
  String get bookingCancelled;
  String get account;
  String get historyComingSoon;
  String days(int count);
  String perDay(int price);
  String verifiedReviews(int count);
  String get language;
  String get statusConfirmed;
  String get statusPending;
  String get statusCancelled;
  String get statusCompleted;

  String get navHome;
  String get navFavorites;
  String get navBookings;
  String get navAdmin;
  String get navProfile;
  String get myFavorites;
  String get administration;
  String get loginToSeeProfile;
  String get statsTooltip;
  String get syncTooltip;
  String get syncComplete;
  String get showUnavailable;
  String get pickupZone;
  String get allZones;

  String get signUpSubtitle;
  String get signInSubtitle;
  String get login;
  String get signUp;
  String get fullName;
  String get phone;
  String get email;
  String get password;
  String get showPassword;
  String get hidePassword;
  String get enterFullName;
  String get enterValidName;
  String get enterValidPhone;
  String get enterValidEmail;
  String get minPasswordLength;
  String get createAccount;
  String get signInButton;
  String get demoAccount;
  String get invalidCredentials;
  String get emailAlreadyExists;

  String get save;
  String get darkMode;
  String get signOut;
  String get profileTitle;
  String get profileUpdated;

  String get noFavorites;
  String get favoritesHint;

  String get paymentPending;
  String get paymentPaid;
  String get paymentFailed;
  String get syncedApi;
  String get localOnly;
  String get receipt;
  String get markComplete;
  String get shareableReceipt;
  String get close;
  String get receiptHeader;
  String get receiptReference;
  String get receiptVehicle;
  String get receiptPeriod;
  String get receiptDuration;
  String get receiptAmount;
  String get receiptPayment;
  String get receiptStatus;
  String get receiptSync;
  String get notSynced;

  String get paying;
  String get shareReceiptAfterBooking;
  String get bankiliPayment;
  String get bankili;
  String get apiValidation;
  String amountToPay(int amount);
  String get bankiliNumber;
  String get payAndBook;
  String get invalidBankiliNumber;
  String get bankiliPaymentSuccess;
  String priceTimesDays(int pricePerDay, int days);

  String get car;
  String get addCar;
  String get choosePhoto;
  String get photoUrlOptional;
  String get brand;
  String get model;
  String get location;
  String get pricePerDayLabel;
  String get category;
  String get invalidPrice;
  String get requiredField;
  String get add;
  String get photoPreview;

  String get statistics;
  String get cars;
  String availableCount(int count);
  String get bookingsLabel;
  String confirmedCount(int count);
  String get completedLabel;
  String get completedDetail;
  String get cancelledLabel;
  String get cancelledDetail;
  String get revenue;
  String get revenueDetail;
  String get synchronization;
  String get apiBookings;

  String reminderMessage(
    String brand,
    String name,
    int day,
    int month,
    int year,
  );
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['fr', 'ar'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    if (locale.languageCode == 'ar') return AppLocalizationsAr();
    return AppLocalizationsFr();
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

class AppLocalizationsFr extends AppLocalizations {
  @override
  String get appTitle => 'Akreli';
  @override
  String get homeTitle => 'Réservez votre voiture';
  @override
  String get homeSubtitle =>
      'Recherche rapide, prix clairs et réservation sécurisée.';
  @override
  String get searchHint => 'Localisation, marque ou modèle';
  @override
  String maxBudget(int price) => 'Budget maximum: $price MRU/j';
  @override
  String carsAvailable(int count) => '$count voitures disponibles';
  @override
  String get noCarsFound => 'Aucune voiture ne correspond.';
  @override
  String get reserveNow => 'Réserver maintenant';
  @override
  String get categoryAll => 'Tous';
  @override
  String get categoryEco => 'Éco';
  @override
  String get categorySuv => 'SUV';
  @override
  String get categoryPremium => 'Premium';
  @override
  String get categoryElectric => 'Électrique';
  @override
  String get securePayment => 'Paiement sécurisé';
  @override
  String get customerReviews => 'Avis clients';
  @override
  String get available => 'Disponible';
  @override
  String get unavailable => 'Indisponible';
  @override
  String get seats => 'Places';
  @override
  String get gearbox => 'Boîte';
  @override
  String get energy => 'Énergie';
  @override
  String get clientReviews => 'Avis clients';
  @override
  String get includedEquipment => 'Équipements inclus';
  @override
  String get yourBooking => 'Votre réservation';
  @override
  String get pickup => 'Prise en charge';
  @override
  String get returnDate => 'Retour';
  @override
  String get serviceFeesIncluded => 'Frais de service';
  @override
  String get included => 'Inclus';
  @override
  String get totalToPay => 'Total à payer';
  @override
  String get confirm => 'Confirmer';
  @override
  String get share => 'Partager';
  @override
  String get shareComingSoon => 'Partage bientôt disponible.';
  @override
  String bookingConfirmed(String id, int price) =>
      'Réservation $id confirmée - $price MRU';
  @override
  String get myBookings => 'Mes réservations';
  @override
  String get noBookings => 'Aucune réservation pour le moment.';
  @override
  String get cancel => 'Annuler';
  @override
  String get bookingCancelled => 'Réservation annulée.';
  @override
  String get account => 'Compte utilisateur';
  @override
  String get historyComingSoon => 'Historique et réservations';
  @override
  String days(int count) => '$count jours';
  @override
  String perDay(int price) => '$price MRU/j';
  @override
  String verifiedReviews(int count) => '$count avis vérifiés sur cette voiture';
  @override
  String get language => 'Langue';
  @override
  String get statusConfirmed => 'Confirmée';
  @override
  String get statusPending => 'En attente';
  @override
  String get statusCancelled => 'Annulée';
  @override
  String get statusCompleted => 'Terminée';

  @override
  String get navHome => 'Accueil';
  @override
  String get navFavorites => 'Favoris';
  @override
  String get navBookings => 'Réservations';
  @override
  String get navAdmin => 'Admin';
  @override
  String get navProfile => 'Profil';
  @override
  String get myFavorites => 'Mes favoris';
  @override
  String get administration => 'Administration';
  @override
  String get loginToSeeProfile =>
      'Connectez-vous pour voir votre profil.';
  @override
  String get statsTooltip => 'Statistiques';
  @override
  String get syncTooltip => 'Synchroniser';
  @override
  String get syncComplete => 'Synchronisation terminée.';
  @override
  String get showUnavailable => 'Afficher les voitures indisponibles';
  @override
  String get pickupZone => 'Zone de retrait';
  @override
  String get allZones => 'Toutes zones';

  @override
  String get signUpSubtitle => 'Créer un compte pour réserver une voiture.';
  @override
  String get signInSubtitle =>
      'Connectez-vous pour gérer vos réservations.';
  @override
  String get login => 'Connexion';
  @override
  String get signUp => 'Inscription';
  @override
  String get fullName => 'Nom complet';
  @override
  String get phone => 'Téléphone';
  @override
  String get email => 'Email';
  @override
  String get password => 'Mot de passe';
  @override
  String get showPassword => 'Afficher le mot de passe';
  @override
  String get hidePassword => 'Masquer le mot de passe';
  @override
  String get enterFullName => 'Entrez votre nom complet.';
  @override
  String get enterValidName => 'Entrez un nom valide.';
  @override
  String get enterValidPhone => 'Entrez un numéro valide.';
  @override
  String get enterValidEmail => 'Entrez un email valide.';
  @override
  String get minPasswordLength => 'Minimum 6 caractères.';
  @override
  String get createAccount => 'Créer le compte';
  @override
  String get signInButton => 'Se connecter';
  @override
  String get demoAccount => 'Compte démo: ahmed@example.com / 123456';
  @override
  String get invalidCredentials => 'Identifiants incorrects.';
  @override
  String get emailAlreadyExists =>
      'Un compte existe déjà avec cet email.';

  @override
  String get save => 'Enregistrer';
  @override
  String get darkMode => 'Mode sombre';
  @override
  String get signOut => 'Se déconnecter';
  @override
  String get profileTitle => 'Profil';
  @override
  String get profileUpdated => 'Profil mis à jour.';

  @override
  String get noFavorites => 'Aucun favori pour le moment.';
  @override
  String get favoritesHint =>
      'Appuyez sur le cœur d\'une voiture pour la sauvegarder.';

  @override
  String get paymentPending => 'Paiement en attente';
  @override
  String get paymentPaid => 'Paiement valide';
  @override
  String get paymentFailed => 'Paiement échoué';
  @override
  String get syncedApi => 'Synchronisée API';
  @override
  String get localOnly => 'Locale uniquement';
  @override
  String get receipt => 'Reçu';
  @override
  String get markComplete => 'Terminer';
  @override
  String get shareableReceipt => 'Reçu partageable';
  @override
  String get close => 'Fermer';
  @override
  String get receiptHeader => 'AKRELI - REÇU DE RÉSERVATION';
  @override
  String get receiptReference => 'Référence';
  @override
  String get receiptVehicle => 'Véhicule';
  @override
  String get receiptPeriod => 'Période';
  @override
  String get receiptDuration => 'Durée';
  @override
  String get receiptAmount => 'Montant';
  @override
  String get receiptPayment => 'Paiement';
  @override
  String get receiptStatus => 'Statut';
  @override
  String get receiptSync => 'Sync API';
  @override
  String get notSynced => 'Non synchronisé';

  @override
  String get paying => 'Paiement...';
  @override
  String get shareReceiptAfterBooking =>
      'Le reçu partageable est disponible après réservation.';
  @override
  String get bankiliPayment => 'Paiement Bankili';
  @override
  String get bankili => 'Bankili';
  @override
  String get apiValidation => 'Validation API';
  @override
  String amountToPay(int amount) => 'Montant à payer: $amount MRU';
  @override
  String get bankiliNumber => 'Numéro Bankili';
  @override
  String get payAndBook => 'Payer et réserver';
  @override
  String get invalidBankiliNumber => 'Numéro Bankili invalide.';
  @override
  String get bankiliPaymentSuccess => 'Paiement Bankili valide.';
  @override
  String priceTimesDays(int pricePerDay, int days) =>
      '$pricePerDay MRU x $days j';

  @override
  String get car => 'Voiture';
  @override
  String get addCar => 'Ajouter une voiture';
  @override
  String get choosePhoto => 'Choisir une photo';
  @override
  String get photoUrlOptional => 'URL de la photo (optionnel)';
  @override
  String get brand => 'Marque';
  @override
  String get model => 'Modèle';
  @override
  String get location => 'Localisation';
  @override
  String get pricePerDayLabel => 'Prix MRU/j';
  @override
  String get category => 'Catégorie';
  @override
  String get invalidPrice => 'Prix invalide.';
  @override
  String get requiredField => 'Champ obligatoire.';
  @override
  String get add => 'Ajouter';
  @override
  String get photoPreview => 'Aperçu photo';

  @override
  String get statistics => 'Statistiques';
  @override
  String get cars => 'Voitures';
  @override
  String availableCount(int count) => '$count disponibles';
  @override
  String get bookingsLabel => 'Réservations';
  @override
  String confirmedCount(int count) => '$count confirmées';
  @override
  String get completedLabel => 'Terminées';
  @override
  String get completedDetail => 'Locations clôturées';
  @override
  String get cancelledLabel => 'Annulées';
  @override
  String get cancelledDetail => 'Historique conservé';
  @override
  String get revenue => 'Revenus';
  @override
  String get revenueDetail => 'MRU payés';
  @override
  String get synchronization => 'Synchronisation';
  @override
  String get apiBookings => 'Réservations API';

  @override
  String reminderMessage(
    String brand,
    String name,
    int day,
    int month,
    int year,
  ) =>
      'Rappel: $brand $name le $day/$month/$year.';
}

class AppLocalizationsAr extends AppLocalizations {
  @override
  String get appTitle => 'أكريلي';
  @override
  String get homeTitle => 'احجز سيارتك';
  @override
  String get homeSubtitle => 'بحث سريع، أسعار واضحة وحجز آمن.';
  @override
  String get searchHint => 'الموقع، الماركة أو الطراز';
  @override
  String maxBudget(int price) => 'الميزانية القصوى: $price أوقية/يوم';
  @override
  String carsAvailable(int count) => '$count سيارة متاحة';
  @override
  String get noCarsFound => 'لا توجد سيارة مطابقة.';
  @override
  String get reserveNow => 'احجز الآن';
  @override
  String get categoryAll => 'الكل';
  @override
  String get categoryEco => 'اقتصادي';
  @override
  String get categorySuv => 'SUV';
  @override
  String get categoryPremium => 'بريميوم';
  @override
  String get categoryElectric => 'كهربائي';
  @override
  String get securePayment => 'دفع آمن';
  @override
  String get customerReviews => 'تقييمات العملاء';
  @override
  String get available => 'متاح';
  @override
  String get unavailable => 'غير متاح';
  @override
  String get seats => 'المقاعد';
  @override
  String get gearbox => 'ناقل الحركة';
  @override
  String get energy => 'الوقود';
  @override
  String get clientReviews => 'تقييمات العملاء';
  @override
  String get includedEquipment => 'المعدات المضمنة';
  @override
  String get yourBooking => 'حجزك';
  @override
  String get pickup => 'تاريخ الاستلام';
  @override
  String get returnDate => 'تاريخ الإرجاع';
  @override
  String get serviceFeesIncluded => 'رسوم الخدمة';
  @override
  String get included => 'مشمولة';
  @override
  String get totalToPay => 'المجموع';
  @override
  String get confirm => 'تأكيد';
  @override
  String get share => 'مشاركة';
  @override
  String get shareComingSoon => 'المشاركة قريباً.';
  @override
  String bookingConfirmed(String id, int price) =>
      'تم تأكيد الحجز $id - $price أوقية';
  @override
  String get myBookings => 'حجوزاتي';
  @override
  String get noBookings => 'لا توجد حجوزات حتى الآن.';
  @override
  String get cancel => 'إلغاء';
  @override
  String get bookingCancelled => 'تم إلغاء الحجز.';
  @override
  String get account => 'حساب المستخدم';
  @override
  String get historyComingSoon => 'السجل والحجوزات';
  @override
  String days(int count) => '$count أيام';
  @override
  String perDay(int price) => '$price أوقية/يوم';
  @override
  String verifiedReviews(int count) => '$count تقييم موثق على هذه السيارة';
  @override
  String get language => 'اللغة';
  @override
  String get statusConfirmed => 'مؤكد';
  @override
  String get statusPending => 'قيد الانتظار';
  @override
  String get statusCancelled => 'ملغى';
  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get navHome => 'الرئيسية';
  @override
  String get navFavorites => 'المفضلة';
  @override
  String get navBookings => 'الحجوزات';
  @override
  String get navAdmin => 'الإدارة';
  @override
  String get navProfile => 'الملف';
  @override
  String get myFavorites => 'مفضلاتي';
  @override
  String get administration => 'الإدارة';
  @override
  String get loginToSeeProfile => 'سجّل الدخول لعرض ملفك الشخصي.';
  @override
  String get statsTooltip => 'الإحصائيات';
  @override
  String get syncTooltip => 'مزامنة';
  @override
  String get syncComplete => 'اكتملت المزامنة.';
  @override
  String get showUnavailable => 'إظهار السيارات غير المتاحة';
  @override
  String get pickupZone => 'منطقة الاستلام';
  @override
  String get allZones => 'كل المناطق';

  @override
  String get signUpSubtitle => 'أنشئ حساباً لحجز سيارة.';
  @override
  String get signInSubtitle => 'سجّل الدخول لإدارة حجوزاتك.';
  @override
  String get login => 'تسجيل الدخول';
  @override
  String get signUp => 'التسجيل';
  @override
  String get fullName => 'الاسم الكامل';
  @override
  String get phone => 'الهاتف';
  @override
  String get email => 'البريد الإلكتروني';
  @override
  String get password => 'كلمة المرور';
  @override
  String get showPassword => 'إظهار كلمة المرور';
  @override
  String get hidePassword => 'إخفاء كلمة المرور';
  @override
  String get enterFullName => 'أدخل اسمك الكامل.';
  @override
  String get enterValidName => 'أدخل اسماً صالحاً.';
  @override
  String get enterValidPhone => 'أدخل رقماً صالحاً.';
  @override
  String get enterValidEmail => 'أدخل بريداً إلكترونياً صالحاً.';
  @override
  String get minPasswordLength => '6 أحرف على الأقل.';
  @override
  String get createAccount => 'إنشاء الحساب';
  @override
  String get signInButton => 'تسجيل الدخول';
  @override
  String get demoAccount => 'حساب تجريبي: ahmed@example.com / 123456';
  @override
  String get invalidCredentials => 'بيانات الدخول غير صحيحة.';
  @override
  String get emailAlreadyExists => 'يوجد حساب بهذا البريد الإلكتروني.';

  @override
  String get save => 'حفظ';
  @override
  String get darkMode => 'الوضع الداكن';
  @override
  String get signOut => 'تسجيل الخروج';
  @override
  String get profileTitle => 'الملف الشخصي';
  @override
  String get profileUpdated => 'تم تحديث الملف الشخصي.';

  @override
  String get noFavorites => 'لا توجد مفضلات حتى الآن.';
  @override
  String get favoritesHint =>
      'اضغط على القلب في بطاقة السيارة لحفظها.';

  @override
  String get paymentPending => 'الدفع قيد الانتظار';
  @override
  String get paymentPaid => 'الدفع مؤكد';
  @override
  String get paymentFailed => 'فشل الدفع';
  @override
  String get syncedApi => 'متزامن مع API';
  @override
  String get localOnly => 'محلي فقط';
  @override
  String get receipt => 'الإيصال';
  @override
  String get markComplete => 'إنهاء';
  @override
  String get shareableReceipt => 'إيصال قابل للمشاركة';
  @override
  String get close => 'إغلاق';
  @override
  String get receiptHeader => 'أكريلي - إيصال الحجز';
  @override
  String get receiptReference => 'المرجع';
  @override
  String get receiptVehicle => 'المركبة';
  @override
  String get receiptPeriod => 'الفترة';
  @override
  String get receiptDuration => 'المدة';
  @override
  String get receiptAmount => 'المبلغ';
  @override
  String get receiptPayment => 'الدفع';
  @override
  String get receiptStatus => 'الحالة';
  @override
  String get receiptSync => 'مزامنة API';
  @override
  String get notSynced => 'غير متزامن';

  @override
  String get paying => 'جاري الدفع...';
  @override
  String get shareReceiptAfterBooking =>
      'الإيصال القابل للمشاركة متاح بعد الحجز.';
  @override
  String get bankiliPayment => 'الدفع عبر Bankili';
  @override
  String get bankili => 'Bankili';
  @override
  String get apiValidation => 'التحقق عبر API';
  @override
  String amountToPay(int amount) => 'المبلغ المطلوب: $amount أوقية';
  @override
  String get bankiliNumber => 'رقم Bankili';
  @override
  String get payAndBook => 'الدفع والحجز';
  @override
  String get invalidBankiliNumber => 'رقم Bankili غير صالح.';
  @override
  String get bankiliPaymentSuccess => 'تم الدفع عبر Bankili بنجاح.';
  @override
  String priceTimesDays(int pricePerDay, int days) =>
      '$pricePerDay أوقية x $days ي';

  @override
  String get car => 'سيارة';
  @override
  String get addCar => 'إضافة سيارة';
  @override
  String get choosePhoto => 'اختيار صورة';
  @override
  String get photoUrlOptional => 'رابط الصورة (اختياري)';
  @override
  String get brand => 'الماركة';
  @override
  String get model => 'الطراز';
  @override
  String get location => 'الموقع';
  @override
  String get pricePerDayLabel => 'السعر أوقية/يوم';
  @override
  String get category => 'الفئة';
  @override
  String get invalidPrice => 'سعر غير صالح.';
  @override
  String get requiredField => 'حقل مطلوب.';
  @override
  String get add => 'إضافة';
  @override
  String get photoPreview => 'معاينة الصورة';

  @override
  String get statistics => 'الإحصائيات';
  @override
  String get cars => 'السيارات';
  @override
  String availableCount(int count) => '$count متاحة';
  @override
  String get bookingsLabel => 'الحجوزات';
  @override
  String confirmedCount(int count) => '$count مؤكدة';
  @override
  String get completedLabel => 'المكتملة';
  @override
  String get completedDetail => 'إيجارات منتهية';
  @override
  String get cancelledLabel => 'الملغاة';
  @override
  String get cancelledDetail => 'السجل محفوظ';
  @override
  String get revenue => 'الإيرادات';
  @override
  String get revenueDetail => 'أوقية مدفوعة';
  @override
  String get synchronization => 'المزامنة';
  @override
  String get apiBookings => 'حجوزات API';

  @override
  String reminderMessage(
    String brand,
    String name,
    int day,
    int month,
    int year,
  ) =>
      'تذكير: $brand $name في $day/$month/$year.';
}
