// import 'dart:ui';

// import 'package:get/get.dart';

// class LanguagesManager extends Translations {
//   @override
//   Map<String, Map<String, String>> get keys => {'en_US': enUS, 'sa_AR': saAR};
//   void changeLanguage(String langCode, String countryCode) {
//     final locale = Locale(langCode, countryCode);
//     Get.updateLocale(locale); // Forces immediate state update
//   }
// }

// class LanguageController extends GetxController {
//   @override
//   void onInit() {
//     super.onInit();
//     _loadSavedLanguage();
//   }

//   void _loadSavedLanguage() async {
//     final index = await UserSimplePreferences.getLanguageIndex() ?? 0;
//     onLanguageChanged(index == 0 ? 'en' : 'sa', index);
//   }

//   RxInt currentIndex = RxInt(0);
//   RxBool isEnglish = true.obs;

//   void onLanguageChanged(String lang, int index) {
//     currentIndex.value = index;
//     final localeMap = {
//       0: const Locale('en', 'US'),
//       1: const Locale('sa', 'AR'),
//     };

//     if (localeMap.containsKey(index)) {
//       Get.updateLocale(localeMap[index]!);
//     }

//     isEnglish.value = currentIndex.value == 0;
//   }

//   String getCurrentLocale() {
//     final localeMap = {
//       0: 'en', // English
//       1: 'sa', // Arabic
//     };
//     return localeMap[currentIndex.value] ?? 'en';
//   }

//   void changeLanguage(String s) {}
// }

// class Localization extends Translations {
//   static Locale currentLocale = const Locale('en', 'US');
//   static Locale currentLocale2 = const Locale('sa', 'AR');

//   final List<String> languages = ['English', 'Arabic'];

//   final List<Locale> locales = [
//     const Locale('en', 'US'),
//     const Locale('sa', 'AR'),
//   ];

//   void selectedLocale(String lang) {
//     final locale = _getLocaleFromLanguage(lang);
//     currentLocale = locale;
//     Get.updateLocale(currentLocale);
//   }

//   Locale _getLocaleFromLanguage(String lang) {
//     for (int i = 0; i < languages.length; i++) {
//       if (lang == languages[i]) {
//         return locales[i];
//       }
//     }
//     return Get.locale!;
//   }

//   @override
//   Map<String, Map<String, String>> get keys => {'en_US': enUS, 'sa_AR': saAR};
// }
