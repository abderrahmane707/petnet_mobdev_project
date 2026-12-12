// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get welcome_title => 'Welcome to PetNet';

  @override
  String get welcome_subtitle => 'Choose your preferred language';

  @override
  String get welcome_lang_en_caption => 'English · LTR';

  @override
  String get welcome_lang_ar_caption => 'Arabic · RTL';

  @override
  String get welcome_lang_fr_caption => 'French · LTR';

  @override
  String get welcome_slide1_title => 'A home is waiting';

  @override
  String get welcome_slide1_subtitle =>
      'Discover loving animals near you, ready for their second chance.';

  @override
  String get welcome_slide2_title => 'Every request counts';

  @override
  String get welcome_slide2_subtitle =>
      'Send a thoughtful message and meet them in a safe, simple way.';

  @override
  String get welcome_slide3_title => 'A caring community';

  @override
  String get welcome_slide3_subtitle =>
      'Shelters, vets and animal lovers across Algeria, together.';

  @override
  String get welcome_get_started => 'Get started';

  @override
  String get login_title => 'Welcome back';

  @override
  String get login_subtitle => 'Your new friend might be waiting.';

  @override
  String get login_email_label => 'Email';

  @override
  String get login_email_hint => 'hello@example.com';

  @override
  String get login_email_required => 'Enter your email';

  @override
  String get login_email_invalid => 'Enter a valid email';

  @override
  String get login_password_label => 'Password';

  @override
  String get login_password_hint => 'Your password';

  @override
  String get login_password_required => 'Enter your password';

  @override
  String get login_forgot_password => 'Forgot password?';

  @override
  String get login_password_reset_feature => 'Password reset';

  @override
  String get login_sign_in_button => 'Sign in';

  @override
  String get login_new_to_petnet => 'New to PetNet?';

  @override
  String get login_create_account_link => 'Create account';

  @override
  String get login_fix_fields => 'Please fix the highlighted fields';

  @override
  String get signup_title => 'Create account';

  @override
  String get signup_subtitle => 'Join Algeria\'s caring animal community.';

  @override
  String get signup_name_label => 'Full name';

  @override
  String get signup_name_hint => 'Your name';

  @override
  String get signup_name_required => 'Enter your full name';

  @override
  String get signup_email_label => 'Email';

  @override
  String get signup_email_hint => 'hello@example.com';

  @override
  String get signup_email_required => 'Enter your email';

  @override
  String get signup_email_invalid => 'Enter a valid email';

  @override
  String get signup_password_label => 'Password';

  @override
  String get signup_password_hint => 'At least 8 characters';

  @override
  String get signup_password_required => 'Enter a password';

  @override
  String get signup_password_min_length => 'Use at least 8 characters';

  @override
  String get signup_wilaya_label => 'Wilaya';

  @override
  String get signup_wilaya_hint => 'Select your wilaya';

  @override
  String get signup_wilaya_picker_title => 'Select your wilaya';

  @override
  String get signup_wilaya_required => 'Choose your wilaya';

  @override
  String get signup_joining_as => 'I am joining as';

  @override
  String get signup_role_adopter_title => 'Adopter';

  @override
  String get signup_role_adopter_desc => 'I want to adopt or foster an animal.';

  @override
  String get signup_role_adopter_tag => 'Browse, request, save.';

  @override
  String get signup_role_owner_title => 'Owner';

  @override
  String get signup_role_owner_desc => 'I must rehome my pet.';

  @override
  String get signup_role_owner_tag => 'Up to 5 animals, free.';

  @override
  String get signup_role_shelter_title => 'Shelter / Rescuer';

  @override
  String get signup_role_shelter_desc => 'I run a shelter or rescue.';

  @override
  String get signup_role_shelter_tag =>
      '2 free animals, subscribe for 3 or more.';

  @override
  String get signup_create_button => 'Create account';

  @override
  String get signup_already_account => 'Already have an account?';

  @override
  String get signup_sign_in_link => 'Sign in';

  @override
  String get signup_fix_fields => 'Please fix the highlighted fields';

  @override
  String get home_welcome_default => 'Welcome to PetNet';

  @override
  String home_welcome_name(String name) {
    return 'Welcome, $name';
  }

  @override
  String get home_search_hint => 'Search animals, shelters, vets';

  @override
  String get home_chip_all => 'All';

  @override
  String get home_chip_dogs => 'Dogs';

  @override
  String get home_chip_cats => 'Cats';

  @override
  String get home_chip_birds => 'Birds';

  @override
  String get home_chip_other => 'Other';

  @override
  String get home_urgent_title => 'Animals in need of help';

  @override
  String get home_urgent_empty => 'No urgent animals in this category.';

  @override
  String get home_nearby_title => 'Near you';

  @override
  String get home_nearby_empty => 'No animals near you in this category.';

  @override
  String get home_see_all => 'See all';

  @override
  String get home_retry_button => 'Try again';

  @override
  String get home_error_load => 'Could not load animals.';

  @override
  String get nav_home => 'Home';

  @override
  String get nav_search => 'Search';

  @override
  String get nav_saved => 'Saved';

  @override
  String get nav_post => 'Post';

  @override
  String get nav_requests => 'Requests';

  @override
  String get nav_profile => 'Profile';

  @override
  String get search_title => 'Search';

  @override
  String get search_hint => 'Search by name or breed';

  @override
  String get search_eyebrow => 'A FRIEND IS WAITING';

  @override
  String get search_result_one => '1 animal found';

  @override
  String search_results_many(int count) {
    return '$count animals found';
  }

  @override
  String get search_sort_nearest => 'Nearest';

  @override
  String get search_sort_farthest => 'Farthest';

  @override
  String get search_sort_name => 'Name (A-Z)';

  @override
  String get search_empty_title => 'No animals match your search';

  @override
  String get search_empty_subtitle =>
      'Try adjusting your filters or search term.';

  @override
  String get search_clear_filters => 'Clear all filters';

  @override
  String get search_retry => 'Try again';

  @override
  String get filters_title => 'Filters';

  @override
  String get filters_reset_all => 'Reset all';

  @override
  String get filters_search_hint => 'Search by name or breed';

  @override
  String get filters_tab_animals => 'Animals';

  @override
  String get filters_tab_organizations => 'Organizations';

  @override
  String get filters_species_title => 'Species';

  @override
  String get filters_species_all => 'All';

  @override
  String get filters_species_dogs => 'Dogs';

  @override
  String get filters_species_cats => 'Cats';

  @override
  String get filters_species_birds => 'Birds';

  @override
  String get filters_species_rabbits => 'Rabbits';

  @override
  String get filters_species_other => 'Other';

  @override
  String get filters_age_title => 'Age';

  @override
  String get filters_age_baby => 'Baby · under 6 months';

  @override
  String get filters_age_young => 'Young';

  @override
  String get filters_age_adult => 'Adult';

  @override
  String get filters_age_senior => 'Senior';

  @override
  String get filters_age_range_label => 'Chosen range';

  @override
  String filters_age_range_value(int min, int max) {
    return '$min - $max years';
  }

  @override
  String get filters_age_max_label => '15 years';

  @override
  String get filters_sex_title => 'Sex';

  @override
  String get filters_sex_any => 'Any';

  @override
  String get filters_sex_male => 'Male';

  @override
  String get filters_sex_female => 'Female';

  @override
  String get filters_size_title => 'Size';

  @override
  String get filters_size_any => 'Any';

  @override
  String get filters_size_small => 'Small';

  @override
  String get filters_size_medium => 'Medium';

  @override
  String get filters_size_large => 'Large';

  @override
  String get filters_reset => 'Reset';

  @override
  String get filters_show_one_result => 'Show 1 result';

  @override
  String filters_show_results(int count) {
    return 'Show $count results';
  }

  @override
  String get details_share => 'Share';

  @override
  String get details_health => 'Health';

  @override
  String get details_temperament => 'Temperament';

  @override
  String get details_story_her => 'Her story';

  @override
  String get details_story_his => 'His story';

  @override
  String get details_story_their => 'Their story';

  @override
  String get details_send_request => 'Send a request';

  @override
  String get saved_title => 'Saved animals';

  @override
  String get saved_retry => 'Try again';

  @override
  String get saved_empty_title => 'No saved animals yet';

  @override
  String get saved_empty_subtitle =>
      'Tap the heart on an animal to save it here.';

  @override
  String get directory_title => 'Community directory';

  @override
  String get directory_search_hint => 'Search organizations...';

  @override
  String get directory_tab_shelters => 'Shelters';

  @override
  String get directory_tab_vets => 'Vets';

  @override
  String get directory_tab_pet_stores => 'Pet stores';

  @override
  String get directory_empty => 'No organizations match your search.';

  @override
  String get directory_trusted_title => 'Trusted community partners';

  @override
  String get directory_trusted_subtitle =>
      'Professional profiles are reviewed by PetNet.';

  @override
  String get directory_verified => 'Verified';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_preferences => 'PREFERENCES';

  @override
  String get settings_language => 'Language';

  @override
  String get settings_notifications => 'Notifications';

  @override
  String get settings_push_notifications => 'Push notifications';

  @override
  String get settings_message_previews => 'Message previews';

  @override
  String get settings_support_legal => 'SUPPORT & LEGAL';

  @override
  String get settings_privacy => 'Privacy';

  @override
  String get settings_help_center => 'Help center';

  @override
  String get settings_about => 'About PetNet';

  @override
  String get settings_account => 'ACCOUNT';

  @override
  String get settings_logout => 'Log out';

  @override
  String get settings_logout_confirm => 'Are you sure you want to log out?';

  @override
  String get settings_delete_account => 'Delete account';

  @override
  String get settings_choose_language => 'Choose your language';

  @override
  String get settings_language_error => 'Could not change the language';

  @override
  String get help_faq => 'Frequently asked questions';

  @override
  String get help_privacy_title => 'Privacy, simply explained';

  @override
  String get help_privacy_subtitle => 'Your trust matters.';

  @override
  String get help_terms => 'Terms of use';

  @override
  String get help_full_privacy => 'Full privacy policy';

  @override
  String get help_contact => 'Contact PetNet';

  @override
  String get help_our_mission => 'Our mission';

  @override
  String get help_version => 'Version';

  @override
  String get profile_retry => 'Retry';

  @override
  String get profile_try_again => 'Try again';

  @override
  String get profile_edit => 'Edit profile';

  @override
  String get profile_saved_animals => 'Saved animals';

  @override
  String get profile_no_saved_animals => 'No saved animals yet';

  @override
  String get profile_saved_animals_hint =>
      'Tap the heart on an animal to save it here.';

  @override
  String get profile_my_requests => 'My requests';

  @override
  String get profile_recent_requests => 'Recent requests';

  @override
  String get profile_my_animals => 'My animals';

  @override
  String get profile_animals_posted => 'Animals posted';

  @override
  String get profile_no_animals => 'You have not posted any animal yet.';

  @override
  String get profile_post_animal => 'Post an animal';

  @override
  String get profile_shelter_dashboard => 'Shelter dashboard';

  @override
  String get profile_verified_shelter => 'Verified shelter';

  @override
  String get profile_contact_shelter => 'Contact shelter';

  @override
  String get profile_about_us => 'About us';

  @override
  String get profile_available => 'Available';

  @override
  String get profile_adopted => 'Adopted';

  @override
  String get profile_no_description => 'No description added yet.';

  @override
  String get edit_profile_title => 'Edit profile';

  @override
  String get edit_profile_change_photo => 'Change photo';

  @override
  String get edit_profile_full_name => 'Full name';

  @override
  String get edit_profile_name_hint => 'Enter your name';

  @override
  String get edit_profile_email => 'Email';

  @override
  String get edit_profile_email_hint => 'Enter your email';

  @override
  String get edit_profile_phone => 'Phone number';

  @override
  String get edit_profile_phone_hint => 'Enter your phone';

  @override
  String get edit_profile_location => 'Location';

  @override
  String get edit_profile_location_hint => 'Enter your location';

  @override
  String get edit_profile_organization_details => 'Organisation details';

  @override
  String get edit_profile_organization_name => 'Organisation name';

  @override
  String get edit_profile_organization_hint => 'Enter organisation name';

  @override
  String get edit_profile_description => 'Description';

  @override
  String get edit_profile_description_hint => 'Tell us about your organisation';

  @override
  String get edit_profile_save => 'Save changes';

  @override
  String get edit_profile_cancel => 'Cancel';
}
