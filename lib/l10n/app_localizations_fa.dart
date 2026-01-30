// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get postalId => 'بارکد پستی';

  @override
  String get inquiry => 'استعلام';

  @override
  String get enterPostalId => 'لطفا بارکد پستی را وارد کنید';

  @override
  String get postalId24 => 'بارکد پستی باید ۲۴ رقمی باشد';

  @override
  String get fromClipboard => 'از کلیپ بورد';

  @override
  String get noName => 'بدون نام';

  @override
  String get boxContent => 'محتویات بسته';

  @override
  String get serviceType => 'نوع سرویس';

  @override
  String get origin => 'مبدا';

  @override
  String get originPostOffice => 'دفتر پستی مبدا';

  @override
  String get destination => 'مقصد';

  @override
  String get senderName => 'نام فرستنده';

  @override
  String get receiverName => 'نام گیرنده';

  @override
  String get weight => 'وزن';

  @override
  String get price => 'هزینه پستی';

  @override
  String get moreInfo => 'اطلاعات بیشتر';

  @override
  String get back => 'برگشت';

  @override
  String get trackingPostalGoods => 'رهگیری مرسوله‌های پستی';

  @override
  String get recentTracking => 'استعلام‌های اخیر';

  @override
  String get errorOccurred => 'متاسفانه خطایی رخ داده!';

  @override
  String get designedWithLove => 'Designed with love.';

  @override
  String get connectIranianIP => 'اتصال با ip ایران';

  @override
  String get ipDescription =>
      'لطفا برای اینکه سامانه پست درست کار کند VPN خود را خاموش کنید :)';

  @override
  String get turnedOff => 'خاموش کردم';

  @override
  String get deleteTrackingNumber => 'حذف کد رهگیری';

  @override
  String get loading => 'در حال بارگذاری...';

  @override
  String get thisTrackingNumber => 'ای کد رهگیری';

  @override
  String confirmDelete(String name) {
    return 'آیا مطمئنی که میخوای $name رو حذف کنی؟';
  }

  @override
  String get copyTrackingNumber => 'کپی کد رهگیری';

  @override
  String get editName => 'ویرایش نام';

  @override
  String get copy => 'کپی';

  @override
  String get copied => 'کپی شد';

  @override
  String get shouldEnterAName => 'لطفا یک نام برای مرسوله خود انتخاب کنید.';

  @override
  String get packageName => 'نام مرسوله';

  @override
  String get delete => 'حذف';

  @override
  String get save => 'ذخیره';

  @override
  String get yes => 'آره';

  @override
  String get no => 'نه';

  @override
  String get settings => 'تنظیمات';
}
