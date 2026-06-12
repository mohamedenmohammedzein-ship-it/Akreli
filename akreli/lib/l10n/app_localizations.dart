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
}
