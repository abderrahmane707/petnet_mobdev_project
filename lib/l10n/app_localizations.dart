import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @welcome_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome to PetNet'**
  String get welcome_title;

  /// No description provided for @welcome_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get welcome_subtitle;

  /// No description provided for @welcome_lang_en_caption.
  ///
  /// In en, this message translates to:
  /// **'English · LTR'**
  String get welcome_lang_en_caption;

  /// No description provided for @welcome_lang_ar_caption.
  ///
  /// In en, this message translates to:
  /// **'Arabic · RTL'**
  String get welcome_lang_ar_caption;

  /// No description provided for @welcome_lang_fr_caption.
  ///
  /// In en, this message translates to:
  /// **'French · LTR'**
  String get welcome_lang_fr_caption;

  /// No description provided for @welcome_slide1_title.
  ///
  /// In en, this message translates to:
  /// **'A home is waiting'**
  String get welcome_slide1_title;

  /// No description provided for @welcome_slide1_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover loving animals near you, ready for their second chance.'**
  String get welcome_slide1_subtitle;

  /// No description provided for @welcome_slide2_title.
  ///
  /// In en, this message translates to:
  /// **'Every request counts'**
  String get welcome_slide2_title;

  /// No description provided for @welcome_slide2_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a thoughtful message and meet them in a safe, simple way.'**
  String get welcome_slide2_subtitle;

  /// No description provided for @welcome_slide3_title.
  ///
  /// In en, this message translates to:
  /// **'A caring community'**
  String get welcome_slide3_title;

  /// No description provided for @welcome_slide3_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Shelters, vets and animal lovers across Algeria, together.'**
  String get welcome_slide3_subtitle;

  /// No description provided for @welcome_get_started.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get welcome_get_started;

  /// No description provided for @login_title.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get login_title;

  /// No description provided for @login_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your new friend might be waiting.'**
  String get login_subtitle;

  /// No description provided for @login_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get login_email_label;

  /// No description provided for @login_email_hint.
  ///
  /// In en, this message translates to:
  /// **'hello@example.com'**
  String get login_email_hint;

  /// No description provided for @login_email_required.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get login_email_required;

  /// No description provided for @login_email_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get login_email_invalid;

  /// No description provided for @login_password_label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get login_password_label;

  /// No description provided for @login_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get login_password_hint;

  /// No description provided for @login_password_required.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get login_password_required;

  /// No description provided for @login_forgot_password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get login_forgot_password;

  /// No description provided for @login_password_reset_feature.
  ///
  /// In en, this message translates to:
  /// **'Password reset'**
  String get login_password_reset_feature;

  /// No description provided for @login_sign_in_button.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login_sign_in_button;

  /// No description provided for @login_new_to_petnet.
  ///
  /// In en, this message translates to:
  /// **'New to PetNet?'**
  String get login_new_to_petnet;

  /// No description provided for @login_create_account_link.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get login_create_account_link;

  /// No description provided for @login_fix_fields.
  ///
  /// In en, this message translates to:
  /// **'Please fix the highlighted fields'**
  String get login_fix_fields;

  /// No description provided for @signup_title.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signup_title;

  /// No description provided for @signup_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Join Algeria\'s caring animal community.'**
  String get signup_subtitle;

  /// No description provided for @signup_name_label.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get signup_name_label;

  /// No description provided for @signup_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get signup_name_hint;

  /// No description provided for @signup_name_required.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get signup_name_required;

  /// No description provided for @signup_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signup_email_label;

  /// No description provided for @signup_email_hint.
  ///
  /// In en, this message translates to:
  /// **'hello@example.com'**
  String get signup_email_hint;

  /// No description provided for @signup_email_required.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get signup_email_required;

  /// No description provided for @signup_email_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get signup_email_invalid;

  /// No description provided for @signup_password_label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signup_password_label;

  /// No description provided for @signup_password_hint.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get signup_password_hint;

  /// No description provided for @signup_password_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a password'**
  String get signup_password_required;

  /// No description provided for @signup_password_min_length.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get signup_password_min_length;

  /// No description provided for @signup_wilaya_label.
  ///
  /// In en, this message translates to:
  /// **'Wilaya'**
  String get signup_wilaya_label;

  /// No description provided for @signup_wilaya_hint.
  ///
  /// In en, this message translates to:
  /// **'Select your wilaya'**
  String get signup_wilaya_hint;

  /// No description provided for @signup_wilaya_picker_title.
  ///
  /// In en, this message translates to:
  /// **'Select your wilaya'**
  String get signup_wilaya_picker_title;

  /// No description provided for @signup_wilaya_required.
  ///
  /// In en, this message translates to:
  /// **'Choose your wilaya'**
  String get signup_wilaya_required;

  /// No description provided for @signup_joining_as.
  ///
  /// In en, this message translates to:
  /// **'I am joining as'**
  String get signup_joining_as;

  /// No description provided for @signup_role_adopter_title.
  ///
  /// In en, this message translates to:
  /// **'Adopter'**
  String get signup_role_adopter_title;

  /// No description provided for @signup_role_adopter_desc.
  ///
  /// In en, this message translates to:
  /// **'I want to adopt or foster an animal.'**
  String get signup_role_adopter_desc;

  /// No description provided for @signup_role_adopter_tag.
  ///
  /// In en, this message translates to:
  /// **'Browse, request, save.'**
  String get signup_role_adopter_tag;

  /// No description provided for @signup_role_owner_title.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get signup_role_owner_title;

  /// No description provided for @signup_role_owner_desc.
  ///
  /// In en, this message translates to:
  /// **'I must rehome my pet.'**
  String get signup_role_owner_desc;

  /// No description provided for @signup_role_owner_tag.
  ///
  /// In en, this message translates to:
  /// **'Up to 5 animals, free.'**
  String get signup_role_owner_tag;

  /// No description provided for @signup_role_shelter_title.
  ///
  /// In en, this message translates to:
  /// **'Shelter / Rescuer'**
  String get signup_role_shelter_title;

  /// No description provided for @signup_role_shelter_desc.
  ///
  /// In en, this message translates to:
  /// **'I run a shelter or rescue.'**
  String get signup_role_shelter_desc;

  /// No description provided for @signup_role_shelter_tag.
  ///
  /// In en, this message translates to:
  /// **'2 free animals, subscribe for 3 or more.'**
  String get signup_role_shelter_tag;

  /// No description provided for @signup_create_button.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signup_create_button;

  /// No description provided for @signup_already_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get signup_already_account;

  /// No description provided for @signup_sign_in_link.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signup_sign_in_link;

  /// No description provided for @signup_fix_fields.
  ///
  /// In en, this message translates to:
  /// **'Please fix the highlighted fields'**
  String get signup_fix_fields;

  /// No description provided for @home_welcome_default.
  ///
  /// In en, this message translates to:
  /// **'Welcome to PetNet'**
  String get home_welcome_default;

  /// No description provided for @home_welcome_name.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String home_welcome_name(String name);

  /// No description provided for @home_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search animals, shelters, vets'**
  String get home_search_hint;

  /// No description provided for @home_chip_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get home_chip_all;

  /// No description provided for @home_chip_dogs.
  ///
  /// In en, this message translates to:
  /// **'Dogs'**
  String get home_chip_dogs;

  /// No description provided for @home_chip_cats.
  ///
  /// In en, this message translates to:
  /// **'Cats'**
  String get home_chip_cats;

  /// No description provided for @home_chip_birds.
  ///
  /// In en, this message translates to:
  /// **'Birds'**
  String get home_chip_birds;

  /// No description provided for @home_chip_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get home_chip_other;

  /// No description provided for @home_urgent_title.
  ///
  /// In en, this message translates to:
  /// **'Animals in need of help'**
  String get home_urgent_title;

  /// No description provided for @home_urgent_empty.
  ///
  /// In en, this message translates to:
  /// **'No urgent animals in this category.'**
  String get home_urgent_empty;

  /// No description provided for @home_nearby_title.
  ///
  /// In en, this message translates to:
  /// **'Near you'**
  String get home_nearby_title;

  /// No description provided for @home_nearby_empty.
  ///
  /// In en, this message translates to:
  /// **'No animals near you in this category.'**
  String get home_nearby_empty;

  /// No description provided for @home_see_all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get home_see_all;

  /// No description provided for @home_retry_button.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get home_retry_button;

  /// No description provided for @home_error_load.
  ///
  /// In en, this message translates to:
  /// **'Could not load animals.'**
  String get home_error_load;

  /// No description provided for @nav_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get nav_home;

  /// No description provided for @nav_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get nav_search;

  /// No description provided for @nav_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get nav_saved;

  /// No description provided for @nav_post.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get nav_post;

  /// No description provided for @nav_requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get nav_requests;

  /// No description provided for @nav_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get nav_profile;

  /// No description provided for @search_title.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search_title;

  /// No description provided for @search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or breed'**
  String get search_hint;

  /// No description provided for @search_eyebrow.
  ///
  /// In en, this message translates to:
  /// **'A FRIEND IS WAITING'**
  String get search_eyebrow;

  /// No description provided for @search_result_one.
  ///
  /// In en, this message translates to:
  /// **'1 animal found'**
  String get search_result_one;

  /// No description provided for @search_results_many.
  ///
  /// In en, this message translates to:
  /// **'{count} animals found'**
  String search_results_many(int count);

  /// No description provided for @search_sort_nearest.
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get search_sort_nearest;

  /// No description provided for @search_sort_farthest.
  ///
  /// In en, this message translates to:
  /// **'Farthest'**
  String get search_sort_farthest;

  /// No description provided for @search_sort_name.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get search_sort_name;

  /// No description provided for @search_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No animals match your search'**
  String get search_empty_title;

  /// No description provided for @search_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Try adjusting your filters or search term.'**
  String get search_empty_subtitle;

  /// No description provided for @search_clear_filters.
  ///
  /// In en, this message translates to:
  /// **'Clear all filters'**
  String get search_clear_filters;

  /// No description provided for @search_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get search_retry;

  /// No description provided for @filters_title.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters_title;

  /// No description provided for @filters_reset_all.
  ///
  /// In en, this message translates to:
  /// **'Reset all'**
  String get filters_reset_all;

  /// No description provided for @filters_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or breed'**
  String get filters_search_hint;

  /// No description provided for @filters_tab_animals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get filters_tab_animals;

  /// No description provided for @filters_tab_organizations.
  ///
  /// In en, this message translates to:
  /// **'Organizations'**
  String get filters_tab_organizations;

  /// No description provided for @filters_species_title.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get filters_species_title;

  /// No description provided for @filters_species_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filters_species_all;

  /// No description provided for @filters_species_dogs.
  ///
  /// In en, this message translates to:
  /// **'Dogs'**
  String get filters_species_dogs;

  /// No description provided for @filters_species_cats.
  ///
  /// In en, this message translates to:
  /// **'Cats'**
  String get filters_species_cats;

  /// No description provided for @filters_species_birds.
  ///
  /// In en, this message translates to:
  /// **'Birds'**
  String get filters_species_birds;

  /// No description provided for @filters_species_rabbits.
  ///
  /// In en, this message translates to:
  /// **'Rabbits'**
  String get filters_species_rabbits;

  /// No description provided for @filters_species_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get filters_species_other;

  /// No description provided for @filters_age_title.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get filters_age_title;

  /// No description provided for @filters_age_baby.
  ///
  /// In en, this message translates to:
  /// **'Baby · under 6 months'**
  String get filters_age_baby;

  /// No description provided for @filters_age_young.
  ///
  /// In en, this message translates to:
  /// **'Young'**
  String get filters_age_young;

  /// No description provided for @filters_age_adult.
  ///
  /// In en, this message translates to:
  /// **'Adult'**
  String get filters_age_adult;

  /// No description provided for @filters_age_senior.
  ///
  /// In en, this message translates to:
  /// **'Senior'**
  String get filters_age_senior;

  /// No description provided for @filters_age_range_label.
  ///
  /// In en, this message translates to:
  /// **'Chosen range'**
  String get filters_age_range_label;

  /// No description provided for @filters_age_range_value.
  ///
  /// In en, this message translates to:
  /// **'{min} - {max} years'**
  String filters_age_range_value(int min, int max);

  /// No description provided for @filters_age_max_label.
  ///
  /// In en, this message translates to:
  /// **'15 years'**
  String get filters_age_max_label;

  /// No description provided for @filters_sex_title.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get filters_sex_title;

  /// No description provided for @filters_sex_any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filters_sex_any;

  /// No description provided for @filters_sex_male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get filters_sex_male;

  /// No description provided for @filters_sex_female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get filters_sex_female;

  /// No description provided for @filters_size_title.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get filters_size_title;

  /// No description provided for @filters_size_any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filters_size_any;

  /// No description provided for @filters_size_small.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get filters_size_small;

  /// No description provided for @filters_size_medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get filters_size_medium;

  /// No description provided for @filters_size_large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get filters_size_large;

  /// No description provided for @filters_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filters_reset;

  /// No description provided for @filters_show_one_result.
  ///
  /// In en, this message translates to:
  /// **'Show 1 result'**
  String get filters_show_one_result;

  /// No description provided for @filters_show_results.
  ///
  /// In en, this message translates to:
  /// **'Show {count} results'**
  String filters_show_results(int count);

  /// No description provided for @details_share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get details_share;

  /// No description provided for @details_health.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get details_health;

  /// No description provided for @details_temperament.
  ///
  /// In en, this message translates to:
  /// **'Temperament'**
  String get details_temperament;

  /// No description provided for @details_story_her.
  ///
  /// In en, this message translates to:
  /// **'Her story'**
  String get details_story_her;

  /// No description provided for @details_story_his.
  ///
  /// In en, this message translates to:
  /// **'His story'**
  String get details_story_his;

  /// No description provided for @details_story_their.
  ///
  /// In en, this message translates to:
  /// **'Their story'**
  String get details_story_their;

  /// No description provided for @details_send_request.
  ///
  /// In en, this message translates to:
  /// **'Send a request'**
  String get details_send_request;

  /// No description provided for @saved_title.
  ///
  /// In en, this message translates to:
  /// **'Saved animals'**
  String get saved_title;

  /// No description provided for @saved_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get saved_retry;

  /// No description provided for @saved_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No saved animals yet'**
  String get saved_empty_title;

  /// No description provided for @saved_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on an animal to save it here.'**
  String get saved_empty_subtitle;

  /// No description provided for @directory_title.
  ///
  /// In en, this message translates to:
  /// **'Community directory'**
  String get directory_title;

  /// No description provided for @directory_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search organizations...'**
  String get directory_search_hint;

  /// No description provided for @directory_tab_shelters.
  ///
  /// In en, this message translates to:
  /// **'Shelters'**
  String get directory_tab_shelters;

  /// No description provided for @directory_tab_vets.
  ///
  /// In en, this message translates to:
  /// **'Vets'**
  String get directory_tab_vets;

  /// No description provided for @directory_tab_pet_stores.
  ///
  /// In en, this message translates to:
  /// **'Pet stores'**
  String get directory_tab_pet_stores;

  /// No description provided for @directory_empty.
  ///
  /// In en, this message translates to:
  /// **'No organizations match your search.'**
  String get directory_empty;

  /// No description provided for @directory_trusted_title.
  ///
  /// In en, this message translates to:
  /// **'Trusted community partners'**
  String get directory_trusted_title;

  /// No description provided for @directory_trusted_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Professional profiles are reviewed by PetNet.'**
  String get directory_trusted_subtitle;

  /// No description provided for @directory_verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get directory_verified;

  /// No description provided for @profile_title.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profile_title;

  /// No description provided for @profile_load_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load profile'**
  String get profile_load_error;

  /// No description provided for @profile_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get profile_retry;

  /// No description provided for @profile_try_again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get profile_try_again;

  /// No description provided for @profile_edit_button.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profile_edit_button;

  /// No description provided for @profile_edit_my_button.
  ///
  /// In en, this message translates to:
  /// **'Edit my profile'**
  String get profile_edit_my_button;

  /// No description provided for @profile_role_adopter.
  ///
  /// In en, this message translates to:
  /// **'Animal lover'**
  String get profile_role_adopter;

  /// No description provided for @profile_role_owner.
  ///
  /// In en, this message translates to:
  /// **'Animal owner'**
  String get profile_role_owner;

  /// No description provided for @profile_role_shelter.
  ///
  /// In en, this message translates to:
  /// **'Verified shelter'**
  String get profile_role_shelter;

  /// No description provided for @profile_tab_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved animals'**
  String get profile_tab_saved;

  /// No description provided for @profile_tab_requests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get profile_tab_requests;

  /// No description provided for @profile_recent_requests.
  ///
  /// In en, this message translates to:
  /// **'Recent requests'**
  String get profile_recent_requests;

  /// No description provided for @profile_saved_empty_title.
  ///
  /// In en, this message translates to:
  /// **'No saved animals yet'**
  String get profile_saved_empty_title;

  /// No description provided for @profile_saved_empty_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on an animal to save it here.'**
  String get profile_saved_empty_subtitle;

  /// No description provided for @profile_my_animals_title.
  ///
  /// In en, this message translates to:
  /// **'My animals'**
  String get profile_my_animals_title;

  /// No description provided for @profile_animals_posted.
  ///
  /// In en, this message translates to:
  /// **'Animals posted'**
  String get profile_animals_posted;

  /// No description provided for @profile_limit_reached.
  ///
  /// In en, this message translates to:
  /// **'You reached the limit of {limit} animals'**
  String profile_limit_reached(int limit);

  /// No description provided for @profile_remaining_one.
  ///
  /// In en, this message translates to:
  /// **'You can post 1 more animal'**
  String get profile_remaining_one;

  /// No description provided for @profile_remaining_many.
  ///
  /// In en, this message translates to:
  /// **'You can post {count} more animals'**
  String profile_remaining_many(int count);

  /// No description provided for @profile_my_animals_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load your animals'**
  String get profile_my_animals_error;

  /// No description provided for @profile_my_animals_empty.
  ///
  /// In en, this message translates to:
  /// **'You have not posted any animal yet.'**
  String get profile_my_animals_empty;

  /// No description provided for @profile_post_animal.
  ///
  /// In en, this message translates to:
  /// **'Post an animal'**
  String get profile_post_animal;

  /// No description provided for @profile_delete_title.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String profile_delete_title(String name);

  /// No description provided for @profile_delete_message.
  ///
  /// In en, this message translates to:
  /// **'This listing will be removed for everyone. This cannot be undone.'**
  String get profile_delete_message;

  /// No description provided for @profile_delete_confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get profile_delete_confirm;

  /// No description provided for @profile_animal_details_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load animal details.'**
  String get profile_animal_details_error;

  /// No description provided for @profile_no_description.
  ///
  /// In en, this message translates to:
  /// **'No description added yet.'**
  String get profile_no_description;

  /// No description provided for @profile_contact_shelter.
  ///
  /// In en, this message translates to:
  /// **'Contact shelter'**
  String get profile_contact_shelter;

  /// No description provided for @profile_stat_animals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get profile_stat_animals;

  /// No description provided for @profile_stat_adopted.
  ///
  /// In en, this message translates to:
  /// **'Adopted'**
  String get profile_stat_adopted;

  /// No description provided for @profile_stat_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get profile_stat_available;

  /// No description provided for @profile_our_animals.
  ///
  /// In en, this message translates to:
  /// **'Our animals'**
  String get profile_our_animals;

  /// No description provided for @profile_shelter_dashboard.
  ///
  /// In en, this message translates to:
  /// **'Shelter dashboard'**
  String get profile_shelter_dashboard;

  /// No description provided for @profile_about_us.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get profile_about_us;

  /// No description provided for @edit_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get edit_profile_title;

  /// No description provided for @edit_profile_no_user.
  ///
  /// In en, this message translates to:
  /// **'No user found'**
  String get edit_profile_no_user;

  /// No description provided for @edit_profile_change_photo.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get edit_profile_change_photo;

  /// No description provided for @edit_profile_name_label.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get edit_profile_name_label;

  /// No description provided for @edit_profile_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get edit_profile_name_hint;

  /// No description provided for @edit_profile_email_label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get edit_profile_email_label;

  /// No description provided for @edit_profile_email_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get edit_profile_email_hint;

  /// No description provided for @edit_profile_phone_label.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get edit_profile_phone_label;

  /// No description provided for @edit_profile_phone_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone'**
  String get edit_profile_phone_hint;

  /// No description provided for @edit_profile_location_label.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get edit_profile_location_label;

  /// No description provided for @edit_profile_location_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your location'**
  String get edit_profile_location_hint;

  /// No description provided for @edit_profile_org_section.
  ///
  /// In en, this message translates to:
  /// **'Organisation details'**
  String get edit_profile_org_section;

  /// No description provided for @edit_profile_org_name_label.
  ///
  /// In en, this message translates to:
  /// **'Organisation name'**
  String get edit_profile_org_name_label;

  /// No description provided for @edit_profile_org_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter organisation name'**
  String get edit_profile_org_name_hint;

  /// No description provided for @edit_profile_desc_label.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get edit_profile_desc_label;

  /// No description provided for @edit_profile_desc_hint.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your organisation'**
  String get edit_profile_desc_hint;

  /// No description provided for @edit_profile_save.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get edit_profile_save;

  /// No description provided for @edit_profile_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get edit_profile_cancel;

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @settings_choose_language.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get settings_choose_language;

  /// No description provided for @settings_language_error.
  ///
  /// In en, this message translates to:
  /// **'Could not change the language'**
  String get settings_language_error;

  /// No description provided for @settings_section_preferences.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get settings_section_preferences;

  /// No description provided for @settings_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settings_language;

  /// No description provided for @settings_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settings_notifications;

  /// No description provided for @settings_push.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get settings_push;

  /// No description provided for @settings_previews.
  ///
  /// In en, this message translates to:
  /// **'Message previews'**
  String get settings_previews;

  /// No description provided for @settings_section_support.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT & LEGAL'**
  String get settings_section_support;

  /// No description provided for @settings_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settings_privacy;

  /// No description provided for @settings_help.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get settings_help;

  /// No description provided for @settings_about.
  ///
  /// In en, this message translates to:
  /// **'About PetNet'**
  String get settings_about;

  /// No description provided for @settings_section_account.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get settings_section_account;

  /// No description provided for @settings_logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settings_logout;

  /// No description provided for @settings_logout_confirm_msg.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get settings_logout_confirm_msg;

  /// No description provided for @settings_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settings_delete_account;

  /// No description provided for @help_title_help.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get help_title_help;

  /// No description provided for @help_title_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get help_title_privacy;

  /// No description provided for @help_title_about.
  ///
  /// In en, this message translates to:
  /// **'About PetNet'**
  String get help_title_about;

  /// No description provided for @help_faq_heading.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get help_faq_heading;

  /// No description provided for @help_faq1_q.
  ///
  /// In en, this message translates to:
  /// **'How does adoption work?'**
  String get help_faq1_q;

  /// No description provided for @help_faq1_a.
  ///
  /// In en, this message translates to:
  /// **'Send a thoughtful request from an animal\'s profile. The poster will contact you to arrange a safe meeting and next steps.'**
  String get help_faq1_a;

  /// No description provided for @help_faq2_q.
  ///
  /// In en, this message translates to:
  /// **'Are organizations verified?'**
  String get help_faq2_q;

  /// No description provided for @help_faq2_a.
  ///
  /// In en, this message translates to:
  /// **'Shelters and vets are reviewed by PetNet before they get the Verified badge.'**
  String get help_faq2_a;

  /// No description provided for @help_faq3_q.
  ///
  /// In en, this message translates to:
  /// **'How can I report a listing?'**
  String get help_faq3_q;

  /// No description provided for @help_privacy_heading.
  ///
  /// In en, this message translates to:
  /// **'Privacy, simply explained'**
  String get help_privacy_heading;

  /// No description provided for @help_privacy_card_title.
  ///
  /// In en, this message translates to:
  /// **'Your trust matters.'**
  String get help_privacy_card_title;

  /// No description provided for @help_privacy_card_body.
  ///
  /// In en, this message translates to:
  /// **'We only collect what PetNet needs to connect animals with safe homes. Your contact details are never sold, and precise addresses stay private until you choose to share them.'**
  String get help_privacy_card_body;

  /// No description provided for @help_legal_terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get help_legal_terms;

  /// No description provided for @help_legal_policy.
  ///
  /// In en, this message translates to:
  /// **'Full privacy policy'**
  String get help_legal_policy;

  /// No description provided for @help_legal_contact.
  ///
  /// In en, this message translates to:
  /// **'Contact PetNet'**
  String get help_legal_contact;

  /// No description provided for @help_about_tagline.
  ///
  /// In en, this message translates to:
  /// **'A kinder network for Algeria\'s animals and the people who care for them.'**
  String get help_about_tagline;

  /// No description provided for @help_about_mission_title.
  ///
  /// In en, this message translates to:
  /// **'Our mission'**
  String get help_about_mission_title;

  /// No description provided for @help_about_mission_body.
  ///
  /// In en, this message translates to:
  /// **'PetNet connects shelters, owners and adopters across Algeria, so every animal can find a safe and loving home.'**
  String get help_about_mission_body;

  /// No description provided for @help_about_version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get help_about_version;

  /// No description provided for @post_title.
  ///
  /// In en, this message translates to:
  /// **'Post an animal'**
  String get post_title;

  /// No description provided for @post_save_draft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get post_save_draft;

  /// No description provided for @post_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Help the right family get to know them.'**
  String get post_subtitle;

  /// No description provided for @post_quota_used.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} used'**
  String post_quota_used(int used, int limit);

  /// No description provided for @post_gallery_error.
  ///
  /// In en, this message translates to:
  /// **'Could not open the gallery'**
  String get post_gallery_error;

  /// No description provided for @post_fix_fields.
  ///
  /// In en, this message translates to:
  /// **'Please fix the highlighted fields'**
  String get post_fix_fields;

  /// No description provided for @post_photo_required.
  ///
  /// In en, this message translates to:
  /// **'Add at least one photo'**
  String get post_photo_required;

  /// No description provided for @post_add_photos.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get post_add_photos;

  /// No description provided for @post_up_to_photos.
  ///
  /// In en, this message translates to:
  /// **'Up to {max}'**
  String post_up_to_photos(int max);

  /// No description provided for @post_name_label.
  ///
  /// In en, this message translates to:
  /// **'Animal\'s name'**
  String get post_name_label;

  /// No description provided for @post_name_hint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rami'**
  String get post_name_hint;

  /// No description provided for @post_name_required.
  ///
  /// In en, this message translates to:
  /// **'Enter the animal\'s name'**
  String get post_name_required;

  /// No description provided for @post_species_label.
  ///
  /// In en, this message translates to:
  /// **'Species'**
  String get post_species_label;

  /// No description provided for @post_species_cat.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get post_species_cat;

  /// No description provided for @post_species_dog.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get post_species_dog;

  /// No description provided for @post_species_bird.
  ///
  /// In en, this message translates to:
  /// **'Bird'**
  String get post_species_bird;

  /// No description provided for @post_species_rabbit.
  ///
  /// In en, this message translates to:
  /// **'Rabbit'**
  String get post_species_rabbit;

  /// No description provided for @post_species_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get post_species_other;

  /// No description provided for @post_age_label.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get post_age_label;

  /// No description provided for @post_age_hint.
  ///
  /// In en, this message translates to:
  /// **'Example: 2 years'**
  String get post_age_hint;

  /// No description provided for @post_age_required.
  ///
  /// In en, this message translates to:
  /// **'Enter the age'**
  String get post_age_required;

  /// No description provided for @post_age_invalid.
  ///
  /// In en, this message translates to:
  /// **'Use a format like \"2 years\" or \"8 months\"'**
  String get post_age_invalid;

  /// No description provided for @post_sex_label.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get post_sex_label;

  /// No description provided for @post_sex_male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get post_sex_male;

  /// No description provided for @post_sex_female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get post_sex_female;

  /// No description provided for @post_sex_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get post_sex_unknown;

  /// No description provided for @post_size_label.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get post_size_label;

  /// No description provided for @post_size_small.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get post_size_small;

  /// No description provided for @post_size_medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get post_size_medium;

  /// No description provided for @post_size_large.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get post_size_large;

  /// No description provided for @post_vaccination_label.
  ///
  /// In en, this message translates to:
  /// **'Vaccination'**
  String get post_vaccination_label;

  /// No description provided for @post_vaccination_yes.
  ///
  /// In en, this message translates to:
  /// **'Vaccinated'**
  String get post_vaccination_yes;

  /// No description provided for @post_vaccination_no.
  ///
  /// In en, this message translates to:
  /// **'Not vaccinated'**
  String get post_vaccination_no;

  /// No description provided for @post_vaccination_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get post_vaccination_unknown;

  /// No description provided for @post_notes_label.
  ///
  /// In en, this message translates to:
  /// **'Additional information'**
  String get post_notes_label;

  /// No description provided for @post_notes_hint.
  ///
  /// In en, this message translates to:
  /// **'Describe the animal and its personality...'**
  String get post_notes_hint;

  /// No description provided for @post_submit_button.
  ///
  /// In en, this message translates to:
  /// **'Post animal'**
  String get post_submit_button;

  /// No description provided for @post_cancel_button.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get post_cancel_button;

  /// No description provided for @dashboard_welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Welcome back,'**
  String get dashboard_welcome_back;

  /// No description provided for @dashboard_active_listings.
  ///
  /// In en, this message translates to:
  /// **'Active listings'**
  String get dashboard_active_listings;

  /// No description provided for @dashboard_placed_month.
  ///
  /// In en, this message translates to:
  /// **'Placed this month'**
  String get dashboard_placed_month;

  /// No description provided for @dashboard_incoming_requests.
  ///
  /// In en, this message translates to:
  /// **'Incoming requests'**
  String get dashboard_incoming_requests;

  /// No description provided for @dashboard_see_all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get dashboard_see_all;

  /// No description provided for @dashboard_caught_up.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get dashboard_caught_up;

  /// No description provided for @dashboard_post_animal.
  ///
  /// In en, this message translates to:
  /// **'Post an animal'**
  String get dashboard_post_animal;

  /// No description provided for @dashboard_free_plan_badge.
  ///
  /// In en, this message translates to:
  /// **'FREE PLAN'**
  String get dashboard_free_plan_badge;

  /// No description provided for @dashboard_free_plan_usage.
  ///
  /// In en, this message translates to:
  /// **'{used} of {limit} free animals used'**
  String dashboard_free_plan_usage(int used, int limit);

  /// No description provided for @dashboard_subscribe_cta.
  ///
  /// In en, this message translates to:
  /// **'Subscribe for {count} or more animals'**
  String dashboard_subscribe_cta(int count);

  /// No description provided for @dashboard_plus_badge.
  ///
  /// In en, this message translates to:
  /// **'COMMUNITY PLUS'**
  String get dashboard_plus_badge;

  /// No description provided for @dashboard_active_badge.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get dashboard_active_badge;

  /// No description provided for @dashboard_plus_title.
  ///
  /// In en, this message translates to:
  /// **'Community Plus — Active'**
  String get dashboard_plus_title;

  /// No description provided for @dashboard_plus_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Unlimited animals · Renews 12 June 2025'**
  String get dashboard_plus_subtitle;

  /// No description provided for @dashboard_manage_sub.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription ›'**
  String get dashboard_manage_sub;

  /// No description provided for @plans_title.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get plans_title;

  /// No description provided for @plans_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Simple support for people doing big-hearted work.'**
  String get plans_subtitle;

  /// No description provided for @plans_free_badge.
  ///
  /// In en, this message translates to:
  /// **'FREE'**
  String get plans_free_badge;

  /// No description provided for @plans_free_title.
  ///
  /// In en, this message translates to:
  /// **'Community Basics'**
  String get plans_free_title;

  /// No description provided for @plans_per_month.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get plans_per_month;

  /// No description provided for @plans_free_feat1.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} active listings'**
  String plans_free_feat1(int count);

  /// No description provided for @plans_free_feat2.
  ///
  /// In en, this message translates to:
  /// **'Receive adoption requests'**
  String get plans_free_feat2;

  /// No description provided for @plans_free_feat3.
  ///
  /// In en, this message translates to:
  /// **'Community profile'**
  String get plans_free_feat3;

  /// No description provided for @plans_current_plan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get plans_current_plan;

  /// No description provided for @plans_plus_badge.
  ///
  /// In en, this message translates to:
  /// **'COMMUNITY PLUS'**
  String get plans_plus_badge;

  /// No description provided for @plans_plus_title.
  ///
  /// In en, this message translates to:
  /// **'More reach, more rescues'**
  String get plans_plus_title;

  /// No description provided for @plans_plus_feat1.
  ///
  /// In en, this message translates to:
  /// **'Unlimited active listings'**
  String get plans_plus_feat1;

  /// No description provided for @plans_plus_feat2.
  ///
  /// In en, this message translates to:
  /// **'Priority search placement'**
  String get plans_plus_feat2;

  /// No description provided for @plans_plus_feat3.
  ///
  /// In en, this message translates to:
  /// **'Shelter dashboard & insights'**
  String get plans_plus_feat3;

  /// No description provided for @plans_plus_feat4.
  ///
  /// In en, this message translates to:
  /// **'Verified partner highlight'**
  String get plans_plus_feat4;

  /// No description provided for @plans_choose_plus.
  ///
  /// In en, this message translates to:
  /// **'Choose Community Plus'**
  String get plans_choose_plus;

  /// No description provided for @plans_most_loved.
  ///
  /// In en, this message translates to:
  /// **'MOST LOVED'**
  String get plans_most_loved;

  /// No description provided for @limit_sheet_title.
  ///
  /// In en, this message translates to:
  /// **'Free plan limit reached'**
  String get limit_sheet_title;

  /// No description provided for @limit_sheet_body.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to post {count} or more animals and manage all requests.'**
  String limit_sheet_body(int count);

  /// No description provided for @limit_sheet_per_month.
  ///
  /// In en, this message translates to:
  /// **'per month'**
  String get limit_sheet_per_month;

  /// No description provided for @limit_sheet_see_plans.
  ///
  /// In en, this message translates to:
  /// **'See plans'**
  String get limit_sheet_see_plans;

  /// No description provided for @limit_sheet_not_now.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get limit_sheet_not_now;

  /// No description provided for @sub_title.
  ///
  /// In en, this message translates to:
  /// **'Subscription request'**
  String get sub_title;

  /// No description provided for @sub_sent_snackbar.
  ///
  /// In en, this message translates to:
  /// **'Subscription request sent (demo only)'**
  String get sub_sent_snackbar;

  /// No description provided for @sub_plan_name.
  ///
  /// In en, this message translates to:
  /// **'Community Plus'**
  String get sub_plan_name;

  /// No description provided for @sub_plan_price.
  ///
  /// In en, this message translates to:
  /// **'1,200 DA / month'**
  String get sub_plan_price;

  /// No description provided for @sub_change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get sub_change;

  /// No description provided for @sub_choose_method.
  ///
  /// In en, this message translates to:
  /// **'Choose payment method'**
  String get sub_choose_method;

  /// No description provided for @sub_method_baridimob.
  ///
  /// In en, this message translates to:
  /// **'BaridiMob'**
  String get sub_method_baridimob;

  /// No description provided for @sub_method_ccp.
  ///
  /// In en, this message translates to:
  /// **'CCP transfer'**
  String get sub_method_ccp;

  /// No description provided for @sub_method_transfer_desc.
  ///
  /// In en, this message translates to:
  /// **'Transfer details shown next'**
  String get sub_method_transfer_desc;

  /// No description provided for @sub_method_cash.
  ///
  /// In en, this message translates to:
  /// **'Cash at partner'**
  String get sub_method_cash;

  /// No description provided for @sub_method_cash_desc.
  ///
  /// In en, this message translates to:
  /// **'Selected partner locations'**
  String get sub_method_cash_desc;

  /// No description provided for @sub_payment_ref_label.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT REFERENCE'**
  String get sub_payment_ref_label;

  /// No description provided for @sub_payment_ref_help.
  ///
  /// In en, this message translates to:
  /// **'Please include this reference with your transfer so we can confirm it quickly.'**
  String get sub_payment_ref_help;

  /// No description provided for @sub_upload_receipt.
  ///
  /// In en, this message translates to:
  /// **'Upload receipt'**
  String get sub_upload_receipt;

  /// No description provided for @sub_upload_title.
  ///
  /// In en, this message translates to:
  /// **'Upload payment receipt'**
  String get sub_upload_title;

  /// No description provided for @sub_upload_formats.
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG or PDF'**
  String get sub_upload_formats;

  /// No description provided for @sub_waiting_title.
  ///
  /// In en, this message translates to:
  /// **'Waiting for confirmation'**
  String get sub_waiting_title;

  /// No description provided for @sub_waiting_body.
  ///
  /// In en, this message translates to:
  /// **'Most payments are reviewed within one business day.'**
  String get sub_waiting_body;

  /// No description provided for @sub_submit_button.
  ///
  /// In en, this message translates to:
  /// **'Submit request'**
  String get sub_submit_button;

  /// No description provided for @requests_title.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get requests_title;

  /// No description provided for @requests_tab_received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get requests_tab_received;

  /// No description provided for @requests_tab_sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get requests_tab_sent;

  /// No description provided for @requests_caught_up.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get requests_caught_up;

  /// No description provided for @requests_item_title.
  ///
  /// In en, this message translates to:
  /// **'{type} request - {animalName}'**
  String requests_item_title(String type, String animalName);

  /// No description provided for @adopt_req_title.
  ///
  /// In en, this message translates to:
  /// **'Send a request'**
  String get adopt_req_title;

  /// No description provided for @adopt_req_sent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get adopt_req_sent;

  /// No description provided for @adopt_req_adopt.
  ///
  /// In en, this message translates to:
  /// **'Adopt'**
  String get adopt_req_adopt;

  /// No description provided for @adopt_req_foster.
  ///
  /// In en, this message translates to:
  /// **'Foster'**
  String get adopt_req_foster;

  /// No description provided for @adopt_req_housing_label.
  ///
  /// In en, this message translates to:
  /// **'Your housing'**
  String get adopt_req_housing_label;

  /// No description provided for @adopt_req_housing_apartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get adopt_req_housing_apartment;

  /// No description provided for @adopt_req_housing_house.
  ///
  /// In en, this message translates to:
  /// **'House with garden'**
  String get adopt_req_housing_house;

  /// No description provided for @adopt_req_housing_shared.
  ///
  /// In en, this message translates to:
  /// **'Shared home'**
  String get adopt_req_housing_shared;

  /// No description provided for @adopt_req_housing_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get adopt_req_housing_other;

  /// No description provided for @adopt_req_pets_label.
  ///
  /// In en, this message translates to:
  /// **'Do you have other pets?'**
  String get adopt_req_pets_label;

  /// No description provided for @adopt_req_pets_none.
  ///
  /// In en, this message translates to:
  /// **'No other pets'**
  String get adopt_req_pets_none;

  /// No description provided for @adopt_req_pets_cats.
  ///
  /// In en, this message translates to:
  /// **'Yes, cats'**
  String get adopt_req_pets_cats;

  /// No description provided for @adopt_req_pets_dogs.
  ///
  /// In en, this message translates to:
  /// **'Yes, dogs'**
  String get adopt_req_pets_dogs;

  /// No description provided for @adopt_req_pets_other.
  ///
  /// In en, this message translates to:
  /// **'Yes, other pets'**
  String get adopt_req_pets_other;

  /// No description provided for @adopt_req_exp_label.
  ///
  /// In en, this message translates to:
  /// **'Animal care experience'**
  String get adopt_req_exp_label;

  /// No description provided for @adopt_req_exp_first.
  ///
  /// In en, this message translates to:
  /// **'First-time pet parent'**
  String get adopt_req_exp_first;

  /// No description provided for @adopt_req_exp_some.
  ///
  /// In en, this message translates to:
  /// **'Some experience'**
  String get adopt_req_exp_some;

  /// No description provided for @adopt_req_exp_experienced.
  ///
  /// In en, this message translates to:
  /// **'Experienced owner'**
  String get adopt_req_exp_experienced;

  /// No description provided for @adopt_req_message_label.
  ///
  /// In en, this message translates to:
  /// **'Message to the shelter'**
  String get adopt_req_message_label;

  /// No description provided for @adopt_req_message_hint.
  ///
  /// In en, this message translates to:
  /// **'Tell them why {name} would be happy with you...'**
  String adopt_req_message_hint(String name);

  /// No description provided for @adopt_req_note_title.
  ///
  /// In en, this message translates to:
  /// **'A thoughtful note helps.'**
  String get adopt_req_note_title;

  /// No description provided for @adopt_req_note_body.
  ///
  /// In en, this message translates to:
  /// **'Share your routine, household and what kind of home you can offer.'**
  String get adopt_req_note_body;

  /// No description provided for @adopt_req_submit.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get adopt_req_submit;

  /// No description provided for @animal_in_your_wilaya.
  ///
  /// In en, this message translates to:
  /// **'In your wilaya'**
  String get animal_in_your_wilaya;

  /// No description provided for @animal_distance_km.
  ///
  /// In en, this message translates to:
  /// **'{distance} km'**
  String animal_distance_km(String distance);

  /// No description provided for @messages_title.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages_title;

  /// No description provided for @messages_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search messages...'**
  String get messages_search_hint;

  /// No description provided for @messages_empty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet.'**
  String get messages_empty;

  /// No description provided for @messages_search_empty.
  ///
  /// In en, this message translates to:
  /// **'No conversations match your search.'**
  String get messages_search_empty;

  /// No description provided for @messages_load_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load conversations.'**
  String get messages_load_error;

  /// No description provided for @messages_retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get messages_retry;

  /// No description provided for @chat_open_failed.
  ///
  /// In en, this message translates to:
  /// **'Sign in to chat, or choose another user.'**
  String get chat_open_failed;

  /// No description provided for @chat_send_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not send message.'**
  String get chat_send_failed;

  /// No description provided for @chat_empty.
  ///
  /// In en, this message translates to:
  /// **'No messages yet. Say hello!'**
  String get chat_empty;

  /// No description provided for @chat_load_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load messages.'**
  String get chat_load_error;

  /// No description provided for @chat_input_hint.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get chat_input_hint;

  /// No description provided for @chat_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get chat_today;

  /// No description provided for @details_message_owner.
  ///
  /// In en, this message translates to:
  /// **'Message owner'**
  String get details_message_owner;

  /// No description provided for @details_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get details_edit;

  /// No description provided for @adopt_req_own_animal.
  ///
  /// In en, this message translates to:
  /// **'You cannot send a request for your own animal.'**
  String get adopt_req_own_animal;

  /// No description provided for @notifications_chat_fallback.
  ///
  /// In en, this message translates to:
  /// **'Conversation'**
  String get notifications_chat_fallback;

  /// No description provided for @notifications_chat_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not open this conversation.'**
  String get notifications_chat_unavailable;

  /// No description provided for @reset_password_title.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get reset_password_title;

  /// No description provided for @reset_password_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we will send you a password reset link.'**
  String get reset_password_subtitle;

  /// No description provided for @reset_password_button.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get reset_password_button;

  /// No description provided for @reset_password_generic_sent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, a reset link was sent.'**
  String get reset_password_generic_sent;

  /// No description provided for @delete_account_title.
  ///
  /// In en, this message translates to:
  /// **'Delete account?'**
  String get delete_account_title;

  /// No description provided for @delete_account_message.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes your profile, saved animals, notifications, and private data, marks your listings as deleted, and cancels your requests. Enter your password to confirm.'**
  String get delete_account_message;

  /// No description provided for @delete_account_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get delete_account_password_hint;

  /// No description provided for @delete_account_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get delete_account_cancel;

  /// No description provided for @delete_account_confirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete_account_confirm;

  /// No description provided for @verify_email_title.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verify_email_title;

  /// No description provided for @verify_email_subtitle.
  ///
  /// In en, this message translates to:
  /// **'We sent a verification link to {email}. Open it to activate your account.'**
  String verify_email_subtitle(String email);

  /// No description provided for @verify_email_spam_hint.
  ///
  /// In en, this message translates to:
  /// **'If you do not see it, check your spam or junk folder.'**
  String get verify_email_spam_hint;

  /// No description provided for @verify_email_check_button.
  ///
  /// In en, this message translates to:
  /// **'I verified my email'**
  String get verify_email_check_button;

  /// No description provided for @verify_email_not_yet.
  ///
  /// In en, this message translates to:
  /// **'Your email is not verified yet. Please open the link in your inbox.'**
  String get verify_email_not_yet;

  /// No description provided for @verify_email_verified.
  ///
  /// In en, this message translates to:
  /// **'Email verified!'**
  String get verify_email_verified;

  /// No description provided for @verify_email_resend_button.
  ///
  /// In en, this message translates to:
  /// **'Resend email'**
  String get verify_email_resend_button;

  /// No description provided for @verify_email_resend_cooldown.
  ///
  /// In en, this message translates to:
  /// **'Resend email ({seconds}s)'**
  String verify_email_resend_cooldown(int seconds);

  /// No description provided for @verify_email_sign_out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get verify_email_sign_out;

  /// No description provided for @verify_email_sign_out_msg.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?'**
  String get verify_email_sign_out_msg;

  /// No description provided for @delete_account_error_wrong_password.
  ///
  /// In en, this message translates to:
  /// **'Wrong password. Please try again.'**
  String get delete_account_error_wrong_password;

  /// No description provided for @delete_account_error_offline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Please try again when online.'**
  String get delete_account_error_offline;

  /// No description provided for @delete_account_error_recent_login.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again to delete your account.'**
  String get delete_account_error_recent_login;

  /// No description provided for @delete_account_error_too_many.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Please wait and try again.'**
  String get delete_account_error_too_many;

  /// No description provided for @delete_account_error_generic.
  ///
  /// In en, this message translates to:
  /// **'Could not delete your account. Please try again.'**
  String get delete_account_error_generic;

  /// No description provided for @directory_load_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load the directory.'**
  String get directory_load_error;

  /// No description provided for @directory_no_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number not available.'**
  String get directory_no_phone;

  /// No description provided for @offline_banner.
  ///
  /// In en, this message translates to:
  /// **'You are offline'**
  String get offline_banner;

  /// No description provided for @age_unit_months.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get age_unit_months;

  /// No description provided for @age_unit_years.
  ///
  /// In en, this message translates to:
  /// **'Years'**
  String get age_unit_years;

  /// No description provided for @age_months_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String age_months_count(int count);

  /// No description provided for @age_years_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String age_years_count(int count);

  /// No description provided for @age_months_decimal.
  ///
  /// In en, this message translates to:
  /// **'{value} months'**
  String age_months_decimal(String value);

  /// No description provided for @age_years_decimal.
  ///
  /// In en, this message translates to:
  /// **'{value} years'**
  String age_years_decimal(String value);

  /// No description provided for @age_error_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter the age.'**
  String get age_error_required;

  /// No description provided for @age_error_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid positive number (max 1 decimal).'**
  String get age_error_invalid;

  /// No description provided for @age_error_out_of_range.
  ///
  /// In en, this message translates to:
  /// **'Age must be between 1–99 months or up to 30 years.'**
  String get age_error_out_of_range;

  /// No description provided for @splash_tagline.
  ///
  /// In en, this message translates to:
  /// **'One Network,\nCountless Second Chances'**
  String get splash_tagline;

  /// No description provided for @splash_tap_to_continue.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere to continue'**
  String get splash_tap_to_continue;

  /// No description provided for @urgent_title.
  ///
  /// In en, this message translates to:
  /// **'Animals in need of help'**
  String get urgent_title;

  /// No description provided for @urgent_waiting_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No animals are waiting right now} =1{1 animal is waiting for you} other{{count} animals are waiting for you}}'**
  String urgent_waiting_count(int count);

  /// No description provided for @urgent_empty.
  ///
  /// In en, this message translates to:
  /// **'No animals in this category.'**
  String get urgent_empty;

  /// No description provided for @urgent_chip_injured.
  ///
  /// In en, this message translates to:
  /// **'Injured'**
  String get urgent_chip_injured;

  /// No description provided for @card_waiting_days.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Waiting since today} =1{Waiting 1 day} other{Waiting {count} days}}'**
  String card_waiting_days(int count);

  /// No description provided for @card_help_now.
  ///
  /// In en, this message translates to:
  /// **'Help now'**
  String get card_help_now;

  /// No description provided for @status_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get status_available;

  /// No description provided for @status_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get status_pending;

  /// No description provided for @status_urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get status_urgent;

  /// No description provided for @status_adopted.
  ///
  /// In en, this message translates to:
  /// **'Adopted'**
  String get status_adopted;

  /// No description provided for @condition_injured.
  ///
  /// In en, this message translates to:
  /// **'Injured'**
  String get condition_injured;

  /// No description provided for @condition_abandoned.
  ///
  /// In en, this message translates to:
  /// **'Abandoned'**
  String get condition_abandoned;

  /// No description provided for @shelter_verified_shelter.
  ///
  /// In en, this message translates to:
  /// **'Verified shelter'**
  String get shelter_verified_shelter;

  /// No description provided for @shelter_verified_vet.
  ///
  /// In en, this message translates to:
  /// **'Verified vet'**
  String get shelter_verified_vet;

  /// No description provided for @shelter_verified_store.
  ///
  /// In en, this message translates to:
  /// **'Verified store'**
  String get shelter_verified_store;

  /// No description provided for @shelter_message_shelter.
  ///
  /// In en, this message translates to:
  /// **'Message shelter'**
  String get shelter_message_shelter;

  /// No description provided for @shelter_message_clinic.
  ///
  /// In en, this message translates to:
  /// **'Message clinic'**
  String get shelter_message_clinic;

  /// No description provided for @shelter_message_store.
  ///
  /// In en, this message translates to:
  /// **'Message store'**
  String get shelter_message_store;

  /// No description provided for @shelter_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get shelter_phone;

  /// No description provided for @shelter_not_shared.
  ///
  /// In en, this message translates to:
  /// **'Not shared'**
  String get shelter_not_shared;

  /// No description provided for @shelter_hours.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get shelter_hours;

  /// No description provided for @shelter_not_set.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get shelter_not_set;

  /// No description provided for @shelter_about_us.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get shelter_about_us;

  /// No description provided for @shelter_no_description.
  ///
  /// In en, this message translates to:
  /// **'No description yet.'**
  String get shelter_no_description;

  /// No description provided for @shelter_animals_in_care.
  ///
  /// In en, this message translates to:
  /// **'Animals in our care'**
  String get shelter_animals_in_care;

  /// No description provided for @shelter_listings_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 listings} =1{1 listing} other{{count} listings}}'**
  String shelter_listings_count(int count);

  /// No description provided for @shelter_no_animals.
  ///
  /// In en, this message translates to:
  /// **'No animals listed right now.'**
  String get shelter_no_animals;

  /// No description provided for @notifications_title.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications_title;

  /// No description provided for @notifications_mark_all_read.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notifications_mark_all_read;

  /// No description provided for @notifications_load_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications'**
  String get notifications_load_error;

  /// No description provided for @notifications_empty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notifications_empty;

  /// No description provided for @notifications_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get notifications_today;

  /// No description provided for @notifications_earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get notifications_earlier;

  /// No description provided for @notifications_footer_title.
  ///
  /// In en, this message translates to:
  /// **'That\'s all for now'**
  String get notifications_footer_title;

  /// No description provided for @notifications_footer_subtitle.
  ///
  /// In en, this message translates to:
  /// **'This little one is keeping watch.'**
  String get notifications_footer_subtitle;

  /// No description provided for @chat_attachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get chat_attachments;

  /// No description provided for @coming_soon_generic.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get coming_soon_generic;

  /// No description provided for @coming_soon_feature.
  ///
  /// In en, this message translates to:
  /// **'{feature} - coming soon'**
  String coming_soon_feature(String feature);

  /// No description provided for @animals_load_error.
  ///
  /// In en, this message translates to:
  /// **'Could not load animals.'**
  String get animals_load_error;

  /// No description provided for @dashboard_plus_renews.
  ///
  /// In en, this message translates to:
  /// **'Unlimited animals · Renews {date}'**
  String dashboard_plus_renews(String date);

  /// No description provided for @manage_title.
  ///
  /// In en, this message translates to:
  /// **'Manage subscription'**
  String get manage_title;

  /// No description provided for @manage_status_active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get manage_status_active;

  /// No description provided for @manage_status_pending.
  ///
  /// In en, this message translates to:
  /// **'Request waiting for approval'**
  String get manage_status_pending;

  /// No description provided for @manage_status_expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get manage_status_expired;

  /// No description provided for @manage_status_rejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get manage_status_rejected;

  /// No description provided for @manage_status_none.
  ///
  /// In en, this message translates to:
  /// **'No subscription'**
  String get manage_status_none;

  /// No description provided for @manage_renews_on.
  ///
  /// In en, this message translates to:
  /// **'Renews on {date}'**
  String manage_renews_on(String date);

  /// No description provided for @manage_ended_on.
  ///
  /// In en, this message translates to:
  /// **'Ended on {date}'**
  String manage_ended_on(String date);

  /// No description provided for @manage_renew.
  ///
  /// In en, this message translates to:
  /// **'Renew subscription'**
  String get manage_renew;

  /// No description provided for @report_title.
  ///
  /// In en, this message translates to:
  /// **'Report listing'**
  String get report_title;

  /// No description provided for @report_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get report_cancel;

  /// No description provided for @report_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your report is confidential. Help us understand what\'s wrong.'**
  String get report_subtitle;

  /// No description provided for @report_reason_fake.
  ///
  /// In en, this message translates to:
  /// **'Fake listing'**
  String get report_reason_fake;

  /// No description provided for @report_reason_wrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong information'**
  String get report_reason_wrong;

  /// No description provided for @report_reason_inappropriate.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate content'**
  String get report_reason_inappropriate;

  /// No description provided for @report_reason_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get report_reason_other;

  /// No description provided for @report_details_label.
  ///
  /// In en, this message translates to:
  /// **'More details (optional)'**
  String get report_details_label;

  /// No description provided for @report_details_hint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what you noticed...'**
  String get report_details_hint;

  /// No description provided for @report_send.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get report_send;

  /// No description provided for @report_sent.
  ///
  /// In en, this message translates to:
  /// **'Report sent'**
  String get report_sent;

  /// No description provided for @report_queued.
  ///
  /// In en, this message translates to:
  /// **'You are offline. The report will be sent later.'**
  String get report_queued;

  /// No description provided for @report_sign_in.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to report'**
  String get report_sign_in;

  /// No description provided for @report_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report'**
  String get report_failed;

  /// No description provided for @legal_terms_t1.
  ///
  /// In en, this message translates to:
  /// **'Using PetNet'**
  String get legal_terms_t1;

  /// No description provided for @legal_terms_b1.
  ///
  /// In en, this message translates to:
  /// **'PetNet connects shelters, owners and adopters in Algeria. It is a student project.'**
  String get legal_terms_b1;

  /// No description provided for @legal_terms_t2.
  ///
  /// In en, this message translates to:
  /// **'Your listings'**
  String get legal_terms_t2;

  /// No description provided for @legal_terms_b2.
  ///
  /// In en, this message translates to:
  /// **'Post only animals in your care, with true information and your own photos. Selling animals is not allowed.'**
  String get legal_terms_b2;

  /// No description provided for @legal_terms_t3.
  ///
  /// In en, this message translates to:
  /// **'Adoption and foster'**
  String get legal_terms_t3;

  /// No description provided for @legal_terms_b3.
  ///
  /// In en, this message translates to:
  /// **'PetNet does not take part in the agreement between users and does not guarantee an animal’s health or a user’s conduct. Meet and check before you decide.'**
  String get legal_terms_b3;

  /// No description provided for @legal_terms_t4.
  ///
  /// In en, this message translates to:
  /// **'Community Plus'**
  String get legal_terms_t4;

  /// No description provided for @legal_terms_b4.
  ///
  /// In en, this message translates to:
  /// **'Payment is simulated in this version. An administrator approves each request.'**
  String get legal_terms_b4;

  /// No description provided for @legal_terms_t5.
  ///
  /// In en, this message translates to:
  /// **'Misuse'**
  String get legal_terms_t5;

  /// No description provided for @legal_terms_b5.
  ///
  /// In en, this message translates to:
  /// **'Listings or accounts that break these terms may be removed.'**
  String get legal_terms_b5;

  /// No description provided for @legal_privacy_t1.
  ///
  /// In en, this message translates to:
  /// **'What we collect'**
  String get legal_privacy_t1;

  /// No description provided for @legal_privacy_b1.
  ///
  /// In en, this message translates to:
  /// **'Name, email, phone, wilaya, avatar, your listings and photos, requests, messages, reports, payment receipts you upload and a notification token.'**
  String get legal_privacy_b1;

  /// No description provided for @legal_privacy_t2.
  ///
  /// In en, this message translates to:
  /// **'Who can see it'**
  String get legal_privacy_t2;

  /// No description provided for @legal_privacy_b2.
  ///
  /// In en, this message translates to:
  /// **'Signed-in users see your public profile and listings. Owners and shelters also show a contact phone. Your private email, phone and token are readable only by you and the project administrators.'**
  String get legal_privacy_b2;

  /// No description provided for @legal_privacy_t3.
  ///
  /// In en, this message translates to:
  /// **'Where it is stored'**
  String get legal_privacy_t3;

  /// No description provided for @legal_privacy_b3.
  ///
  /// In en, this message translates to:
  /// **'On Google Firebase, with a copy on your phone for offline use. We never sell your data.'**
  String get legal_privacy_b3;

  /// No description provided for @legal_privacy_t4.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account'**
  String get legal_privacy_t4;

  /// No description provided for @legal_privacy_b4.
  ///
  /// In en, this message translates to:
  /// **'You can delete your account in the app. Your profile is removed and your listings are hidden. Messages already sent may remain visible to the other person.'**
  String get legal_privacy_b4;

  /// No description provided for @share_with_friends.
  ///
  /// In en, this message translates to:
  /// **'Share with friends'**
  String get share_with_friends;

  /// No description provided for @share_animal_text.
  ///
  /// In en, this message translates to:
  /// **'Meet {name}, looking for a loving home on PetNet!'**
  String share_animal_text(String name);

  /// No description provided for @share_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not open sharing'**
  String get share_failed;

  /// No description provided for @contact_email_subject.
  ///
  /// In en, this message translates to:
  /// **'PetNet - Contact'**
  String get contact_email_subject;

  /// No description provided for @contact_email_failed.
  ///
  /// In en, this message translates to:
  /// **'No email app found. Write to {address}'**
  String contact_email_failed(String address);

  /// No description provided for @tr_name.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get tr_name;

  /// No description provided for @tr_name3.
  ///
  /// In en, this message translates to:
  /// **'Use at least 3 letters'**
  String get tr_name3;

  /// No description provided for @tr_email.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get tr_email;

  /// No description provided for @tr_email_bad.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email'**
  String get tr_email_bad;

  /// No description provided for @tr_password.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get tr_password;

  /// No description provided for @tr_phone.
  ///
  /// In en, this message translates to:
  /// **'Use 10 digits, like 0550123456'**
  String get tr_phone;

  /// No description provided for @tr_location.
  ///
  /// In en, this message translates to:
  /// **'Enter your location'**
  String get tr_location;

  /// No description provided for @tr_generic.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong, try again'**
  String get tr_generic;

  /// No description provided for @tr_offline.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get tr_offline;

  /// No description provided for @tr_signin.
  ///
  /// In en, this message translates to:
  /// **'Please sign in first'**
  String get tr_signin;

  /// No description provided for @tr_animal_name.
  ///
  /// In en, this message translates to:
  /// **'Enter the animal\'s name'**
  String get tr_animal_name;

  /// No description provided for @tr_age.
  ///
  /// In en, this message translates to:
  /// **'Enter a name and an age like \"2 years\"'**
  String get tr_age;

  /// No description provided for @tr_photo.
  ///
  /// In en, this message translates to:
  /// **'Add at least one photo'**
  String get tr_photo;

  /// No description provided for @tr_limit.
  ///
  /// In en, this message translates to:
  /// **'You reached {count} animals'**
  String tr_limit(Object count);

  /// No description provided for @tr_posted.
  ///
  /// In en, this message translates to:
  /// **'Animal posted'**
  String get tr_posted;

  /// No description provided for @tr_post_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not post the animal'**
  String get tr_post_fail;

  /// No description provided for @tr_not_found.
  ///
  /// In en, this message translates to:
  /// **'Animal not found'**
  String get tr_not_found;

  /// No description provided for @tr_deleted.
  ///
  /// In en, this message translates to:
  /// **'Animal deleted'**
  String get tr_deleted;

  /// No description provided for @tr_delete_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not delete the animal'**
  String get tr_delete_fail;

  /// No description provided for @tr_adopted.
  ///
  /// In en, this message translates to:
  /// **'Marked as adopted'**
  String get tr_adopted;

  /// No description provided for @tr_listing_ok.
  ///
  /// In en, this message translates to:
  /// **'Listing updated'**
  String get tr_listing_ok;

  /// No description provided for @tr_connection.
  ///
  /// In en, this message translates to:
  /// **'Check your connection and try again'**
  String get tr_connection;

  /// No description provided for @tr_profile_ok.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get tr_profile_ok;

  /// No description provided for @tr_profile_none.
  ///
  /// In en, this message translates to:
  /// **'Profile not found'**
  String get tr_profile_none;

  /// No description provided for @tr_profile_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not save the profile'**
  String get tr_profile_fail;

  /// No description provided for @tr_data_ok.
  ///
  /// In en, this message translates to:
  /// **'Your data was deleted'**
  String get tr_data_ok;

  /// No description provided for @tr_data_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not delete your data'**
  String get tr_data_fail;

  /// No description provided for @tr_setting_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not save the setting'**
  String get tr_setting_fail;

  /// No description provided for @tr_req_none.
  ///
  /// In en, this message translates to:
  /// **'Request not found'**
  String get tr_req_none;

  /// No description provided for @tr_req_accepted.
  ///
  /// In en, this message translates to:
  /// **'Request accepted'**
  String get tr_req_accepted;

  /// No description provided for @tr_req_declined.
  ///
  /// In en, this message translates to:
  /// **'Request declined'**
  String get tr_req_declined;

  /// No description provided for @tr_req_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not update the request'**
  String get tr_req_fail;

  /// No description provided for @tr_req_send_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not send the request'**
  String get tr_req_send_fail;

  /// No description provided for @tr_req_type.
  ///
  /// In en, this message translates to:
  /// **'Choose Adopt or Foster'**
  String get tr_req_type;

  /// No description provided for @tr_req_login.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to send a request'**
  String get tr_req_login;

  /// No description provided for @tr_no_owner.
  ///
  /// In en, this message translates to:
  /// **'This animal has no owner account'**
  String get tr_no_owner;

  /// No description provided for @tr_own.
  ///
  /// In en, this message translates to:
  /// **'This is your own animal'**
  String get tr_own;

  /// No description provided for @tr_pending_dup.
  ///
  /// In en, this message translates to:
  /// **'You already have a pending request for {name}'**
  String tr_pending_dup(Object name);

  /// No description provided for @tr_req_sent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get tr_req_sent;

  /// No description provided for @tr_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get tr_saved;

  /// No description provided for @tr_unsaved.
  ///
  /// In en, this message translates to:
  /// **'Removed from saved'**
  String get tr_unsaved;

  /// No description provided for @tr_dialer.
  ///
  /// In en, this message translates to:
  /// **'Could not open the dialer'**
  String get tr_dialer;

  /// No description provided for @tr_whatsapp.
  ///
  /// In en, this message translates to:
  /// **'Could not open WhatsApp'**
  String get tr_whatsapp;

  /// No description provided for @tr_mail.
  ///
  /// In en, this message translates to:
  /// **'Could not open an email app'**
  String get tr_mail;

  /// No description provided for @tr_gallery.
  ///
  /// In en, this message translates to:
  /// **'Could not open the gallery'**
  String get tr_gallery;

  /// No description provided for @tr_receipt_big.
  ///
  /// In en, this message translates to:
  /// **'Receipt must be 200 KB or smaller. Please choose a smaller image.'**
  String get tr_receipt_big;

  /// No description provided for @tr_receipt_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not pick the receipt image.'**
  String get tr_receipt_fail;

  /// No description provided for @tr_sub_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not submit subscription request. Check your connection.'**
  String get tr_sub_fail;

  /// No description provided for @tr_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get tr_cancel;

  /// No description provided for @tr_confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get tr_confirm;

  /// No description provided for @tr_delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get tr_delete;

  /// No description provided for @tr_adoption.
  ///
  /// In en, this message translates to:
  /// **'Adoption'**
  String get tr_adoption;

  /// No description provided for @tr_foster.
  ///
  /// In en, this message translates to:
  /// **'Foster'**
  String get tr_foster;

  /// No description provided for @tr_for_animal.
  ///
  /// In en, this message translates to:
  /// **'for {name}'**
  String tr_for_animal(Object name);

  /// No description provided for @tr_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get tr_new;

  /// No description provided for @tr_decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get tr_decline;

  /// No description provided for @tr_accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get tr_accept;

  /// No description provided for @tr_accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get tr_accepted;

  /// No description provided for @tr_declined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get tr_declined;

  /// No description provided for @tr_no_requests.
  ///
  /// In en, this message translates to:
  /// **'No requests yet'**
  String get tr_no_requests;

  /// No description provided for @tr_limit_body.
  ///
  /// In en, this message translates to:
  /// **'Mark one as adopted or remove one to post a new animal.'**
  String get tr_limit_body;

  /// No description provided for @tr_go_animals.
  ///
  /// In en, this message translates to:
  /// **'Go to my animals'**
  String get tr_go_animals;

  /// No description provided for @tr_close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get tr_close;

  /// No description provided for @tr_published.
  ///
  /// In en, this message translates to:
  /// **'LISTING PUBLISHED'**
  String get tr_published;

  /// No description provided for @tr_now_on.
  ///
  /// In en, this message translates to:
  /// **'{name} is now on PetNet!'**
  String tr_now_on(Object name);

  /// No description provided for @tr_live.
  ///
  /// In en, this message translates to:
  /// **'Your post is live. We hope the perfect family finds them very soon.'**
  String get tr_live;

  /// No description provided for @tr_view_post.
  ///
  /// In en, this message translates to:
  /// **'View post'**
  String get tr_view_post;

  /// No description provided for @tr_back_home.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get tr_back_home;

  /// No description provided for @tr_edit_listing.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get tr_edit_listing;

  /// No description provided for @tr_mark_adopted.
  ///
  /// In en, this message translates to:
  /// **'Mark as adopted'**
  String get tr_mark_adopted;

  /// No description provided for @tr_f_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get tr_f_name;

  /// No description provided for @tr_f_age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get tr_f_age;

  /// No description provided for @tr_f_notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get tr_f_notes;

  /// No description provided for @tr_replace.
  ///
  /// In en, this message translates to:
  /// **'Replace photos'**
  String get tr_replace;

  /// No description provided for @tr_new_photos.
  ///
  /// In en, this message translates to:
  /// **'{count} / 3 new photos'**
  String tr_new_photos(Object count);

  /// No description provided for @tr_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get tr_save;

  /// No description provided for @tr_my_animals.
  ///
  /// In en, this message translates to:
  /// **'My animals'**
  String get tr_my_animals;

  /// No description provided for @tr_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load your animals'**
  String get tr_load_fail;

  /// No description provided for @tr_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get tr_retry;

  /// No description provided for @tr_none_posted.
  ///
  /// In en, this message translates to:
  /// **'You have not posted any animal yet.'**
  String get tr_none_posted;

  /// No description provided for @tr_delete_q.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String tr_delete_q(Object name);

  /// No description provided for @tr_no_undo.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get tr_no_undo;

  /// No description provided for @tr_urgent.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get tr_urgent;

  /// No description provided for @tr_sub_active.
  ///
  /// In en, this message translates to:
  /// **'Active subscription'**
  String get tr_sub_active;

  /// No description provided for @tr_sub_rejected.
  ///
  /// In en, this message translates to:
  /// **'Previous request was rejected. You can submit a new one.'**
  String get tr_sub_rejected;

  /// No description provided for @tr_sub_pending.
  ///
  /// In en, this message translates to:
  /// **'Request pending admin approval'**
  String get tr_sub_pending;

  /// No description provided for @tr_receipt_ok.
  ///
  /// In en, this message translates to:
  /// **'Receipt attached'**
  String get tr_receipt_ok;

  /// No description provided for @tr_tap_change.
  ///
  /// In en, this message translates to:
  /// **'{size} KB — tap to change'**
  String tr_tap_change(Object size);

  /// No description provided for @tr_sending.
  ///
  /// In en, this message translates to:
  /// **'Submitting...'**
  String get tr_sending;

  /// No description provided for @tr_password_min_8.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get tr_password_min_8;

  /// No description provided for @tr_role_invalid.
  ///
  /// In en, this message translates to:
  /// **'Please choose a valid role'**
  String get tr_role_invalid;

  /// No description provided for @tr_wilaya_required.
  ///
  /// In en, this message translates to:
  /// **'Choose your wilaya'**
  String get tr_wilaya_required;

  /// No description provided for @tr_account_created.
  ///
  /// In en, this message translates to:
  /// **'Account created'**
  String get tr_account_created;

  /// No description provided for @tr_signed_in.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get tr_signed_in;

  /// No description provided for @tr_signed_out.
  ///
  /// In en, this message translates to:
  /// **'Signed out'**
  String get tr_signed_out;

  /// No description provided for @tr_wrong_credentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password'**
  String get tr_wrong_credentials;

  /// No description provided for @tr_email_in_use.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get tr_email_in_use;

  /// No description provided for @tr_weak_password.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak'**
  String get tr_weak_password;

  /// No description provided for @tr_verify_email_sent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent'**
  String get tr_verify_email_sent;

  /// No description provided for @tr_verify_email_too_many.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait before resending.'**
  String get tr_verify_email_too_many;

  /// No description provided for @tr_verify_email_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not send verification email'**
  String get tr_verify_email_fail;

  /// No description provided for @tr_reset_email_sent.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for this email, a reset link was sent.'**
  String get tr_reset_email_sent;

  /// No description provided for @tr_account_deleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get tr_account_deleted;

  /// No description provided for @tr_wrong_password.
  ///
  /// In en, this message translates to:
  /// **'Wrong password'**
  String get tr_wrong_password;

  /// No description provided for @tr_recent_login.
  ///
  /// In en, this message translates to:
  /// **'Please sign in again to delete your account'**
  String get tr_recent_login;

  /// No description provided for @tr_too_many_attempts.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts, try again later'**
  String get tr_too_many_attempts;

  /// No description provided for @tr_species_required.
  ///
  /// In en, this message translates to:
  /// **'Please choose a species.'**
  String get tr_species_required;

  /// No description provided for @tr_age_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter an age.'**
  String get tr_age_required;

  /// No description provided for @tr_distance_negative.
  ///
  /// In en, this message translates to:
  /// **'Distance cannot be negative.'**
  String get tr_distance_negative;

  /// No description provided for @tr_signin_post.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to post an animal.'**
  String get tr_signin_post;

  /// No description provided for @tr_animal_id_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid animal id.'**
  String get tr_animal_id_invalid;

  /// No description provided for @tr_saved_update_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not update saved animals.'**
  String get tr_saved_update_fail;

  /// No description provided for @tr_conv_id_invalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid conversation id.'**
  String get tr_conv_id_invalid;

  /// No description provided for @tr_conv_mark_read_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not mark conversation as read.'**
  String get tr_conv_mark_read_fail;

  /// No description provided for @tr_msg_empty.
  ///
  /// In en, this message translates to:
  /// **'Message cannot be empty.'**
  String get tr_msg_empty;

  /// No description provided for @tr_msg_too_long.
  ///
  /// In en, this message translates to:
  /// **'Message is too long (max 1000 chars).'**
  String get tr_msg_too_long;

  /// No description provided for @tr_conv_not_participant.
  ///
  /// In en, this message translates to:
  /// **'Not a participant in this conversation.'**
  String get tr_conv_not_participant;

  /// No description provided for @tr_msg_send_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not send message.'**
  String get tr_msg_send_fail;

  /// No description provided for @tr_animals_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load animals.'**
  String get tr_animals_load_fail;

  /// No description provided for @tr_animals_search_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not search animals.'**
  String get tr_animals_search_fail;

  /// No description provided for @tr_saved_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load saved animals.'**
  String get tr_saved_load_fail;

  /// No description provided for @tr_conv_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load conversations.'**
  String get tr_conv_load_fail;

  /// No description provided for @tr_msg_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load messages.'**
  String get tr_msg_load_fail;

  /// No description provided for @tr_notif_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load notifications.'**
  String get tr_notif_load_fail;

  /// No description provided for @tr_directory_load_fail.
  ///
  /// In en, this message translates to:
  /// **'Could not load directory.'**
  String get tr_directory_load_fail;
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
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
