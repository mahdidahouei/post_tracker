import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_fa.dart';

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
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  static const List<Locale> supportedLocales = <Locale>[Locale('fa')];

  /// No description provided for @postalId.
  ///
  /// In fa, this message translates to:
  /// **'بارکد پستی'**
  String get postalId;

  /// No description provided for @inquiry.
  ///
  /// In fa, this message translates to:
  /// **'استعلام'**
  String get inquiry;

  /// No description provided for @enterPostalId.
  ///
  /// In fa, this message translates to:
  /// **'لطفا بارکد پستی را وارد کنید'**
  String get enterPostalId;

  /// No description provided for @postalId24.
  ///
  /// In fa, this message translates to:
  /// **'بارکد پستی باید ۲۴ رقمی باشد'**
  String get postalId24;

  /// No description provided for @fromClipboard.
  ///
  /// In fa, this message translates to:
  /// **'از کلیپ بورد'**
  String get fromClipboard;

  /// No description provided for @noName.
  ///
  /// In fa, this message translates to:
  /// **'بدون نام'**
  String get noName;

  /// No description provided for @boxContent.
  ///
  /// In fa, this message translates to:
  /// **'محتویات بسته'**
  String get boxContent;

  /// No description provided for @serviceType.
  ///
  /// In fa, this message translates to:
  /// **'نوع سرویس'**
  String get serviceType;

  /// No description provided for @origin.
  ///
  /// In fa, this message translates to:
  /// **'مبدا'**
  String get origin;

  /// No description provided for @originPostOffice.
  ///
  /// In fa, this message translates to:
  /// **'دفتر پستی مبدا'**
  String get originPostOffice;

  /// No description provided for @destination.
  ///
  /// In fa, this message translates to:
  /// **'مقصد'**
  String get destination;

  /// No description provided for @senderName.
  ///
  /// In fa, this message translates to:
  /// **'نام فرستنده'**
  String get senderName;

  /// No description provided for @receiverName.
  ///
  /// In fa, this message translates to:
  /// **'نام گیرنده'**
  String get receiverName;

  /// No description provided for @weight.
  ///
  /// In fa, this message translates to:
  /// **'وزن'**
  String get weight;

  /// No description provided for @price.
  ///
  /// In fa, this message translates to:
  /// **'هزینه پستی'**
  String get price;

  /// No description provided for @moreInfo.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات بیشتر'**
  String get moreInfo;

  /// No description provided for @back.
  ///
  /// In fa, this message translates to:
  /// **'برگشت'**
  String get back;

  /// No description provided for @trackingPostalGoods.
  ///
  /// In fa, this message translates to:
  /// **'رهگیری مرسوله‌های پستی'**
  String get trackingPostalGoods;

  /// No description provided for @recentTracking.
  ///
  /// In fa, this message translates to:
  /// **'استعلام‌های اخیر'**
  String get recentTracking;

  /// No description provided for @errorOccurred.
  ///
  /// In fa, this message translates to:
  /// **'متاسفانه خطایی رخ داده!'**
  String get errorOccurred;

  /// No description provided for @designedWithLove.
  ///
  /// In fa, this message translates to:
  /// **'Designed with love.'**
  String get designedWithLove;

  /// No description provided for @connectIranianIP.
  ///
  /// In fa, this message translates to:
  /// **'اتصال با ip ایران'**
  String get connectIranianIP;

  /// No description provided for @ipDescription.
  ///
  /// In fa, this message translates to:
  /// **'لطفا برای اینکه سامانه پست درست کار کند VPN خود را خاموش کنید :)'**
  String get ipDescription;

  /// No description provided for @turnedOff.
  ///
  /// In fa, this message translates to:
  /// **'خاموش کردم'**
  String get turnedOff;

  /// No description provided for @deleteTrackingNumber.
  ///
  /// In fa, this message translates to:
  /// **'حذف کد رهگیری'**
  String get deleteTrackingNumber;

  /// No description provided for @loading.
  ///
  /// In fa, this message translates to:
  /// **'در حال بارگذاری...'**
  String get loading;

  /// No description provided for @thisTrackingNumber.
  ///
  /// In fa, this message translates to:
  /// **'ای کد رهگیری'**
  String get thisTrackingNumber;

  /// No description provided for @confirmDelete.
  ///
  /// In fa, this message translates to:
  /// **'آیا مطمئنی که میخوای {name} رو حذف کنی؟'**
  String confirmDelete(String name);

  /// No description provided for @copyTrackingNumber.
  ///
  /// In fa, this message translates to:
  /// **'کپی کد رهگیری'**
  String get copyTrackingNumber;

  /// No description provided for @editName.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش نام'**
  String get editName;

  /// No description provided for @copy.
  ///
  /// In fa, this message translates to:
  /// **'کپی'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In fa, this message translates to:
  /// **'کپی شد'**
  String get copied;

  /// No description provided for @shouldEnterAName.
  ///
  /// In fa, this message translates to:
  /// **'لطفا یک نام برای مرسوله خود انتخاب کنید.'**
  String get shouldEnterAName;

  /// No description provided for @packageName.
  ///
  /// In fa, this message translates to:
  /// **'نام مرسوله'**
  String get packageName;

  /// No description provided for @delete.
  ///
  /// In fa, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @save.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره'**
  String get save;

  /// No description provided for @yes.
  ///
  /// In fa, this message translates to:
  /// **'آره'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In fa, this message translates to:
  /// **'نه'**
  String get no;

  /// No description provided for @settings.
  ///
  /// In fa, this message translates to:
  /// **'تنظیمات'**
  String get settings;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'fa':
      return AppLocalizationsFa();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
