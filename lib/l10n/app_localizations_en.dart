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
  String get profile_title => 'My profile';

  @override
  String get profile_load_error => 'Could not load profile';

  @override
  String get profile_retry => 'Retry';

  @override
  String get profile_try_again => 'Try again';

  @override
  String get profile_edit_button => 'Edit profile';

  @override
  String get profile_edit_my_button => 'Edit my profile';

  @override
  String get profile_role_adopter => 'Animal lover';

  @override
  String get profile_role_owner => 'Animal owner';

  @override
  String get profile_role_shelter => 'Verified shelter';

  @override
  String get profile_tab_saved => 'Saved animals';

  @override
  String get profile_tab_requests => 'My requests';

  @override
  String get profile_recent_requests => 'Recent requests';

  @override
  String get profile_saved_empty_title => 'No saved animals yet';

  @override
  String get profile_saved_empty_subtitle =>
      'Tap the heart on an animal to save it here.';

  @override
  String get profile_my_animals_title => 'My animals';

  @override
  String get profile_animals_posted => 'Animals posted';

  @override
  String profile_limit_reached(int limit) {
    return 'You reached the limit of $limit animals';
  }

  @override
  String get profile_remaining_one => 'You can post 1 more animal';

  @override
  String profile_remaining_many(int count) {
    return 'You can post $count more animals';
  }

  @override
  String get profile_my_animals_error => 'Could not load your animals';

  @override
  String get profile_my_animals_empty => 'You have not posted any animal yet.';

  @override
  String get profile_post_animal => 'Post an animal';

  @override
  String profile_delete_title(String name) {
    return 'Delete $name?';
  }

  @override
  String get profile_delete_message =>
      'This listing will be removed for everyone. This cannot be undone.';

  @override
  String get profile_delete_confirm => 'Delete';

  @override
  String get profile_animal_details_error => 'Could not load animal details.';

  @override
  String get profile_no_description => 'No description added yet.';

  @override
  String get profile_contact_shelter => 'Contact shelter';

  @override
  String get profile_stat_animals => 'Animals';

  @override
  String get profile_stat_adopted => 'Adopted';

  @override
  String get profile_stat_available => 'Available';

  @override
  String get profile_our_animals => 'Our animals';

  @override
  String get profile_shelter_dashboard => 'Shelter dashboard';

  @override
  String get profile_about_us => 'About us';

  @override
  String get edit_profile_title => 'Edit profile';

  @override
  String get edit_profile_no_user => 'No user found';

  @override
  String get edit_profile_change_photo => 'Change photo';

  @override
  String get edit_profile_name_label => 'Full name';

  @override
  String get edit_profile_name_hint => 'Enter your name';

  @override
  String get edit_profile_email_label => 'Email';

  @override
  String get edit_profile_email_hint => 'Enter your email';

  @override
  String get edit_profile_phone_label => 'Phone number';

  @override
  String get edit_profile_phone_hint => 'Enter your phone';

  @override
  String get edit_profile_location_label => 'Location';

  @override
  String get edit_profile_location_hint => 'Enter your location';

  @override
  String get edit_profile_org_section => 'Organisation details';

  @override
  String get edit_profile_org_name_label => 'Organisation name';

  @override
  String get edit_profile_org_name_hint => 'Enter organisation name';

  @override
  String get edit_profile_desc_label => 'Description';

  @override
  String get edit_profile_desc_hint => 'Tell us about your organisation';

  @override
  String get edit_profile_save => 'Save changes';

  @override
  String get edit_profile_cancel => 'Cancel';

  @override
  String get settings_title => 'Settings';

  @override
  String get settings_choose_language => 'Choose your language';

  @override
  String get settings_language_error => 'Could not change the language';

  @override
  String get settings_section_preferences => 'PREFERENCES';

  @override
  String get settings_language => 'Language';

  @override
  String get settings_notifications => 'Notifications';

  @override
  String get settings_push => 'Push notifications';

  @override
  String get settings_previews => 'Message previews';

  @override
  String get settings_section_support => 'SUPPORT & LEGAL';

  @override
  String get settings_privacy => 'Privacy';

  @override
  String get settings_help => 'Help center';

  @override
  String get settings_about => 'About PetNet';

  @override
  String get settings_section_account => 'ACCOUNT';

  @override
  String get settings_logout => 'Log out';

  @override
  String get settings_logout_confirm_msg => 'Are you sure you want to log out?';

  @override
  String get settings_delete_account => 'Delete account';

  @override
  String get help_title_help => 'Help center';

  @override
  String get help_title_privacy => 'Privacy';

  @override
  String get help_title_about => 'About PetNet';

  @override
  String get help_faq_heading => 'Frequently asked questions';

  @override
  String get help_faq1_q => 'How does adoption work?';

  @override
  String get help_faq1_a =>
      'Send a thoughtful request from an animal\'s profile. The poster will contact you to arrange a safe meeting and next steps.';

  @override
  String get help_faq2_q => 'Are organizations verified?';

  @override
  String get help_faq2_a =>
      'Shelters and vets are reviewed by PetNet before they get the Verified badge.';

  @override
  String get help_faq3_q => 'How can I report a listing?';

  @override
  String get help_privacy_heading => 'Privacy, simply explained';

  @override
  String get help_privacy_card_title => 'Your trust matters.';

  @override
  String get help_privacy_card_body =>
      'We only collect what PetNet needs to connect animals with safe homes. Your contact details are never sold, and precise addresses stay private until you choose to share them.';

  @override
  String get help_legal_terms => 'Terms of use';

  @override
  String get help_legal_policy => 'Full privacy policy';

  @override
  String get help_legal_contact => 'Contact PetNet';

  @override
  String get help_about_tagline =>
      'A kinder network for Algeria\'s animals and the people who care for them.';

  @override
  String get help_about_mission_title => 'Our mission';

  @override
  String get help_about_mission_body =>
      'PetNet connects shelters, owners and adopters across Algeria, so every animal can find a safe and loving home.';

  @override
  String get help_about_version => 'Version';

  @override
  String get post_title => 'Post an animal';

  @override
  String get post_save_draft => 'Save draft';

  @override
  String get post_subtitle => 'Help the right family get to know them.';

  @override
  String post_quota_used(int used, int limit) {
    return '$used of $limit used';
  }

  @override
  String get post_gallery_error => 'Could not open the gallery';

  @override
  String get post_fix_fields => 'Please fix the highlighted fields';

  @override
  String get post_photo_required => 'Add at least one photo';

  @override
  String get post_add_photos => 'Add photos';

  @override
  String post_up_to_photos(int max) {
    return 'Up to $max';
  }

  @override
  String get post_name_label => 'Animal\'s name';

  @override
  String get post_name_hint => 'e.g. Rami';

  @override
  String get post_name_required => 'Enter the animal\'s name';

  @override
  String get post_species_label => 'Species';

  @override
  String get post_species_cat => 'Cat';

  @override
  String get post_species_dog => 'Dog';

  @override
  String get post_species_bird => 'Bird';

  @override
  String get post_species_rabbit => 'Rabbit';

  @override
  String get post_species_other => 'Other';

  @override
  String get post_age_label => 'Age';

  @override
  String get post_age_hint => 'Example: 2 years';

  @override
  String get post_age_required => 'Enter the age';

  @override
  String get post_age_invalid =>
      'Use a format like \"2 years\" or \"8 months\"';

  @override
  String get post_sex_label => 'Sex';

  @override
  String get post_sex_male => 'Male';

  @override
  String get post_sex_female => 'Female';

  @override
  String get post_sex_unknown => 'Unknown';

  @override
  String get post_size_label => 'Size';

  @override
  String get post_size_small => 'Small';

  @override
  String get post_size_medium => 'Medium';

  @override
  String get post_size_large => 'Large';

  @override
  String get post_vaccination_label => 'Vaccination';

  @override
  String get post_vaccination_yes => 'Vaccinated';

  @override
  String get post_vaccination_no => 'Not vaccinated';

  @override
  String get post_vaccination_unknown => 'Unknown';

  @override
  String get post_notes_label => 'Additional information';

  @override
  String get post_notes_hint => 'Describe the animal and its personality...';

  @override
  String get post_submit_button => 'Post animal';

  @override
  String get post_cancel_button => 'Cancel';

  @override
  String get dashboard_welcome_back => 'Welcome back,';

  @override
  String get dashboard_active_listings => 'Active listings';

  @override
  String get dashboard_placed_month => 'Placed this month';

  @override
  String get dashboard_incoming_requests => 'Incoming requests';

  @override
  String get dashboard_see_all => 'See all';

  @override
  String get dashboard_caught_up => 'You\'re all caught up';

  @override
  String get dashboard_post_animal => 'Post an animal';

  @override
  String get dashboard_free_plan_badge => 'FREE PLAN';

  @override
  String dashboard_free_plan_usage(int used, int limit) {
    return '$used of $limit free animals used';
  }

  @override
  String dashboard_subscribe_cta(int count) {
    return 'Subscribe for $count or more animals';
  }

  @override
  String get dashboard_plus_badge => 'COMMUNITY PLUS';

  @override
  String get dashboard_active_badge => 'Active';

  @override
  String get dashboard_plus_title => 'Community Plus — Active';

  @override
  String get dashboard_plus_subtitle =>
      'Unlimited animals · Renews 12 June 2025';

  @override
  String get dashboard_manage_sub => 'Manage subscription ›';

  @override
  String get plans_title => 'Choose your plan';

  @override
  String get plans_subtitle =>
      'Simple support for people doing big-hearted work.';

  @override
  String get plans_free_badge => 'FREE';

  @override
  String get plans_free_title => 'Community Basics';

  @override
  String get plans_per_month => '/ month';

  @override
  String plans_free_feat1(int count) {
    return 'Up to $count active listings';
  }

  @override
  String get plans_free_feat2 => 'Receive adoption requests';

  @override
  String get plans_free_feat3 => 'Community profile';

  @override
  String get plans_current_plan => 'Current plan';

  @override
  String get plans_plus_badge => 'COMMUNITY PLUS';

  @override
  String get plans_plus_title => 'More reach, more rescues';

  @override
  String get plans_plus_feat1 => 'Unlimited active listings';

  @override
  String get plans_plus_feat2 => 'Priority search placement';

  @override
  String get plans_plus_feat3 => 'Shelter dashboard & insights';

  @override
  String get plans_plus_feat4 => 'Verified partner highlight';

  @override
  String get plans_choose_plus => 'Choose Community Plus';

  @override
  String get plans_most_loved => 'MOST LOVED';

  @override
  String get limit_sheet_title => 'Free plan limit reached';

  @override
  String limit_sheet_body(int count) {
    return 'Subscribe to post $count or more animals and manage all requests.';
  }

  @override
  String get limit_sheet_per_month => 'per month';

  @override
  String get limit_sheet_see_plans => 'See plans';

  @override
  String get limit_sheet_not_now => 'Not now';

  @override
  String get sub_title => 'Subscription request';

  @override
  String get sub_sent_snackbar => 'Subscription request sent (demo only)';

  @override
  String get sub_plan_name => 'Community Plus';

  @override
  String get sub_plan_price => '1,200 DA / month';

  @override
  String get sub_change => 'Change';

  @override
  String get sub_choose_method => 'Choose payment method';

  @override
  String get sub_method_baridimob => 'BaridiMob';

  @override
  String get sub_method_ccp => 'CCP transfer';

  @override
  String get sub_method_transfer_desc => 'Transfer details shown next';

  @override
  String get sub_method_cash => 'Cash at partner';

  @override
  String get sub_method_cash_desc => 'Selected partner locations';

  @override
  String get sub_payment_ref_label => 'PAYMENT REFERENCE';

  @override
  String get sub_payment_ref_help =>
      'Please include this reference with your transfer so we can confirm it quickly.';

  @override
  String get sub_upload_receipt => 'Upload receipt';

  @override
  String get sub_upload_title => 'Upload payment receipt';

  @override
  String get sub_upload_formats => 'JPG, PNG or PDF';

  @override
  String get sub_waiting_title => 'Waiting for confirmation';

  @override
  String get sub_waiting_body =>
      'Most payments are reviewed within one business day.';

  @override
  String get sub_submit_button => 'Submit request';

  @override
  String get requests_title => 'Requests';

  @override
  String get requests_tab_received => 'Received';

  @override
  String get requests_tab_sent => 'Sent';

  @override
  String get requests_caught_up => 'You\'re all caught up';

  @override
  String requests_item_title(String type, String animalName) {
    return '$type request - $animalName';
  }

  @override
  String get adopt_req_title => 'Send a request';

  @override
  String get adopt_req_sent => 'Request sent';

  @override
  String get adopt_req_adopt => 'Adopt';

  @override
  String get adopt_req_foster => 'Foster';

  @override
  String get adopt_req_housing_label => 'Your housing';

  @override
  String get adopt_req_housing_apartment => 'Apartment';

  @override
  String get adopt_req_housing_house => 'House with garden';

  @override
  String get adopt_req_housing_shared => 'Shared home';

  @override
  String get adopt_req_housing_other => 'Other';

  @override
  String get adopt_req_pets_label => 'Do you have other pets?';

  @override
  String get adopt_req_pets_none => 'No other pets';

  @override
  String get adopt_req_pets_cats => 'Yes, cats';

  @override
  String get adopt_req_pets_dogs => 'Yes, dogs';

  @override
  String get adopt_req_pets_other => 'Yes, other pets';

  @override
  String get adopt_req_exp_label => 'Animal care experience';

  @override
  String get adopt_req_exp_first => 'First-time pet parent';

  @override
  String get adopt_req_exp_some => 'Some experience';

  @override
  String get adopt_req_exp_experienced => 'Experienced owner';

  @override
  String get adopt_req_message_label => 'Message to the shelter';

  @override
  String adopt_req_message_hint(String name) {
    return 'Tell them why $name would be happy with you...';
  }

  @override
  String get adopt_req_note_title => 'A thoughtful note helps.';

  @override
  String get adopt_req_note_body =>
      'Share your routine, household and what kind of home you can offer.';

  @override
  String get adopt_req_submit => 'Send request';

  @override
  String get animal_in_your_wilaya => 'In your wilaya';

  @override
  String animal_distance_km(String distance) {
    return '$distance km';
  }

  @override
  String get messages_title => 'Messages';

  @override
  String get messages_search_hint => 'Search messages...';

  @override
  String get messages_empty => 'No conversations yet.';

  @override
  String get messages_search_empty => 'No conversations match your search.';

  @override
  String get messages_load_error => 'Could not load conversations.';

  @override
  String get messages_retry => 'Try again';

  @override
  String get chat_open_failed => 'Sign in to chat, or choose another user.';

  @override
  String get chat_send_failed => 'Could not send message.';

  @override
  String get chat_empty => 'No messages yet. Say hello!';

  @override
  String get chat_load_error => 'Could not load messages.';

  @override
  String get chat_input_hint => 'Write a message...';

  @override
  String get chat_today => 'Today';

  @override
  String get details_message_owner => 'Message owner';

  @override
  String get details_edit => 'Edit';

  @override
  String get adopt_req_own_animal =>
      'You cannot send a request for your own animal.';

  @override
  String get notifications_chat_fallback => 'Conversation';

  @override
  String get notifications_chat_unavailable =>
      'Could not open this conversation.';

  @override
  String get reset_password_title => 'Reset password';

  @override
  String get reset_password_subtitle =>
      'Enter your email and we will send you a password reset link.';

  @override
  String get reset_password_button => 'Send reset link';

  @override
  String get reset_password_generic_sent =>
      'If an account exists for this email, a reset link was sent.';

  @override
  String get delete_account_title => 'Delete account?';

  @override
  String get delete_account_message =>
      'This permanently removes your profile, saved animals, notifications, and private data, marks your listings as deleted, and cancels your requests. Enter your password to confirm.';

  @override
  String get delete_account_password_hint => 'Enter your password';

  @override
  String get delete_account_cancel => 'Cancel';

  @override
  String get delete_account_confirm => 'Delete';

  @override
  String get verify_email_title => 'Verify your email';

  @override
  String verify_email_subtitle(String email) {
    return 'We sent a verification link to $email. Open it to activate your account.';
  }

  @override
  String get verify_email_spam_hint =>
      'If you do not see it, check your spam or junk folder.';

  @override
  String get verify_email_check_button => 'I verified my email';

  @override
  String get verify_email_not_yet =>
      'Your email is not verified yet. Please open the link in your inbox.';

  @override
  String get verify_email_verified => 'Email verified!';

  @override
  String get verify_email_resend_button => 'Resend email';

  @override
  String verify_email_resend_cooldown(int seconds) {
    return 'Resend email (${seconds}s)';
  }

  @override
  String get verify_email_sign_out => 'Sign out';

  @override
  String get verify_email_sign_out_msg => 'Are you sure you want to sign out?';

  @override
  String get delete_account_error_wrong_password =>
      'Wrong password. Please try again.';

  @override
  String get delete_account_error_offline =>
      'No internet connection. Please try again when online.';

  @override
  String get delete_account_error_recent_login =>
      'Please sign in again to delete your account.';

  @override
  String get delete_account_error_too_many =>
      'Too many attempts. Please wait and try again.';

  @override
  String get delete_account_error_generic =>
      'Could not delete your account. Please try again.';

  @override
  String get directory_load_error => 'Could not load the directory.';

  @override
  String get directory_no_phone => 'Phone number not available.';

  @override
  String get offline_banner => 'You are offline';

  @override
  String get age_unit_months => 'Months';

  @override
  String get age_unit_years => 'Years';

  @override
  String age_months_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String age_years_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String age_months_decimal(String value) {
    return '$value months';
  }

  @override
  String age_years_decimal(String value) {
    return '$value years';
  }

  @override
  String get age_error_required => 'Please enter the age.';

  @override
  String get age_error_invalid =>
      'Enter a valid positive number (max 1 decimal).';

  @override
  String get age_error_out_of_range =>
      'Age must be between 1–99 months or up to 30 years.';

  @override
  String get splash_tagline => 'One Network,\nCountless Second Chances';

  @override
  String get splash_tap_to_continue => 'Tap anywhere to continue';

  @override
  String get urgent_title => 'Animals in need of help';

  @override
  String urgent_waiting_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count animals are waiting for you',
      one: '1 animal is waiting for you',
      zero: 'No animals are waiting right now',
    );
    return '$_temp0';
  }

  @override
  String get urgent_empty => 'No animals in this category.';

  @override
  String get urgent_chip_injured => 'Injured';

  @override
  String card_waiting_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Waiting $count days',
      one: 'Waiting 1 day',
      zero: 'Waiting since today',
    );
    return '$_temp0';
  }

  @override
  String get card_help_now => 'Help now';

  @override
  String get status_available => 'Available';

  @override
  String get status_pending => 'Pending';

  @override
  String get status_urgent => 'Urgent';

  @override
  String get status_adopted => 'Adopted';

  @override
  String get condition_injured => 'Injured';

  @override
  String get condition_abandoned => 'Abandoned';

  @override
  String get shelter_verified_shelter => 'Verified shelter';

  @override
  String get shelter_verified_vet => 'Verified vet';

  @override
  String get shelter_verified_store => 'Verified store';

  @override
  String get shelter_message_shelter => 'Message shelter';

  @override
  String get shelter_message_clinic => 'Message clinic';

  @override
  String get shelter_message_store => 'Message store';

  @override
  String get shelter_phone => 'Phone';

  @override
  String get shelter_not_shared => 'Not shared';

  @override
  String get shelter_hours => 'Hours';

  @override
  String get shelter_not_set => 'Not set';

  @override
  String get shelter_about_us => 'About us';

  @override
  String get shelter_no_description => 'No description yet.';

  @override
  String get shelter_animals_in_care => 'Animals in our care';

  @override
  String shelter_listings_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings',
      one: '1 listing',
      zero: '0 listings',
    );
    return '$_temp0';
  }

  @override
  String get shelter_no_animals => 'No animals listed right now.';

  @override
  String get notifications_title => 'Notifications';

  @override
  String get notifications_mark_all_read => 'Mark all read';

  @override
  String get notifications_load_error => 'Could not load notifications';

  @override
  String get notifications_empty => 'No notifications yet';

  @override
  String get notifications_today => 'Today';

  @override
  String get notifications_earlier => 'Earlier';

  @override
  String get notifications_footer_title => 'That\'s all for now';

  @override
  String get notifications_footer_subtitle =>
      'This little one is keeping watch.';

  @override
  String get chat_attachments => 'Attachments';

  @override
  String get coming_soon_generic => 'Coming soon';

  @override
  String coming_soon_feature(String feature) {
    return '$feature - coming soon';
  }

  @override
  String get animals_load_error => 'Could not load animals.';

  @override
  String dashboard_plus_renews(String date) {
    return 'Unlimited animals · Renews $date';
  }

  @override
  String get manage_title => 'Manage subscription';

  @override
  String get manage_status_active => 'Active';

  @override
  String get manage_status_pending => 'Request waiting for approval';

  @override
  String get manage_status_expired => 'Expired';

  @override
  String get manage_status_rejected => 'Request rejected';

  @override
  String get manage_status_none => 'No subscription';

  @override
  String manage_renews_on(String date) {
    return 'Renews on $date';
  }

  @override
  String manage_ended_on(String date) {
    return 'Ended on $date';
  }

  @override
  String get manage_renew => 'Renew subscription';

  @override
  String get report_title => 'Report listing';

  @override
  String get report_cancel => 'Cancel';

  @override
  String get report_subtitle =>
      'Your report is confidential. Help us understand what\'s wrong.';

  @override
  String get report_reason_fake => 'Fake listing';

  @override
  String get report_reason_wrong => 'Wrong information';

  @override
  String get report_reason_inappropriate => 'Inappropriate content';

  @override
  String get report_reason_other => 'Other';

  @override
  String get report_details_label => 'More details (optional)';

  @override
  String get report_details_hint => 'Tell us what you noticed...';

  @override
  String get report_send => 'Send report';

  @override
  String get report_sent => 'Report sent';

  @override
  String get report_queued => 'You are offline. The report will be sent later.';

  @override
  String get report_sign_in => 'Please sign in to report';

  @override
  String get report_failed => 'Could not send the report';

  @override
  String get legal_terms_t1 => 'Using PetNet';

  @override
  String get legal_terms_b1 =>
      'PetNet connects shelters, owners and adopters in Algeria. It is a student project.';

  @override
  String get legal_terms_t2 => 'Your listings';

  @override
  String get legal_terms_b2 =>
      'Post only animals in your care, with true information and your own photos. Selling animals is not allowed.';

  @override
  String get legal_terms_t3 => 'Adoption and foster';

  @override
  String get legal_terms_b3 =>
      'PetNet does not take part in the agreement between users and does not guarantee an animal’s health or a user’s conduct. Meet and check before you decide.';

  @override
  String get legal_terms_t4 => 'Community Plus';

  @override
  String get legal_terms_b4 =>
      'Payment is simulated in this version. An administrator approves each request.';

  @override
  String get legal_terms_t5 => 'Misuse';

  @override
  String get legal_terms_b5 =>
      'Listings or accounts that break these terms may be removed.';

  @override
  String get legal_privacy_t1 => 'What we collect';

  @override
  String get legal_privacy_b1 =>
      'Name, email, phone, wilaya, avatar, your listings and photos, requests, messages, reports, payment receipts you upload and a notification token.';

  @override
  String get legal_privacy_t2 => 'Who can see it';

  @override
  String get legal_privacy_b2 =>
      'Signed-in users see your public profile and listings. Owners and shelters also show a contact phone. Your private email, phone and token are readable only by you and the project administrators.';

  @override
  String get legal_privacy_t3 => 'Where it is stored';

  @override
  String get legal_privacy_b3 =>
      'On Google Firebase, with a copy on your phone for offline use. We never sell your data.';

  @override
  String get legal_privacy_t4 => 'Deleting your account';

  @override
  String get legal_privacy_b4 =>
      'You can delete your account in the app. Your profile is removed and your listings are hidden. Messages already sent may remain visible to the other person.';

  @override
  String get share_with_friends => 'Share with friends';

  @override
  String share_animal_text(String name) {
    return 'Meet $name, looking for a loving home on PetNet!';
  }

  @override
  String get share_failed => 'Could not open sharing';

  @override
  String get contact_email_subject => 'PetNet - Contact';

  @override
  String contact_email_failed(String address) {
    return 'No email app found. Write to $address';
  }

  @override
  String get tr_name => 'Enter your full name';

  @override
  String get tr_name3 => 'Use at least 3 letters';

  @override
  String get tr_email => 'Enter your email';

  @override
  String get tr_email_bad => 'Enter a valid email';

  @override
  String get tr_password => 'Enter your password';

  @override
  String get tr_phone => 'Use 10 digits, like 0550123456';

  @override
  String get tr_location => 'Enter your location';

  @override
  String get tr_generic => 'Something went wrong, try again';

  @override
  String get tr_offline => 'No internet connection';

  @override
  String get tr_signin => 'Please sign in first';

  @override
  String get tr_animal_name => 'Enter the animal\'s name';

  @override
  String get tr_age => 'Enter a name and an age like \"2 years\"';

  @override
  String get tr_photo => 'Add at least one photo';

  @override
  String tr_limit(Object count) {
    return 'You reached $count animals';
  }

  @override
  String get tr_posted => 'Animal posted';

  @override
  String get tr_post_fail => 'Could not post the animal';

  @override
  String get tr_not_found => 'Animal not found';

  @override
  String get tr_deleted => 'Animal deleted';

  @override
  String get tr_delete_fail => 'Could not delete the animal';

  @override
  String get tr_adopted => 'Marked as adopted';

  @override
  String get tr_listing_ok => 'Listing updated';

  @override
  String get tr_connection => 'Check your connection and try again';

  @override
  String get tr_profile_ok => 'Profile updated';

  @override
  String get tr_profile_none => 'Profile not found';

  @override
  String get tr_profile_fail => 'Could not save the profile';

  @override
  String get tr_data_ok => 'Your data was deleted';

  @override
  String get tr_data_fail => 'Could not delete your data';

  @override
  String get tr_setting_fail => 'Could not save the setting';

  @override
  String get tr_req_none => 'Request not found';

  @override
  String get tr_req_accepted => 'Request accepted';

  @override
  String get tr_req_declined => 'Request declined';

  @override
  String get tr_req_fail => 'Could not update the request';

  @override
  String get tr_req_send_fail => 'Could not send the request';

  @override
  String get tr_req_type => 'Choose Adopt or Foster';

  @override
  String get tr_req_login => 'Please sign in to send a request';

  @override
  String get tr_no_owner => 'This animal has no owner account';

  @override
  String get tr_own => 'This is your own animal';

  @override
  String tr_pending_dup(Object name) {
    return 'You already have a pending request for $name';
  }

  @override
  String get tr_req_sent => 'Request sent';

  @override
  String get tr_saved => 'Saved';

  @override
  String get tr_unsaved => 'Removed from saved';

  @override
  String get tr_dialer => 'Could not open the dialer';

  @override
  String get tr_whatsapp => 'Could not open WhatsApp';

  @override
  String get tr_mail => 'Could not open an email app';

  @override
  String get tr_gallery => 'Could not open the gallery';

  @override
  String get tr_receipt_big =>
      'Receipt must be 200 KB or smaller. Please choose a smaller image.';

  @override
  String get tr_receipt_fail => 'Could not pick the receipt image.';

  @override
  String get tr_sub_fail =>
      'Could not submit subscription request. Check your connection.';

  @override
  String get tr_cancel => 'Cancel';

  @override
  String get tr_confirm => 'Confirm';

  @override
  String get tr_delete => 'Delete';

  @override
  String get tr_adoption => 'Adoption';

  @override
  String get tr_foster => 'Foster';

  @override
  String tr_for_animal(Object name) {
    return 'for $name';
  }

  @override
  String get tr_new => 'New';

  @override
  String get tr_decline => 'Decline';

  @override
  String get tr_accept => 'Accept';

  @override
  String get tr_accepted => 'Accepted';

  @override
  String get tr_declined => 'Declined';

  @override
  String get tr_no_requests => 'No requests yet';

  @override
  String get tr_limit_body =>
      'Mark one as adopted or remove one to post a new animal.';

  @override
  String get tr_go_animals => 'Go to my animals';

  @override
  String get tr_close => 'Close';

  @override
  String get tr_published => 'LISTING PUBLISHED';

  @override
  String tr_now_on(Object name) {
    return '$name is now on PetNet!';
  }

  @override
  String get tr_live =>
      'Your post is live. We hope the perfect family finds them very soon.';

  @override
  String get tr_view_post => 'View post';

  @override
  String get tr_back_home => 'Back to home';

  @override
  String get tr_edit_listing => 'Edit listing';

  @override
  String get tr_mark_adopted => 'Mark as adopted';

  @override
  String get tr_f_name => 'Name';

  @override
  String get tr_f_age => 'Age';

  @override
  String get tr_f_notes => 'Notes';

  @override
  String get tr_replace => 'Replace photos';

  @override
  String tr_new_photos(Object count) {
    return '$count / 3 new photos';
  }

  @override
  String get tr_save => 'Save';

  @override
  String get tr_my_animals => 'My animals';

  @override
  String get tr_load_fail => 'Could not load your animals';

  @override
  String get tr_retry => 'Retry';

  @override
  String get tr_none_posted => 'You have not posted any animal yet.';

  @override
  String tr_delete_q(Object name) {
    return 'Delete $name?';
  }

  @override
  String get tr_no_undo => 'This cannot be undone.';

  @override
  String get tr_urgent => 'Urgent';

  @override
  String get tr_sub_active => 'Active subscription';

  @override
  String get tr_sub_rejected =>
      'Previous request was rejected. You can submit a new one.';

  @override
  String get tr_sub_pending => 'Request pending admin approval';

  @override
  String get tr_receipt_ok => 'Receipt attached';

  @override
  String tr_tap_change(Object size) {
    return '$size KB — tap to change';
  }

  @override
  String get tr_sending => 'Submitting...';

  @override
  String get tr_password_min_8 => 'Password must be at least 8 characters';

  @override
  String get tr_role_invalid => 'Please choose a valid role';

  @override
  String get tr_wilaya_required => 'Choose your wilaya';

  @override
  String get tr_account_created => 'Account created';

  @override
  String get tr_signed_in => 'Signed in';

  @override
  String get tr_signed_out => 'Signed out';

  @override
  String get tr_wrong_credentials => 'Wrong email or password';

  @override
  String get tr_email_in_use => 'This email is already registered';

  @override
  String get tr_weak_password => 'Password is too weak';

  @override
  String get tr_verify_email_sent => 'Verification email sent';

  @override
  String get tr_verify_email_too_many =>
      'Too many requests. Please wait before resending.';

  @override
  String get tr_verify_email_fail => 'Could not send verification email';

  @override
  String get tr_reset_email_sent =>
      'If an account exists for this email, a reset link was sent.';

  @override
  String get tr_account_deleted => 'Account deleted';

  @override
  String get tr_wrong_password => 'Wrong password';

  @override
  String get tr_recent_login => 'Please sign in again to delete your account';

  @override
  String get tr_too_many_attempts => 'Too many attempts, try again later';

  @override
  String get tr_species_required => 'Please choose a species.';

  @override
  String get tr_age_required => 'Please enter an age.';

  @override
  String get tr_distance_negative => 'Distance cannot be negative.';

  @override
  String get tr_signin_post => 'Please sign in to post an animal.';

  @override
  String get tr_animal_id_invalid => 'Invalid animal id.';

  @override
  String get tr_saved_update_fail => 'Could not update saved animals.';

  @override
  String get tr_conv_id_invalid => 'Invalid conversation id.';

  @override
  String get tr_conv_mark_read_fail => 'Could not mark conversation as read.';

  @override
  String get tr_msg_empty => 'Message cannot be empty.';

  @override
  String get tr_msg_too_long => 'Message is too long (max 1000 chars).';

  @override
  String get tr_conv_not_participant =>
      'Not a participant in this conversation.';

  @override
  String get tr_msg_send_fail => 'Could not send message.';

  @override
  String get tr_animals_load_fail => 'Could not load animals.';

  @override
  String get tr_animals_search_fail => 'Could not search animals.';

  @override
  String get tr_saved_load_fail => 'Could not load saved animals.';

  @override
  String get tr_conv_load_fail => 'Could not load conversations.';

  @override
  String get tr_msg_load_fail => 'Could not load messages.';

  @override
  String get tr_notif_load_fail => 'Could not load notifications.';

  @override
  String get tr_directory_load_fail => 'Could not load directory.';
}
