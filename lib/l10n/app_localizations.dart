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

  /// No description provided for @settings_title.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_title;

  /// No description provided for @settings_preferences.
  ///
  /// In en, this message translates to:
  /// **'PREFERENCES'**
  String get settings_preferences;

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

  /// No description provided for @settings_push_notifications.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get settings_push_notifications;

  /// No description provided for @settings_message_previews.
  ///
  /// In en, this message translates to:
  /// **'Message previews'**
  String get settings_message_previews;

  /// No description provided for @settings_support_legal.
  ///
  /// In en, this message translates to:
  /// **'SUPPORT & LEGAL'**
  String get settings_support_legal;

  /// No description provided for @settings_privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settings_privacy;

  /// No description provided for @settings_help_center.
  ///
  /// In en, this message translates to:
  /// **'Help center'**
  String get settings_help_center;

  /// No description provided for @settings_about.
  ///
  /// In en, this message translates to:
  /// **'About PetNet'**
  String get settings_about;

  /// No description provided for @settings_account.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT'**
  String get settings_account;

  /// No description provided for @settings_logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get settings_logout;

  /// No description provided for @settings_logout_confirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get settings_logout_confirm;

  /// No description provided for @settings_delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settings_delete_account;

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

  /// No description provided for @help_faq.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get help_faq;

  /// No description provided for @help_privacy_title.
  ///
  /// In en, this message translates to:
  /// **'Privacy, simply explained'**
  String get help_privacy_title;

  /// No description provided for @help_privacy_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your trust matters.'**
  String get help_privacy_subtitle;

  /// No description provided for @help_terms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get help_terms;

  /// No description provided for @help_full_privacy.
  ///
  /// In en, this message translates to:
  /// **'Full privacy policy'**
  String get help_full_privacy;

  /// No description provided for @help_contact.
  ///
  /// In en, this message translates to:
  /// **'Contact PetNet'**
  String get help_contact;

  /// No description provided for @help_our_mission.
  ///
  /// In en, this message translates to:
  /// **'Our mission'**
  String get help_our_mission;

  /// No description provided for @help_version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get help_version;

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

  /// No description provided for @profile_edit.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profile_edit;

  /// No description provided for @profile_saved_animals.
  ///
  /// In en, this message translates to:
  /// **'Saved animals'**
  String get profile_saved_animals;

  /// No description provided for @profile_no_saved_animals.
  ///
  /// In en, this message translates to:
  /// **'No saved animals yet'**
  String get profile_no_saved_animals;

  /// No description provided for @profile_saved_animals_hint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on an animal to save it here.'**
  String get profile_saved_animals_hint;

  /// No description provided for @profile_my_requests.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get profile_my_requests;

  /// No description provided for @profile_recent_requests.
  ///
  /// In en, this message translates to:
  /// **'Recent requests'**
  String get profile_recent_requests;

  /// No description provided for @profile_my_animals.
  ///
  /// In en, this message translates to:
  /// **'My animals'**
  String get profile_my_animals;

  /// No description provided for @profile_animals_posted.
  ///
  /// In en, this message translates to:
  /// **'Animals posted'**
  String get profile_animals_posted;

  /// No description provided for @profile_no_animals.
  ///
  /// In en, this message translates to:
  /// **'You have not posted any animal yet.'**
  String get profile_no_animals;

  /// No description provided for @profile_post_animal.
  ///
  /// In en, this message translates to:
  /// **'Post an animal'**
  String get profile_post_animal;

  /// No description provided for @profile_shelter_dashboard.
  ///
  /// In en, this message translates to:
  /// **'Shelter dashboard'**
  String get profile_shelter_dashboard;

  /// No description provided for @profile_verified_shelter.
  ///
  /// In en, this message translates to:
  /// **'Verified shelter'**
  String get profile_verified_shelter;

  /// No description provided for @profile_contact_shelter.
  ///
  /// In en, this message translates to:
  /// **'Contact shelter'**
  String get profile_contact_shelter;

  /// No description provided for @profile_about_us.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get profile_about_us;

  /// No description provided for @profile_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get profile_available;

  /// No description provided for @profile_adopted.
  ///
  /// In en, this message translates to:
  /// **'Adopted'**
  String get profile_adopted;

  /// No description provided for @profile_no_description.
  ///
  /// In en, this message translates to:
  /// **'No description added yet.'**
  String get profile_no_description;

  /// No description provided for @edit_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get edit_profile_title;

  /// No description provided for @edit_profile_change_photo.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get edit_profile_change_photo;

  /// No description provided for @edit_profile_full_name.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get edit_profile_full_name;

  /// No description provided for @edit_profile_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get edit_profile_name_hint;

  /// No description provided for @edit_profile_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get edit_profile_email;

  /// No description provided for @edit_profile_email_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get edit_profile_email_hint;

  /// No description provided for @edit_profile_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get edit_profile_phone;

  /// No description provided for @edit_profile_phone_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone'**
  String get edit_profile_phone_hint;

  /// No description provided for @edit_profile_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get edit_profile_location;

  /// No description provided for @edit_profile_location_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your location'**
  String get edit_profile_location_hint;

  /// No description provided for @edit_profile_organization_details.
  ///
  /// In en, this message translates to:
  /// **'Organisation details'**
  String get edit_profile_organization_details;

  /// No description provided for @edit_profile_organization_name.
  ///
  /// In en, this message translates to:
  /// **'Organisation name'**
  String get edit_profile_organization_name;

  /// No description provided for @edit_profile_organization_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter organisation name'**
  String get edit_profile_organization_hint;

  /// No description provided for @edit_profile_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get edit_profile_description;

  /// No description provided for @edit_profile_description_hint.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your organisation'**
  String get edit_profile_description_hint;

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
