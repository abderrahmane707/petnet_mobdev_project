// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get welcome_title => 'مرحباً بكم في PetNet';

  @override
  String get welcome_subtitle => 'اختر لغتك المفضلة';

  @override
  String get welcome_lang_en_caption => 'الإنجليزية · من اليسار لليمين';

  @override
  String get welcome_lang_ar_caption => 'العربية · من اليمين لليسار';

  @override
  String get welcome_lang_fr_caption => 'الفرنسية · من اليسار لليمين';

  @override
  String get welcome_slide1_title => 'منزل ينتظر';

  @override
  String get welcome_slide1_subtitle =>
      'اكتشف حيوانات أليفة بالقرب منك، مستعدة لفرصة ثانية.';

  @override
  String get welcome_slide2_title => 'كل طلب مهم';

  @override
  String get welcome_slide2_subtitle =>
      'أرسل رسالة لطيفة وتعرّف عليها بطريقة آمنة وبسيطة.';

  @override
  String get welcome_slide3_title => 'مجتمع متضامن';

  @override
  String get welcome_slide3_subtitle =>
      'ملاجئ وأطباء بيطريون ومحبو الحيوانات عبر الجزائر، معاً.';

  @override
  String get welcome_get_started => 'ابدأ الآن';

  @override
  String get login_title => 'مرحباً بعودتك';

  @override
  String get login_subtitle => 'قد يكون صديقك الجديد في انتظارك.';

  @override
  String get login_email_label => 'البريد الإلكتروني';

  @override
  String get login_email_hint => 'hello@example.com';

  @override
  String get login_email_required => 'أدخل بريدك الإلكتروني';

  @override
  String get login_email_invalid => 'أدخل بريداً إلكترونياً صالحاً';

  @override
  String get login_password_label => 'كلمة المرور';

  @override
  String get login_password_hint => 'كلمة مرورك';

  @override
  String get login_password_required => 'أدخل كلمة المرور';

  @override
  String get login_forgot_password => 'هل نسيت كلمة المرور؟';

  @override
  String get login_password_reset_feature => 'إعادة تعيين كلمة المرور';

  @override
  String get login_sign_in_button => 'تسجيل الدخول';

  @override
  String get login_new_to_petnet => 'جديد في PetNet؟';

  @override
  String get login_create_account_link => 'إنشاء حساب';

  @override
  String get login_fix_fields => 'يرجى تصحيح الحقول المحددة';

  @override
  String get signup_title => 'إنشاء حساب';

  @override
  String get signup_subtitle => 'انضم إلى مجتمع الرفق بالحيوان في الجزائر.';

  @override
  String get signup_name_label => 'الاسم الكامل';

  @override
  String get signup_name_hint => 'اسمك';

  @override
  String get signup_name_required => 'أدخل اسمك الكامل';

  @override
  String get signup_email_label => 'البريد الإلكتروني';

  @override
  String get signup_email_hint => 'hello@example.com';

  @override
  String get signup_email_required => 'أدخل بريدك الإلكتروني';

  @override
  String get signup_email_invalid => 'أدخل بريداً إلكترونياً صالحاً';

  @override
  String get signup_password_label => 'كلمة المرور';

  @override
  String get signup_password_hint => '8 أحرف على الأقل';

  @override
  String get signup_password_required => 'أدخل كلمة المرور';

  @override
  String get signup_password_min_length => 'استخدم 8 أحرف على الأقل';

  @override
  String get signup_wilaya_label => 'الولاية';

  @override
  String get signup_wilaya_hint => 'اختر ولايتك';

  @override
  String get signup_wilaya_picker_title => 'اختر ولايتك';

  @override
  String get signup_wilaya_required => 'اختر ولايتك';

  @override
  String get signup_joining_as => 'أنضم بصفتي';

  @override
  String get signup_role_adopter_title => 'متبنٍّ';

  @override
  String get signup_role_adopter_desc => 'أريد تبنّي أو رعاية حيوان مؤقتاً.';

  @override
  String get signup_role_adopter_tag => 'تصفّح، قدّم طلباً، احفظ.';

  @override
  String get signup_role_owner_title => 'مالك';

  @override
  String get signup_role_owner_desc => 'أحتاج لإيجاد عائلة جديدة لحيواني.';

  @override
  String get signup_role_owner_tag => 'حتى 5 حيوانات مجاناً.';

  @override
  String get signup_role_shelter_title => 'ملجأ / منقذ';

  @override
  String get signup_role_shelter_desc => 'أدير ملجأ أو جمعية إنقاذ.';

  @override
  String get signup_role_shelter_tag => 'حيوانان مجاناً، اشترك لـ 3 أو أكثر.';

  @override
  String get signup_create_button => 'إنشاء حساب';

  @override
  String get signup_already_account => 'هل لديك حساب بالفعل؟';

  @override
  String get signup_sign_in_link => 'تسجيل الدخول';

  @override
  String get signup_fix_fields => 'يرجى تصحيح الحقول المحددة';

  @override
  String get home_welcome_default => 'مرحباً بكم في PetNet';

  @override
  String home_welcome_name(String name) {
    return 'مرحباً، $name';
  }

  @override
  String get home_search_hint => 'ابحث عن حيوانات، ملاجئ، بيطريين';

  @override
  String get home_chip_all => 'الكل';

  @override
  String get home_chip_dogs => 'كلاب';

  @override
  String get home_chip_cats => 'قطط';

  @override
  String get home_chip_birds => 'طيور';

  @override
  String get home_chip_other => 'أخرى';

  @override
  String get home_urgent_title => 'حيوانات بحاجة للمساعدة';

  @override
  String get home_urgent_empty => 'لا توجد حيوانات مستعجلة في هذه الفئة.';

  @override
  String get home_nearby_title => 'بالقرب منك';

  @override
  String get home_nearby_empty => 'لا توجد حيوانات بالقرب منك في هذه الفئة.';

  @override
  String get home_see_all => 'عرض الكل';

  @override
  String get home_retry_button => 'حاول مجدداً';

  @override
  String get home_error_load => 'تعذّر تحميل الحيوانات.';

  @override
  String get nav_home => 'الرئيسية';

  @override
  String get nav_search => 'بحث';

  @override
  String get nav_saved => 'المحفوظات';

  @override
  String get nav_post => 'نشر';

  @override
  String get nav_requests => 'الطلبات';

  @override
  String get nav_profile => 'حسابي';

  @override
  String get search_title => 'بحث';

  @override
  String get search_hint => 'ابحث بالاسم أو السلالة';

  @override
  String get search_eyebrow => 'صديق ينتظرك';

  @override
  String get search_result_one => 'تم العثور على حيوان واحد';

  @override
  String search_results_many(int count) {
    return 'تم العثور على $count حيوانات';
  }

  @override
  String get search_sort_nearest => 'الأقرب';

  @override
  String get search_sort_farthest => 'الأبعد';

  @override
  String get search_sort_name => 'الاسم (أ-ي)';

  @override
  String get search_empty_title => 'لا توجد حيوانات مطابقة لبحثك';

  @override
  String get search_empty_subtitle => 'جرّب تعديل الفلاتر أو كلمة البحث.';

  @override
  String get search_clear_filters => 'مسح جميع الفلاتر';

  @override
  String get search_retry => 'حاول مجدداً';

  @override
  String get filters_title => 'الفلاتر';

  @override
  String get filters_reset_all => 'إعادة تعيين';

  @override
  String get filters_search_hint => 'ابحث بالاسم أو السلالة';

  @override
  String get filters_tab_animals => 'الحيوانات';

  @override
  String get filters_tab_organizations => 'المؤسسات';

  @override
  String get filters_species_title => 'النوع';

  @override
  String get filters_species_all => 'الكل';

  @override
  String get filters_species_dogs => 'كلاب';

  @override
  String get filters_species_cats => 'قطط';

  @override
  String get filters_species_birds => 'طيور';

  @override
  String get filters_species_rabbits => 'أرانب';

  @override
  String get filters_species_other => 'أخرى';

  @override
  String get filters_age_title => 'العمر';

  @override
  String get filters_age_baby => 'صغير · أقل من 6 أشهر';

  @override
  String get filters_age_young => 'شاب';

  @override
  String get filters_age_adult => 'بالغ';

  @override
  String get filters_age_senior => 'كبير السن';

  @override
  String get filters_age_range_label => 'النطاق المختار';

  @override
  String filters_age_range_value(int min, int max) {
    return '$min - $max سنوات';
  }

  @override
  String get filters_age_max_label => '15 سنة';

  @override
  String get filters_sex_title => 'الجنس';

  @override
  String get filters_sex_any => 'الكل';

  @override
  String get filters_sex_male => 'ذكر';

  @override
  String get filters_sex_female => 'أنثى';

  @override
  String get filters_size_title => 'الحجم';

  @override
  String get filters_size_any => 'الكل';

  @override
  String get filters_size_small => 'صغير';

  @override
  String get filters_size_medium => 'متوسط';

  @override
  String get filters_size_large => 'كبير';

  @override
  String get filters_reset => 'إعادة ضبط';

  @override
  String get filters_show_one_result => 'عرض نتيجة واحدة';

  @override
  String filters_show_results(int count) {
    return 'عرض $count نتائج';
  }

  @override
  String get details_share => 'مشاركة';

  @override
  String get details_health => 'الصحة';

  @override
  String get details_temperament => 'الطبع';

  @override
  String get details_story_her => 'قصتها';

  @override
  String get details_story_his => 'قصته';

  @override
  String get details_story_their => 'قصته';

  @override
  String get details_send_request => 'إرسال طلب';

  @override
  String get saved_title => 'الحيوانات المحفوظة';

  @override
  String get saved_retry => 'حاول مجدداً';

  @override
  String get saved_empty_title => 'لا توجد حيوانات محفوظة بعد';

  @override
  String get saved_empty_subtitle => 'اضغط على القلب لحفظ الحيوان هنا.';

  @override
  String get directory_title => 'دليل المجتمع';

  @override
  String get directory_search_hint => 'ابحث عن مؤسسة...';

  @override
  String get directory_tab_shelters => 'ملاجئ';

  @override
  String get directory_tab_vets => 'بيطريون';

  @override
  String get directory_tab_pet_stores => 'متاجر';

  @override
  String get directory_empty => 'لا توجد مؤسسات مطابقة لبحثك.';

  @override
  String get directory_trusted_title => 'شركاء موثوقون في المجتمع';

  @override
  String get directory_trusted_subtitle =>
      'تتم مراجعة الملفات المهنية من قِبل PetNet.';

  @override
  String get directory_verified => 'موثّق';
}
