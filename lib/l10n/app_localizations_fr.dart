// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get welcome_title => 'Bienvenue sur PetNet';

  @override
  String get welcome_subtitle => 'Choisissez votre langue préférée';

  @override
  String get welcome_lang_en_caption => 'Anglais · LTR';

  @override
  String get welcome_lang_ar_caption => 'Arabe · RTL';

  @override
  String get welcome_lang_fr_caption => 'Français · LTR';

  @override
  String get welcome_slide1_title => 'Un foyer vous attend';

  @override
  String get welcome_slide1_subtitle =>
      'Découvrez des animaux affectueux près de chez vous, prêts pour une seconde chance.';

  @override
  String get welcome_slide2_title => 'Chaque demande compte';

  @override
  String get welcome_slide2_subtitle =>
      'Envoyez un message attentionné et rencontrez-les en toute simplicité et sécurité.';

  @override
  String get welcome_slide3_title => 'Une communauté bienveillante';

  @override
  String get welcome_slide3_subtitle =>
      'Refuges, vétérinaires et amis des animaux à travers l\'Algérie, ensemble.';

  @override
  String get welcome_get_started => 'Commencer';

  @override
  String get login_title => 'Bon retour';

  @override
  String get login_subtitle => 'Votre nouvel ami vous attend peut-être.';

  @override
  String get login_email_label => 'E-mail';

  @override
  String get login_email_hint => 'hello@example.com';

  @override
  String get login_email_required => 'Entrez votre e-mail';

  @override
  String get login_email_invalid => 'Entrez un e-mail valide';

  @override
  String get login_password_label => 'Mot de passe';

  @override
  String get login_password_hint => 'Votre mot de passe';

  @override
  String get login_password_required => 'Entrez votre mot de passe';

  @override
  String get login_forgot_password => 'Mot de passe oublié ?';

  @override
  String get login_password_reset_feature => 'Réinitialisation du mot de passe';

  @override
  String get login_sign_in_button => 'Se connecter';

  @override
  String get login_new_to_petnet => 'Nouveau sur PetNet ?';

  @override
  String get login_create_account_link => 'Créer un compte';

  @override
  String get login_fix_fields => 'Veuillez corriger les champs indiqués';

  @override
  String get signup_title => 'Créer un compte';

  @override
  String get signup_subtitle =>
      'Rejoignez la communauté solidaire des animaux en Algérie.';

  @override
  String get signup_name_label => 'Nom complet';

  @override
  String get signup_name_hint => 'Votre nom';

  @override
  String get signup_name_required => 'Entrez votre nom complet';

  @override
  String get signup_email_label => 'E-mail';

  @override
  String get signup_email_hint => 'hello@example.com';

  @override
  String get signup_email_required => 'Entrez votre e-mail';

  @override
  String get signup_email_invalid => 'Entrez un e-mail valide';

  @override
  String get signup_password_label => 'Mot de passe';

  @override
  String get signup_password_hint => 'Au moins 8 caractères';

  @override
  String get signup_password_required => 'Entrez un mot de passe';

  @override
  String get signup_password_min_length => 'Utilisez au moins 8 caractères';

  @override
  String get signup_wilaya_label => 'Wilaya';

  @override
  String get signup_wilaya_hint => 'Sélectionnez votre wilaya';

  @override
  String get signup_wilaya_picker_title => 'Sélectionnez votre wilaya';

  @override
  String get signup_wilaya_required => 'Choisissez votre wilaya';

  @override
  String get signup_joining_as => 'Je m\'inscris en tant que';

  @override
  String get signup_role_adopter_title => 'Adoptant';

  @override
  String get signup_role_adopter_desc =>
      'Je souhaite adopter ou accueillir un animal.';

  @override
  String get signup_role_adopter_tag => 'Parcourir, demander, enregistrer.';

  @override
  String get signup_role_owner_title => 'Propriétaire';

  @override
  String get signup_role_owner_desc =>
      'Je dois confier mon animal à une nouvelle famille.';

  @override
  String get signup_role_owner_tag => 'Jusqu\'à 5 animaux, gratuit.';

  @override
  String get signup_role_shelter_title => 'Refuge / Sauveteur';

  @override
  String get signup_role_shelter_desc => 'Je gère un refuge ou un sauvetage.';

  @override
  String get signup_role_shelter_tag =>
      '2 animaux gratuits, abonnez-vous pour 3 ou plus.';

  @override
  String get signup_create_button => 'Créer un compte';

  @override
  String get signup_already_account => 'Vous avez déjà un compte ?';

  @override
  String get signup_sign_in_link => 'Se connecter';

  @override
  String get signup_fix_fields => 'Veuillez corriger les champs indiqués';

  @override
  String get home_welcome_default => 'Bienvenue sur PetNet';

  @override
  String home_welcome_name(String name) {
    return 'Bienvenue, $name';
  }

  @override
  String get home_search_hint => 'Rechercher animaux, refuges, vétérinaires';

  @override
  String get home_chip_all => 'Tous';

  @override
  String get home_chip_dogs => 'Chiens';

  @override
  String get home_chip_cats => 'Chats';

  @override
  String get home_chip_birds => 'Oiseaux';

  @override
  String get home_chip_other => 'Autres';

  @override
  String get home_urgent_title => 'Animaux ayant besoin d\'aide';

  @override
  String get home_urgent_empty => 'Aucun animal urgent dans cette catégorie.';

  @override
  String get home_nearby_title => 'Près de vous';

  @override
  String get home_nearby_empty =>
      'Aucun animal près de vous dans cette catégorie.';

  @override
  String get home_see_all => 'Voir tout';

  @override
  String get home_retry_button => 'Réessayer';

  @override
  String get home_error_load => 'Impossible de charger les animaux.';

  @override
  String get nav_home => 'Accueil';

  @override
  String get nav_search => 'Chercher';

  @override
  String get nav_saved => 'Favoris';

  @override
  String get nav_post => 'Publier';

  @override
  String get nav_requests => 'Demandes';

  @override
  String get nav_profile => 'Profil';

  @override
  String get search_title => 'Recherche';

  @override
  String get search_hint => 'Rechercher par nom ou race';

  @override
  String get search_eyebrow => 'UN AMI VOUS ATTEND';

  @override
  String get search_result_one => '1 animal trouvé';

  @override
  String search_results_many(int count) {
    return '$count animaux trouvés';
  }

  @override
  String get search_sort_nearest => 'Plus proche';

  @override
  String get search_sort_farthest => 'Plus éloigné';

  @override
  String get search_sort_name => 'Nom (A-Z)';

  @override
  String get search_empty_title => 'Aucun animal ne correspond';

  @override
  String get search_empty_subtitle =>
      'Essayez de modifier vos filtres ou votre recherche.';

  @override
  String get search_clear_filters => 'Effacer les filtres';

  @override
  String get search_retry => 'Réessayer';

  @override
  String get filters_title => 'Filtres';

  @override
  String get filters_reset_all => 'Tout effacer';

  @override
  String get filters_search_hint => 'Rechercher par nom ou race';

  @override
  String get filters_tab_animals => 'Animaux';

  @override
  String get filters_tab_organizations => 'Organisations';

  @override
  String get filters_species_title => 'Espèce';

  @override
  String get filters_species_all => 'Tous';

  @override
  String get filters_species_dogs => 'Chiens';

  @override
  String get filters_species_cats => 'Chats';

  @override
  String get filters_species_birds => 'Oiseaux';

  @override
  String get filters_species_rabbits => 'Lapins';

  @override
  String get filters_species_other => 'Autres';

  @override
  String get filters_age_title => 'Âge';

  @override
  String get filters_age_baby => 'Bébé · moins de 6 mois';

  @override
  String get filters_age_young => 'Jeune';

  @override
  String get filters_age_adult => 'Adulte';

  @override
  String get filters_age_senior => 'Senior';

  @override
  String get filters_age_range_label => 'Tranche choisie';

  @override
  String filters_age_range_value(int min, int max) {
    return '$min - $max ans';
  }

  @override
  String get filters_age_max_label => '15 ans';

  @override
  String get filters_sex_title => 'Sexe';

  @override
  String get filters_sex_any => 'Indifférent';

  @override
  String get filters_sex_male => 'Mâle';

  @override
  String get filters_sex_female => 'Femelle';

  @override
  String get filters_size_title => 'Taille';

  @override
  String get filters_size_any => 'Toutes';

  @override
  String get filters_size_small => 'Petit';

  @override
  String get filters_size_medium => 'Moyen';

  @override
  String get filters_size_large => 'Grand';

  @override
  String get filters_reset => 'Réinitialiser';

  @override
  String get filters_show_one_result => 'Voir 1 résultat';

  @override
  String filters_show_results(int count) {
    return 'Voir $count résultats';
  }

  @override
  String get details_share => 'Partager';

  @override
  String get details_health => 'Santé';

  @override
  String get details_temperament => 'Tempérament';

  @override
  String get details_story_her => 'Son histoire';

  @override
  String get details_story_his => 'Son histoire';

  @override
  String get details_story_their => 'Son histoire';

  @override
  String get details_send_request => 'Envoyer une demande';

  @override
  String get saved_title => 'Animaux enregistrés';

  @override
  String get saved_retry => 'Réessayer';

  @override
  String get saved_empty_title => 'Aucun animal enregistré';

  @override
  String get saved_empty_subtitle =>
      'Appuyez sur le cœur d\'un animal pour l\'enregistrer ici.';

  @override
  String get directory_title => 'Annuaire communautaire';

  @override
  String get directory_search_hint => 'Rechercher une organisation...';

  @override
  String get directory_tab_shelters => 'Refuges';

  @override
  String get directory_tab_vets => 'Vétérinaires';

  @override
  String get directory_tab_pet_stores => 'Animaleries';

  @override
  String get directory_empty => 'Aucune organisation ne correspond.';

  @override
  String get directory_trusted_title => 'Partenaires de confiance';

  @override
  String get directory_trusted_subtitle =>
      'Les profils professionnels sont vérifiés par PetNet.';

  @override
  String get directory_verified => 'Vérifié';
}
