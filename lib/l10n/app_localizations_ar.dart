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

  @override
  String get profile_title => 'ملفي الشخصي';

  @override
  String get profile_load_error => 'تعذّر تحميل الملف الشخصي';

  @override
  String get profile_retry => 'إعادة المحاولة';

  @override
  String get profile_try_again => 'حاول مجدداً';

  @override
  String get profile_edit_button => 'تعديل الملف الشخصي';

  @override
  String get profile_edit_my_button => 'تعديل ملفي الشخصي';

  @override
  String get profile_role_adopter => 'محبّ للحيوانات';

  @override
  String get profile_role_owner => 'مالك حيوان';

  @override
  String get profile_role_shelter => 'ملجأ موثّق';

  @override
  String get profile_tab_saved => 'الحيوانات المحفوظة';

  @override
  String get profile_tab_requests => 'طلباتي';

  @override
  String get profile_recent_requests => 'الطلبات الأخيرة';

  @override
  String get profile_saved_empty_title => 'لا توجد حيوانات محفوظة بعد';

  @override
  String get profile_saved_empty_subtitle => 'اضغط على القلب لحفظ الحيوان هنا.';

  @override
  String get profile_my_animals_title => 'حيواناتي';

  @override
  String get profile_animals_posted => 'الحيوانات المنشورة';

  @override
  String profile_limit_reached(int limit) {
    return 'لقد وصلت إلى الحد الأقصى وهو $limit حيوانات';
  }

  @override
  String get profile_remaining_one => 'يمكنك نشر حيوان واحد إضافي';

  @override
  String profile_remaining_many(int count) {
    return 'يمكنك نشر $count حيوانات إضافية';
  }

  @override
  String get profile_my_animals_error => 'تعذّر تحميل حيواناتك';

  @override
  String get profile_my_animals_empty => 'لم تقم بنشر أي حيوان بعد.';

  @override
  String get profile_post_animal => 'نشر حيوان';

  @override
  String profile_delete_title(String name) {
    return 'حذف $name؟';
  }

  @override
  String get profile_delete_message =>
      'سيتم إزالة هذا الإعلان للجميع. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get profile_delete_confirm => 'حذف';

  @override
  String get profile_animal_details_error => 'تعذّر تحميل تفاصيل الحيوان.';

  @override
  String get profile_no_description => 'لم يُضف وصف بعد.';

  @override
  String get profile_contact_shelter => 'تواصل مع الملجأ';

  @override
  String get profile_stat_animals => 'حيوانات';

  @override
  String get profile_stat_adopted => 'تم تبنّيها';

  @override
  String get profile_stat_available => 'متاحة';

  @override
  String get profile_our_animals => 'حيواناتنا';

  @override
  String get profile_shelter_dashboard => 'لوحة تحكم الملجأ';

  @override
  String get profile_about_us => 'من نحن';

  @override
  String get edit_profile_title => 'تعديل الملف الشخصي';

  @override
  String get edit_profile_no_user => 'لم يتم العثور على مستخدم';

  @override
  String get edit_profile_change_photo => 'تغيير الصورة';

  @override
  String get edit_profile_name_label => 'الاسم الكامل';

  @override
  String get edit_profile_name_hint => 'أدخل اسمك';

  @override
  String get edit_profile_email_label => 'البريد الإلكتروني';

  @override
  String get edit_profile_email_hint => 'أدخل بريدك الإلكتروني';

  @override
  String get edit_profile_phone_label => 'رقم الهاتف';

  @override
  String get edit_profile_phone_hint => 'أدخل رقم هاتفك';

  @override
  String get edit_profile_location_label => 'الموقع';

  @override
  String get edit_profile_location_hint => 'أدخل موقعك';

  @override
  String get edit_profile_org_section => 'تفاصيل المؤسسة';

  @override
  String get edit_profile_org_name_label => 'اسم المؤسسة';

  @override
  String get edit_profile_org_name_hint => 'أدخل اسم المؤسسة';

  @override
  String get edit_profile_desc_label => 'الوصف';

  @override
  String get edit_profile_desc_hint => 'أخبرنا عن مؤسستك';

  @override
  String get edit_profile_save => 'حفظ التغييرات';

  @override
  String get edit_profile_cancel => 'إلغاء';

  @override
  String get settings_title => 'الإعدادات';

  @override
  String get settings_choose_language => 'اختر لغتك';

  @override
  String get settings_language_error => 'تعذّر تغيير اللغة';

  @override
  String get settings_section_preferences => 'التفضيلات';

  @override
  String get settings_language => 'اللغة';

  @override
  String get settings_notifications => 'الإشعارات';

  @override
  String get settings_push => 'الإشعارات الفورية';

  @override
  String get settings_previews => 'معاينة الرسائل';

  @override
  String get settings_section_support => 'الدعم والشؤون القانونية';

  @override
  String get settings_privacy => 'الخصوصية';

  @override
  String get settings_help => 'مركز المساعدة';

  @override
  String get settings_about => 'حول PetNet';

  @override
  String get settings_section_account => 'الحساب';

  @override
  String get settings_logout => 'تسجيل الخروج';

  @override
  String get settings_logout_confirm_msg =>
      'هل أنت متأكد من رغبتك في تسجيل الخروج؟';

  @override
  String get settings_delete_account => 'حذف الحساب';

  @override
  String get help_title_help => 'مركز المساعدة';

  @override
  String get help_title_privacy => 'الخصوصية';

  @override
  String get help_title_about => 'حول PetNet';

  @override
  String get help_faq_heading => 'الأسئلة الشائعة';

  @override
  String get help_faq1_q => 'كيف تتم عملية التبني؟';

  @override
  String get help_faq1_a =>
      'أرسل طلباً لطيفاً من ملف الحيوان. سيتواصل معك صاحب الإعلان لترتيب لقاء آمن والخطوات التالية.';

  @override
  String get help_faq2_q => 'هل المؤسسات موثّقة؟';

  @override
  String get help_faq2_a =>
      'تتم مراجعة الملاجئ والأطباء البيطريين من قِبل PetNet قبل حصولهم على شارة التوثيق.';

  @override
  String get help_faq3_q => 'كيف يمكنني الإبلاغ عن إعلان؟';

  @override
  String get help_privacy_heading => 'الخصوصية ببساطة';

  @override
  String get help_privacy_card_title => 'ثقتك تهمنا.';

  @override
  String get help_privacy_card_body =>
      'نجمع فقط ما يحتاجه PetNet لربط الحيوانات بمنازل آمنة. لا تُباع بيانات الاتصال الخاصة بك أبداً، وتبقى العناوين الدقيقة خاصة حتى تختار مشاركتها.';

  @override
  String get help_legal_terms => 'شروط الاستخدام';

  @override
  String get help_legal_policy => 'سياسة الخصوصية الكاملة';

  @override
  String get help_legal_contact => 'تواصل مع PetNet';

  @override
  String get help_about_tagline =>
      'شبكة أكثر رحمة لحيوانات الجزائر ومن يهتمون بها.';

  @override
  String get help_about_mission_title => 'مهمتنا';

  @override
  String get help_about_mission_body =>
      'يربط PetNet الملاجئ والمالكين والمتبنين عبر الجزائر، ليجد كل حيوان منزلاً آمناً ومحباً.';

  @override
  String get help_about_version => 'الإصدار';

  @override
  String get post_title => 'نشر حيوان';

  @override
  String get post_save_draft => 'حفظ المسودة';

  @override
  String get post_subtitle => 'ساعد العائلة المناسبة على التعرّف عليه.';

  @override
  String post_quota_used(int used, int limit) {
    return 'تم استخدام $used من $limit';
  }

  @override
  String get post_gallery_error => 'تعذّر فتح معرض الصور';

  @override
  String get post_fix_fields => 'يرجى تصحيح الحقول المحددة';

  @override
  String get post_photo_required => 'أضف صورة واحدة على الأقل';

  @override
  String get post_add_photos => 'إضافة صور';

  @override
  String post_up_to_photos(int max) {
    return 'حتى $max صور';
  }

  @override
  String get post_name_label => 'اسم الحيوان';

  @override
  String get post_name_hint => 'مثال: رامي';

  @override
  String get post_name_required => 'أدخل اسم الحيوان';

  @override
  String get post_species_label => 'النوع';

  @override
  String get post_species_cat => 'قط';

  @override
  String get post_species_dog => 'كلب';

  @override
  String get post_species_bird => 'طائر';

  @override
  String get post_species_rabbit => 'أرنب';

  @override
  String get post_species_other => 'أخرى';

  @override
  String get post_age_label => 'العمر';

  @override
  String get post_age_hint => 'مثال: 2 years';

  @override
  String get post_age_required => 'أدخل العمر';

  @override
  String get post_age_invalid => 'استخدم صيغة مثل \"2 years\" أو \"8 months\"';

  @override
  String get post_sex_label => 'الجنس';

  @override
  String get post_sex_male => 'ذكر';

  @override
  String get post_sex_female => 'أنثى';

  @override
  String get post_sex_unknown => 'غير معروف';

  @override
  String get post_size_label => 'الحجم';

  @override
  String get post_size_small => 'صغير';

  @override
  String get post_size_medium => 'متوسط';

  @override
  String get post_size_large => 'كبير';

  @override
  String get post_vaccination_label => 'التطعيم';

  @override
  String get post_vaccination_yes => 'مُطعّم';

  @override
  String get post_vaccination_no => 'غير مُطعّم';

  @override
  String get post_vaccination_unknown => 'غير معروف';

  @override
  String get post_notes_label => 'معلومات إضافية';

  @override
  String get post_notes_hint => 'صف الحيوان وشخصيته...';

  @override
  String get post_submit_button => 'نشر الحيوان';

  @override
  String get post_cancel_button => 'إلغاء';

  @override
  String get dashboard_welcome_back => 'مرحباً بعودتك،';

  @override
  String get dashboard_active_listings => 'الإعلانات النشطة';

  @override
  String get dashboard_placed_month => 'تم تبنّيها هذا الشهر';

  @override
  String get dashboard_incoming_requests => 'الطلبات الواردة';

  @override
  String get dashboard_see_all => 'عرض الكل';

  @override
  String get dashboard_caught_up => 'اطّلعت على جميع الطلبات';

  @override
  String get dashboard_post_animal => 'نشر حيوان';

  @override
  String get dashboard_free_plan_badge => 'الباقة المجانية';

  @override
  String dashboard_free_plan_usage(int used, int limit) {
    return 'الحيوانات المجانية المستخدمة: $used من $limit';
  }

  @override
  String dashboard_subscribe_cta(int count) {
    return 'اشترك لنشر $count حيوانات أو أكثر';
  }

  @override
  String get dashboard_plus_badge => 'باقة بلس المجتمعية';

  @override
  String get dashboard_active_badge => 'نشط';

  @override
  String get dashboard_plus_title => 'Community Plus — نشط';

  @override
  String get dashboard_plus_subtitle =>
      'عدد غير محدود من الحيوانات · يتجدد في 12 يونيو 2025';

  @override
  String get dashboard_manage_sub => 'إدارة الاشتراك ›';

  @override
  String get plans_title => 'اختر باقتك';

  @override
  String get plans_subtitle => 'دعم بسيط لأشخاص يقومون بعمل إنساني عظيم.';

  @override
  String get plans_free_badge => 'مجاني';

  @override
  String get plans_free_title => 'أساسيات المجتمع';

  @override
  String get plans_per_month => '/ شهر';

  @override
  String plans_free_feat1(int count) {
    return 'حتى $count إعلانات نشطة';
  }

  @override
  String get plans_free_feat2 => 'استقبال طلبات التبني';

  @override
  String get plans_free_feat3 => 'ملف تعريفي مجتمعي';

  @override
  String get plans_current_plan => 'الباقة الحالية';

  @override
  String get plans_plus_badge => 'COMMUNITY PLUS';

  @override
  String get plans_plus_title => 'وصول أوسع، إنقاذ أكثر';

  @override
  String get plans_plus_feat1 => 'إعلانات نشطة غير محدودة';

  @override
  String get plans_plus_feat2 => 'أولوية الظهور في البحث';

  @override
  String get plans_plus_feat3 => 'لوحة تحكم وإحصائيات الملجأ';

  @override
  String get plans_plus_feat4 => 'تمييز الشريك الموثّق';

  @override
  String get plans_choose_plus => 'اختر Community Plus';

  @override
  String get plans_most_loved => 'الأكثر طلباً';

  @override
  String get limit_sheet_title => 'تم الوصول إلى حد الباقة المجانية';

  @override
  String limit_sheet_body(int count) {
    return 'اشترك لنشر $count حيوانات أو أكثر وإدارة جميع الطلبات.';
  }

  @override
  String get limit_sheet_per_month => 'شهرياً';

  @override
  String get limit_sheet_see_plans => 'عرض الباقات';

  @override
  String get limit_sheet_not_now => 'ليس الآن';

  @override
  String get sub_title => 'طلب اشتراك';

  @override
  String get sub_sent_snackbar => 'تم إرسال طلب الاشتراك (تجريبي فقط)';

  @override
  String get sub_plan_name => 'Community Plus';

  @override
  String get sub_plan_price => '1,200 دج / شهر';

  @override
  String get sub_change => 'تغيير';

  @override
  String get sub_choose_method => 'اختر طريقة الدفع';

  @override
  String get sub_method_baridimob => 'بريدي موب';

  @override
  String get sub_method_ccp => 'تحويل بريدي CCP';

  @override
  String get sub_method_transfer_desc =>
      'تظهر تفاصيل التحويل في الخطوة التالية';

  @override
  String get sub_method_cash => 'نقداً لدى شريك';

  @override
  String get sub_method_cash_desc => 'نقاط الشركاء المعتمدة';

  @override
  String get sub_payment_ref_label => 'مرجع الدفع';

  @override
  String get sub_payment_ref_help =>
      'يرجى إرفاق هذا المرجع مع التحويل حتى نتمكن من تأكيده بسرعة.';

  @override
  String get sub_upload_receipt => 'رفع إيصال الدفع';

  @override
  String get sub_upload_title => 'رفع إيصال الدفع';

  @override
  String get sub_upload_formats => 'JPG أو PNG أو PDF';

  @override
  String get sub_waiting_title => 'في انتظار التأكيد';

  @override
  String get sub_waiting_body => 'تُراجع معظم المدفوعات خلال يوم عمل واحد.';

  @override
  String get sub_submit_button => 'إرسال الطلب';

  @override
  String get requests_title => 'الطلبات';

  @override
  String get requests_tab_received => 'الواردة';

  @override
  String get requests_tab_sent => 'المرسلة';

  @override
  String get requests_caught_up => 'اطّلعت على جميع الطلبات';

  @override
  String requests_item_title(String type, String animalName) {
    return 'طلب $type - $animalName';
  }

  @override
  String get adopt_req_title => 'إرسال طلب';

  @override
  String get adopt_req_sent => 'تم إرسال الطلب';

  @override
  String get adopt_req_adopt => 'تبنّي';

  @override
  String get adopt_req_foster => 'رعاية مؤقتة';

  @override
  String get adopt_req_housing_label => 'نوع السكن';

  @override
  String get adopt_req_housing_apartment => 'شقة';

  @override
  String get adopt_req_housing_house => 'منزل مع حديقة';

  @override
  String get adopt_req_housing_shared => 'سكن مشترك';

  @override
  String get adopt_req_housing_other => 'أخرى';

  @override
  String get adopt_req_pets_label => 'هل لديك حيوانات أليفة أخرى؟';

  @override
  String get adopt_req_pets_none => 'لا توجد حيوانات أخرى';

  @override
  String get adopt_req_pets_cats => 'نعم، قطط';

  @override
  String get adopt_req_pets_dogs => 'نعم، كلاب';

  @override
  String get adopt_req_pets_other => 'نعم، حيوانات أخرى';

  @override
  String get adopt_req_exp_label => 'الخبرة في رعاية الحيوانات';

  @override
  String get adopt_req_exp_first => 'مربٍّ لأول مرة';

  @override
  String get adopt_req_exp_some => 'بعض الخبرة';

  @override
  String get adopt_req_exp_experienced => 'مربٍّ ذو خبرة';

  @override
  String get adopt_req_message_label => 'رسالة إلى الملجأ';

  @override
  String adopt_req_message_hint(String name) {
    return 'أخبرهم لماذا سيكون $name سعيداً معك...';
  }

  @override
  String get adopt_req_note_title => 'الرسالة الصادقة تساعد كثيراً.';

  @override
  String get adopt_req_note_body =>
      'شارك روتينك اليومي وأفراد أسرتك ونوع المنزل الذي يمكنك توفيره.';

  @override
  String get adopt_req_submit => 'إرسال الطلب';

  @override
  String get animal_in_your_wilaya => 'في ولايتك';

  @override
  String animal_distance_km(String distance) {
    return '$distance كم';
  }

  @override
  String get messages_title => 'الرسائل';

  @override
  String get messages_search_hint => 'ابحث في الرسائل...';

  @override
  String get messages_empty => 'لا توجد محادثات بعد.';

  @override
  String get messages_search_empty => 'لا توجد محادثات مطابقة لبحثك.';

  @override
  String get messages_load_error => 'تعذّر تحميل المحادثات.';

  @override
  String get messages_retry => 'حاول مجدداً';

  @override
  String get chat_open_failed => 'سجّل الدخول للمحادثة أو اختر مستخدماً آخر.';

  @override
  String get chat_send_failed => 'تعذّر إرسال الرسالة.';

  @override
  String get chat_empty => 'لا توجد رسائل بعد. ابدأ التحية!';

  @override
  String get chat_load_error => 'تعذّر تحميل الرسائل.';

  @override
  String get chat_input_hint => 'اكتب رسالة...';

  @override
  String get chat_today => 'اليوم';

  @override
  String get details_message_owner => 'مراسلة المالك';

  @override
  String get details_edit => 'تعديل';

  @override
  String get adopt_req_own_animal => 'لا يمكنك إرسال طلب لحيوانك الخاص.';

  @override
  String get notifications_chat_fallback => 'محادثة';

  @override
  String get notifications_chat_unavailable => 'تعذّر فتح هذه المحادثة.';

  @override
  String get reset_password_title => 'إعادة تعيين كلمة المرور';

  @override
  String get reset_password_subtitle =>
      'أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.';

  @override
  String get reset_password_button => 'إرسال الرابط';

  @override
  String get reset_password_generic_sent =>
      'إذا كان هناك حساب مرتبط بهذا البريد الإلكتروني، فقد تم إرسال رابط إعادة التعيين.';

  @override
  String get delete_account_title => 'حذف الحساب؟';

  @override
  String get delete_account_message =>
      'سيؤدي هذا إلى حذف ملفك الشخصي ومحفوظاتك وإشعاراتك وبياناتك الخاصة نهائياً، ووسم إعلاناتك كمحذوفة، وإلغاء طلباتك. أدخل كلمة المرور للتأكيد.';

  @override
  String get delete_account_password_hint => 'أدخل كلمة المرور';

  @override
  String get delete_account_cancel => 'إلغاء';

  @override
  String get delete_account_confirm => 'حذف';

  @override
  String get verify_email_title => 'تحقّق من بريدك الإلكتروني';

  @override
  String verify_email_subtitle(String email) {
    return 'أرسلنا رابط تحقق إلى $email. افتحه لتفعيل حسابك.';
  }

  @override
  String get verify_email_spam_hint =>
      'إذا لم تجده، تحقّق من مجلد الرسائل غير المرغوب فيها.';

  @override
  String get verify_email_check_button => 'لقد تحقّقت من بريدي الإلكتروني';

  @override
  String get verify_email_not_yet =>
      'لم يتم التحقق من بريدك الإلكتروني بعد. يرجى فتح الرابط في صندوق الوارد.';

  @override
  String get verify_email_verified => 'تم التحقق من البريد الإلكتروني!';

  @override
  String get verify_email_resend_button => 'إعادة إرسال البريد';

  @override
  String verify_email_resend_cooldown(int seconds) {
    return 'إعادة إرسال البريد ($seconds ث)';
  }

  @override
  String get verify_email_sign_out => 'تسجيل الخروج';

  @override
  String get verify_email_sign_out_msg =>
      'هل أنت متأكد من رغبتك في تسجيل الخروج؟';

  @override
  String get delete_account_error_wrong_password =>
      'كلمة المرور غير صحيحة. يرجى المحاولة مجدداً.';

  @override
  String get delete_account_error_offline =>
      'لا يوجد اتصال بالإنترنت. يرجى المحاولة عند عودة الاتصال.';

  @override
  String get delete_account_error_recent_login =>
      'يرجى تسجيل الدخول مجدداً لحذف حسابك.';

  @override
  String get delete_account_error_too_many =>
      'محاولات كثيرة جداً. يرجى الانتظار ثم المحاولة مجدداً.';

  @override
  String get delete_account_error_generic =>
      'تعذّر حذف حسابك. يرجى المحاولة مجدداً.';

  @override
  String get directory_load_error => 'تعذّر تحميل الدليل.';

  @override
  String get directory_no_phone => 'رقم الهاتف غير متاح.';

  @override
  String get offline_banner => 'أنت غير متصل بالإنترنت';

  @override
  String get age_unit_months => 'أشهر';

  @override
  String get age_unit_years => 'سنوات';

  @override
  String age_months_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شهر',
      many: '$count شهراً',
      few: '$count أشهر',
      two: 'شهران',
      one: 'شهر واحد',
      zero: 'أقل من شهر',
    );
    return '$_temp0';
  }

  @override
  String age_years_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      many: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
      zero: 'أقل من سنة',
    );
    return '$_temp0';
  }

  @override
  String age_months_decimal(String value) {
    return '$value شهر';
  }

  @override
  String age_years_decimal(String value) {
    return '$value سنة';
  }

  @override
  String get age_error_required => 'يرجى إدخال العمر.';

  @override
  String get age_error_invalid =>
      'أدخل رقماً موجباً صحيحاً (بحد أقصى رقم عشري واحد).';

  @override
  String get age_error_out_of_range =>
      'يجب أن يكون العمر بين 1 و99 شهراً أو حتى 30 سنة.';

  @override
  String get splash_tagline => 'شبكة واحدة،\nفرص ثانية لا تُحصى';

  @override
  String get splash_tap_to_continue => 'اضغط في أي مكان للمتابعة';

  @override
  String get urgent_title => 'حيوانات بحاجة إلى مساعدة';

  @override
  String urgent_waiting_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حيوان بانتظارك',
      many: '$count حيواناً بانتظارك',
      few: '$count حيوانات بانتظارك',
      two: 'حيوانان بانتظارك',
      one: 'حيوان واحد بانتظارك',
      zero: 'لا توجد حيوانات بانتظار المساعدة حالياً',
    );
    return '$_temp0';
  }

  @override
  String get urgent_empty => 'لا توجد حيوانات في هذه الفئة.';

  @override
  String get urgent_chip_injured => 'مصاب';

  @override
  String card_waiting_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ينتظر منذ $count يوم',
      many: 'ينتظر منذ $count يوماً',
      few: 'ينتظر منذ $count أيام',
      two: 'ينتظر منذ يومين',
      one: 'ينتظر منذ يوم واحد',
      zero: 'ينتظر منذ اليوم',
    );
    return '$_temp0';
  }

  @override
  String get card_help_now => 'ساعد الآن';

  @override
  String get status_available => 'متاح';

  @override
  String get status_pending => 'قيد الانتظار';

  @override
  String get status_urgent => 'عاجل';

  @override
  String get status_adopted => 'تم التبني';

  @override
  String get condition_injured => 'مصاب';

  @override
  String get condition_abandoned => 'مهجور';

  @override
  String get shelter_verified_shelter => 'ملجأ موثّق';

  @override
  String get shelter_verified_vet => 'طبيب بيطري موثّق';

  @override
  String get shelter_verified_store => 'متجر موثّق';

  @override
  String get shelter_message_shelter => 'مراسلة الملجأ';

  @override
  String get shelter_message_clinic => 'مراسلة العيادة';

  @override
  String get shelter_message_store => 'مراسلة المتجر';

  @override
  String get shelter_phone => 'الهاتف';

  @override
  String get shelter_not_shared => 'غير متاح';

  @override
  String get shelter_hours => 'ساعات العمل';

  @override
  String get shelter_not_set => 'غير محددة';

  @override
  String get shelter_about_us => 'من نحن';

  @override
  String get shelter_no_description => 'لا يوجد وصف بعد.';

  @override
  String get shelter_animals_in_care => 'حيوانات في رعايتنا';

  @override
  String shelter_listings_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إعلان',
      many: '$count إعلاناً',
      few: '$count إعلانات',
      two: 'إعلانان',
      one: 'إعلان واحد',
      zero: '0 إعلان',
    );
    return '$_temp0';
  }

  @override
  String get shelter_no_animals => 'لا توجد حيوانات معروضة حالياً.';

  @override
  String get notifications_title => 'الإشعارات';

  @override
  String get notifications_mark_all_read => 'تحديد الكل كمقروء';

  @override
  String get notifications_load_error => 'تعذّر تحميل الإشعارات';

  @override
  String get notifications_empty => 'لا توجد إشعارات بعد';

  @override
  String get notifications_today => 'اليوم';

  @override
  String get notifications_earlier => 'سابقاً';

  @override
  String get notifications_footer_title => 'هذا كل شيء حالياً';

  @override
  String get notifications_footer_subtitle =>
      'هذا الصغير يراقب الإشعارات نيابةً عنك.';

  @override
  String get chat_attachments => 'مرفقات';

  @override
  String get coming_soon_generic => 'قريباً';

  @override
  String coming_soon_feature(String feature) {
    return '$feature - قريباً';
  }

  @override
  String get animals_load_error => 'تعذّر تحميل الحيوانات.';

  @override
  String dashboard_plus_renews(String date) {
    return 'عدد غير محدود من الحيوانات · يتجدد في $date';
  }

  @override
  String get manage_title => 'إدارة الاشتراك';

  @override
  String get manage_status_active => 'نشط';

  @override
  String get manage_status_pending => 'الطلب في انتظار الموافقة';

  @override
  String get manage_status_expired => 'منتهي الصلاحية';

  @override
  String get manage_status_rejected => 'تم رفض الطلب';

  @override
  String get manage_status_none => 'لا يوجد اشتراك';

  @override
  String manage_renews_on(String date) {
    return 'يتجدد في $date';
  }

  @override
  String manage_ended_on(String date) {
    return 'انتهى في $date';
  }

  @override
  String get manage_renew => 'تجديد الاشتراك';

  @override
  String get report_title => 'الإبلاغ عن إعلان';

  @override
  String get report_cancel => 'إلغاء';

  @override
  String get report_subtitle => 'بلاغك سري. ساعدنا على فهم المشكلة.';

  @override
  String get report_reason_fake => 'إعلان مزيف';

  @override
  String get report_reason_wrong => 'معلومات خاطئة';

  @override
  String get report_reason_inappropriate => 'محتوى غير لائق';

  @override
  String get report_reason_other => 'سبب آخر';

  @override
  String get report_details_label => 'تفاصيل إضافية (اختياري)';

  @override
  String get report_details_hint => 'أخبرنا بما لاحظته...';

  @override
  String get report_send => 'إرسال البلاغ';

  @override
  String get report_sent => 'تم إرسال البلاغ';

  @override
  String get report_queued => 'أنت غير متصل. سيُرسل البلاغ لاحقًا.';

  @override
  String get report_sign_in => 'سجّل الدخول للإبلاغ';

  @override
  String get report_failed => 'تعذر إرسال البلاغ';

  @override
  String get legal_terms_t1 => 'استخدام PetNet';

  @override
  String get legal_terms_b1 =>
      'يربط PetNet بين الملاجئ وأصحاب الحيوانات والمتبنين في الجزائر. وهو مشروع طلابي.';

  @override
  String get legal_terms_t2 => 'إعلاناتك';

  @override
  String get legal_terms_b2 =>
      'انشر فقط الحيوانات التي تحت رعايتك، بمعلومات صحيحة وصورك الخاصة. بيع الحيوانات ممنوع.';

  @override
  String get legal_terms_t3 => 'التبني والرعاية المؤقتة';

  @override
  String get legal_terms_b3 =>
      'لا يشارك PetNet في الاتفاق بين المستخدمين ولا يضمن صحة الحيوان أو سلوك أي مستخدم. قابل وتحقق قبل أن تقرر.';

  @override
  String get legal_terms_t4 => 'Community Plus';

  @override
  String get legal_terms_b4 =>
      'الدفع محاكى في هذه النسخة. يوافق المسؤول على كل طلب.';

  @override
  String get legal_terms_t5 => 'إساءة الاستخدام';

  @override
  String get legal_terms_b5 =>
      'قد تُحذف الإعلانات أو الحسابات المخالفة لهذه الشروط.';

  @override
  String get legal_privacy_t1 => 'البيانات التي نجمعها';

  @override
  String get legal_privacy_b1 =>
      'الاسم والبريد الإلكتروني والهاتف والولاية والصورة الرمزية وإعلاناتك وصورها والطلبات والرسائل والبلاغات ووصولات الدفع التي ترفعها ورمز الإشعارات.';

  @override
  String get legal_privacy_t2 => 'من يمكنه رؤيتها';

  @override
  String get legal_privacy_b2 =>
      'يرى المستخدمون المسجلون ملفك العام وإعلاناتك. ويظهر لدى أصحاب الحيوانات والملاجئ هاتف للتواصل. أما بريدك وهاتفك ورمزك الخاص فلا يقرؤها سواك ومسؤولو المشروع.';

  @override
  String get legal_privacy_t3 => 'أين تُخزن';

  @override
  String get legal_privacy_b3 =>
      'على Google Firebase، مع نسخة على هاتفك للاستخدام دون اتصال. لا نبيع بياناتك أبدًا.';

  @override
  String get legal_privacy_t4 => 'حذف الحساب';

  @override
  String get legal_privacy_b4 =>
      'يمكنك حذف حسابك من التطبيق. يُحذف ملفك وتُخفى إعلاناتك. قد تبقى الرسائل المرسلة ظاهرة للطرف الآخر.';

  @override
  String get share_with_friends => 'شارك مع الأصدقاء';

  @override
  String share_animal_text(String name) {
    return 'تعرّف على $name، يبحث عن بيت دافئ على PetNet!';
  }

  @override
  String get share_failed => 'تعذّر فتح المشاركة';

  @override
  String get contact_email_subject => 'PetNet - تواصل';

  @override
  String contact_email_failed(String address) {
    return 'لا يوجد تطبيق بريد. راسلنا على $address';
  }

  @override
  String get tr_name => 'أدخل اسمك الكامل';

  @override
  String get tr_name3 => 'استعمل 3 أحرف على الأقل';

  @override
  String get tr_email => 'أدخل بريدك الإلكتروني';

  @override
  String get tr_email_bad => 'أدخل بريدا إلكترونيا صحيحا';

  @override
  String get tr_password => 'أدخل كلمة المرور';

  @override
  String get tr_phone => 'استعمل 10 أرقام مثل 0550123456';

  @override
  String get tr_location => 'أدخل موقعك';

  @override
  String get tr_generic => 'حدث خطأ، حاول مجددا';

  @override
  String get tr_offline => 'لا يوجد اتصال بالإنترنت';

  @override
  String get tr_signin => 'سجّل الدخول أولا';

  @override
  String get tr_animal_name => 'أدخل اسم الحيوان';

  @override
  String get tr_age => 'أدخل الاسم وعمرا مثل \"2 years\"';

  @override
  String get tr_photo => 'أضف صورة واحدة على الأقل';

  @override
  String tr_limit(Object count) {
    return 'بلغت الحد: $count حيوانات';
  }

  @override
  String get tr_posted => 'تم نشر الحيوان';

  @override
  String get tr_post_fail => 'تعذّر نشر الحيوان';

  @override
  String get tr_not_found => 'الحيوان غير موجود';

  @override
  String get tr_deleted => 'تم حذف الحيوان';

  @override
  String get tr_delete_fail => 'تعذّر حذف الحيوان';

  @override
  String get tr_adopted => 'تم تعليمه كمتبنى';

  @override
  String get tr_listing_ok => 'تم تحديث الإعلان';

  @override
  String get tr_connection => 'تحقق من الاتصال وحاول مجددا';

  @override
  String get tr_profile_ok => 'تم تحديث الملف';

  @override
  String get tr_profile_none => 'الملف غير موجود';

  @override
  String get tr_profile_fail => 'تعذّر حفظ الملف';

  @override
  String get tr_data_ok => 'تم حذف بياناتك';

  @override
  String get tr_data_fail => 'تعذّر حذف بياناتك';

  @override
  String get tr_setting_fail => 'تعذّر حفظ الإعداد';

  @override
  String get tr_req_none => 'الطلب غير موجود';

  @override
  String get tr_req_accepted => 'تم قبول الطلب';

  @override
  String get tr_req_declined => 'تم رفض الطلب';

  @override
  String get tr_req_fail => 'تعذّر تحديث الطلب';

  @override
  String get tr_req_send_fail => 'تعذّر إرسال الطلب';

  @override
  String get tr_req_type => 'اختر التبني أو الرعاية';

  @override
  String get tr_req_login => 'سجّل الدخول لإرسال طلب';

  @override
  String get tr_no_owner => 'لا يوجد حساب لصاحب هذا الحيوان';

  @override
  String get tr_own => 'هذا حيوانك';

  @override
  String tr_pending_dup(Object name) {
    return 'لديك طلب معلّق من أجل $name';
  }

  @override
  String get tr_req_sent => 'تم إرسال الطلب';

  @override
  String get tr_saved => 'تم الحفظ';

  @override
  String get tr_unsaved => 'أزيل من المحفوظات';

  @override
  String get tr_dialer => 'تعذّر فتح تطبيق الاتصال';

  @override
  String get tr_whatsapp => 'تعذّر فتح واتساب';

  @override
  String get tr_mail => 'تعذّر فتح تطبيق البريد';

  @override
  String get tr_gallery => 'تعذّر فتح المعرض';

  @override
  String get tr_receipt_big => 'يجب ألا يتجاوز الوصل 200 كيلوبايت';

  @override
  String get tr_receipt_fail => 'تعذّر اختيار صورة الوصل';

  @override
  String get tr_sub_fail => 'تعذّر إرسال الطلب، تحقق من الاتصال';

  @override
  String get tr_cancel => 'إلغاء';

  @override
  String get tr_confirm => 'تأكيد';

  @override
  String get tr_delete => 'حذف';

  @override
  String get tr_adoption => 'تبني';

  @override
  String get tr_foster => 'رعاية مؤقتة';

  @override
  String tr_for_animal(Object name) {
    return 'من أجل $name';
  }

  @override
  String get tr_new => 'جديد';

  @override
  String get tr_decline => 'رفض';

  @override
  String get tr_accept => 'قبول';

  @override
  String get tr_accepted => 'مقبول';

  @override
  String get tr_declined => 'مرفوض';

  @override
  String get tr_no_requests => 'لا توجد طلبات بعد';

  @override
  String get tr_limit_body => 'علّم أحدها كمتبنى أو احذفه لنشر حيوان جديد';

  @override
  String get tr_go_animals => 'الذهاب إلى حيواناتي';

  @override
  String get tr_close => 'إغلاق';

  @override
  String get tr_published => 'تم نشر الإعلان';

  @override
  String tr_now_on(Object name) {
    return '$name متاح الآن على PetNet!';
  }

  @override
  String get tr_live => 'إعلانك منشور، نتمنى أن يجد عائلة قريبا';

  @override
  String get tr_view_post => 'عرض الإعلان';

  @override
  String get tr_back_home => 'العودة للرئيسية';

  @override
  String get tr_edit_listing => 'تعديل الإعلان';

  @override
  String get tr_mark_adopted => 'تعليم كمتبنى';

  @override
  String get tr_f_name => 'الاسم';

  @override
  String get tr_f_age => 'العمر';

  @override
  String get tr_f_notes => 'ملاحظات';

  @override
  String get tr_replace => 'استبدال الصور';

  @override
  String tr_new_photos(Object count) {
    return '$count / 3 صور جديدة';
  }

  @override
  String get tr_save => 'حفظ';

  @override
  String get tr_my_animals => 'حيواناتي';

  @override
  String get tr_load_fail => 'تعذّر تحميل حيواناتك';

  @override
  String get tr_retry => 'إعادة المحاولة';

  @override
  String get tr_none_posted => 'لم تنشر أي حيوان بعد';

  @override
  String tr_delete_q(Object name) {
    return 'حذف $name؟';
  }

  @override
  String get tr_no_undo => 'لا يمكن التراجع';

  @override
  String get tr_urgent => 'عاجل';

  @override
  String get tr_sub_active => 'اشتراك نشط';

  @override
  String get tr_sub_rejected => 'رُفض الطلب السابق، يمكنك إرسال طلب جديد';

  @override
  String get tr_sub_pending => 'الطلب في انتظار الموافقة';

  @override
  String get tr_receipt_ok => 'تم إرفاق الوصل';

  @override
  String tr_tap_change(Object size) {
    return '$size كيلوبايت — اضغط للتغيير';
  }

  @override
  String get tr_sending => 'جار الإرسال...';

  @override
  String get tr_password_min_8 => 'استخدم 8 أحرف على الأقل';

  @override
  String get tr_role_invalid => 'يرجى اختيار دور صالح';

  @override
  String get tr_wilaya_required => 'اختر ولايتك';

  @override
  String get tr_account_created => 'تم إنشاء الحساب';

  @override
  String get tr_signed_in => 'تم تسجيل الدخول';

  @override
  String get tr_signed_out => 'تم تسجيل الخروج';

  @override
  String get tr_wrong_credentials =>
      'البريد الإلكتروني أو كلمة المرور غير صحيحة';

  @override
  String get tr_email_in_use => 'هذا البريد الإلكتروني مسجّل بالفعل';

  @override
  String get tr_weak_password => 'كلمة المرور ضعيفة جداً';

  @override
  String get tr_verify_email_sent => 'تم إرسال بريد التحقق';

  @override
  String get tr_verify_email_too_many =>
      'طلبات كثيرة جداً. انتظر قبل إعادة الإرسال.';

  @override
  String get tr_verify_email_fail => 'تعذّر إرسال بريد التحقق';

  @override
  String get tr_reset_email_sent =>
      'إذا كان هناك حساب مرتبط بهذا البريد الإلكتروني، فقد تم إرسال رابط إعادة التعيين.';

  @override
  String get tr_account_deleted => 'تم حذف الحساب';

  @override
  String get tr_wrong_password => 'كلمة المرور غير صحيحة';

  @override
  String get tr_recent_login => 'سجّل الدخول مجدداً لحذف حسابك';

  @override
  String get tr_too_many_attempts => 'محاولات كثيرة جداً، حاول لاحقاً';

  @override
  String get tr_species_required => 'يرجى اختيار النوع.';

  @override
  String get tr_age_required => 'يرجى إدخال العمر.';

  @override
  String get tr_distance_negative => 'لا يمكن أن تكون المسافة سالبة.';

  @override
  String get tr_signin_post => 'سجّل الدخول لنشر حيوان.';

  @override
  String get tr_animal_id_invalid => 'معرّف الحيوان غير صالح.';

  @override
  String get tr_saved_update_fail => 'تعذّر تحديث المحفوظات.';

  @override
  String get tr_conv_id_invalid => 'معرّف المحادثة غير صالح.';

  @override
  String get tr_conv_mark_read_fail => 'تعذّر تحديد المحادثة كمقروءة.';

  @override
  String get tr_msg_empty => 'لا يمكن أن تكون الرسالة فارغة.';

  @override
  String get tr_msg_too_long => 'الرسالة طويلة جداً (الحد الأقصى 1000 حرف).';

  @override
  String get tr_conv_not_participant => 'لست مشاركاً في هذه المحادثة.';

  @override
  String get tr_msg_send_fail => 'تعذّر إرسال الرسالة.';

  @override
  String get tr_animals_load_fail => 'تعذّر تحميل الحيوانات.';

  @override
  String get tr_animals_search_fail => 'تعذّر البحث عن الحيوانات.';

  @override
  String get tr_saved_load_fail => 'تعذّر تحميل المحفوظات.';

  @override
  String get tr_conv_load_fail => 'تعذّر تحميل المحادثات.';

  @override
  String get tr_msg_load_fail => 'تعذّر تحميل الرسائل.';

  @override
  String get tr_notif_load_fail => 'تعذّر تحميل الإشعارات.';

  @override
  String get tr_directory_load_fail => 'تعذّر تحميل الدليل.';
}
