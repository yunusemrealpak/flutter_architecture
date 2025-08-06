import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppLocalizations {
  static const List<Locale> supportedLocales = [
    Locale('en'),
    Locale('tr'),
  ];

  static const Locale defaultLocale = Locale('en');
  static const Locale fallbackLocale = Locale('en');

  static const String translationsPath = 'assets/translations';

  static String tr(String key, {List<String>? args, Map<String, String>? namedArgs}) {
    return key.tr(args: args, namedArgs: namedArgs);
  }

  static String plural(String key, int count, {List<String>? args, Map<String, String>? namedArgs}) {
    return key.plural(count, args: args, namedArgs: namedArgs);
  }

  static Future<void> changeLocale(BuildContext context, Locale locale) async {
    await context.setLocale(locale);
  }

  static Locale getCurrentLocale(BuildContext context) {
    return context.locale;
  }

  static bool isCurrentLocale(BuildContext context, Locale locale) {
    return context.locale == locale;
  }

  // App strings
  static String get appTitle => 'app.title'.tr();
  static String get appVersion => 'app.version'.tr();

  // Common strings
  static String get ok => 'common.ok'.tr();
  static String get cancel => 'common.cancel'.tr();
  static String get yes => 'common.yes'.tr();
  static String get no => 'common.no'.tr();
  static String get save => 'common.save'.tr();
  static String get delete => 'common.delete'.tr();
  static String get edit => 'common.edit'.tr();
  static String get add => 'common.add'.tr();
  static String get search => 'common.search'.tr();
  static String get loading => 'common.loading'.tr();
  static String get retry => 'common.retry'.tr();
  static String get refresh => 'common.refresh'.tr();
  static String get close => 'common.close'.tr();
  static String get back => 'common.back'.tr();
  static String get next => 'common.next'.tr();
  static String get previous => 'common.previous'.tr();
  static String get done => 'common.done'.tr();
  static String get submit => 'common.submit'.tr();

  // Error strings
  static String get errorGeneral => 'errors.general'.tr();
  static String get errorNetwork => 'errors.network'.tr();
  static String get errorServer => 'errors.server'.tr();
  static String get errorCache => 'errors.cache'.tr();
  static String get errorValidation => 'errors.validation'.tr();
  static String get errorUnknown => 'errors.unknown'.tr();
  static String get errorNoInternet => 'errors.no_internet'.tr();
  static String get errorTimeout => 'errors.timeout'.tr();
  static String get errorUnauthorized => 'errors.unauthorized'.tr();
  static String get errorForbidden => 'errors.forbidden'.tr();
  static String get errorNotFound => 'errors.not_found'.tr();

  // Validation strings
  static String get validationRequired => 'validation.required'.tr();
  static String get validationInvalidEmail => 'validation.invalid_email'.tr();
  static String get validationInvalidPhone => 'validation.invalid_phone'.tr();
  static String get validationPasswordTooShort => 'validation.password_too_short'.tr();
  static String get validationPasswordsNotMatch => 'validation.passwords_not_match'.tr();
  
  static String validationMinLength(int min) => 
      'validation.min_length'.tr(namedArgs: {'min': min.toString()});
  
  static String validationMaxLength(int max) => 
      'validation.max_length'.tr(namedArgs: {'max': max.toString()});
}