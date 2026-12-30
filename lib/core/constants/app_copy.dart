import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:sehat_sahulat/core/enums/app_language.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

abstract final class AppCopy {
  static const _translations = <AppLanguage, Map<String, String>>{
    AppLanguage.english: {
      'skip': 'Skip',
      'next': 'Next',
      'start': 'Get started',
      'welcome': 'Welcome to SehatSahulat',
      'phone_prompt': 'Enter your mobile number. We will send a 4-digit code.',
      'send_code': 'Send code',
      'guest': 'Continue as guest',
      'no_storage': 'No data stored on server',
      'home_title': 'Right Hospital. Right Queue. First Time.',
      'home_subtitle': 'Find your department and OPD time at LRH, KTH and HMC.',
      'share_symptoms': 'Share your slip or symptoms',
      'referral_photo': 'Prescription or Referral Slip Photo',
      'voice_note': 'Voice Note (Urdu, Pashto or English)',
    },
    AppLanguage.urdu: {
      'skip': 'چھوڑیں',
      'next': 'آگے',
      'start': 'شروع کریں',
      'welcome': 'صحت سہولت میں خوش آمدید',
      'phone_prompt': 'اپنا موبائل نمبر لکھیں۔ ہم 4 ہندسوں کا کوڈ بھیجیں گے۔',
      'send_code': 'کوڈ بھیجیں',
      'guest': 'مہمان کے طور پر جاری رکھیں',
      'no_storage': 'سرور پر کوئی ڈیٹا محفوظ نہیں',
      'home_title': 'صحیح ہسپتال۔ صحیح قطار۔ پہلی بار۔',
      'home_subtitle':
          'LRH، KTH اور HMC میں اپنا شعبہ اور او پی ڈی کا وقت معلوم کریں۔',
      'share_symptoms': 'اپنی پرچی یا علامات بتائیں',
      'referral_photo': 'ڈاکٹر کی پرچی یا ریفرل سلپ کی تصویر',
      'voice_note': 'آواز میں بتائیں (اردو، پشتو یا انگریزی)',
    },
    AppLanguage.pashto: {
      'skip': 'پریښودل',
      'next': 'بل',
      'start': 'پیل کړئ',
      'welcome': 'صحت سهولت ته ښه راغلاست',
      'phone_prompt': 'خپل موبایل نمبر ولیکئ. موږ به ۴ عددي کوډ ولیږو.',
      'send_code': 'کوډ ولیږئ',
      'guest': 'د میلمه په توګه دوام ورکړئ',
      'no_storage': 'په سرور کې هیڅ معلومات نه خوندي کیږي',
      'home_title': 'سم روغتون. سم کتار. په لومړي ځل.',
      'home_subtitle': 'په LRH، KTH او HMC کې خپله څانګه او د OPD وخت ومومئ.',
      'share_symptoms': 'خپله نسخه یا نښې شریکې کړئ',
      'referral_photo': 'د ډاکټر نسخه یا ریفرل پاڼې عکس',
      'voice_note': 'غږیز یادښت (اردو، پښتو یا انګلیسي)',
    },
  };

  static String text(BuildContext context, String key) {
    final language = context.watch<GuidanceProvider>().language;
    return _translations[language]?[key] ??
        _translations[AppLanguage.english]?[key] ??
        key;
  }

  static TextDirection direction(AppLanguage language) =>
      language == AppLanguage.english ? TextDirection.ltr : TextDirection.rtl;
}
