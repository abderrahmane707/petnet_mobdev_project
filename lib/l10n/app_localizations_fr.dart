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

  @override
  String get profile_title => 'Mon profil';

  @override
  String get profile_load_error => 'Impossible de charger le profil';

  @override
  String get profile_retry => 'Réessayer';

  @override
  String get profile_try_again => 'Réessayer';

  @override
  String get profile_edit_button => 'Modifier le profil';

  @override
  String get profile_edit_my_button => 'Modifier mon profil';

  @override
  String get profile_role_adopter => 'Ami des animaux';

  @override
  String get profile_role_owner => 'Propriétaire';

  @override
  String get profile_role_shelter => 'Refuge vérifié';

  @override
  String get profile_tab_saved => 'Animaux enregistrés';

  @override
  String get profile_tab_requests => 'Mes demandes';

  @override
  String get profile_recent_requests => 'Demandes récentes';

  @override
  String get profile_saved_empty_title => 'Aucun animal enregistré';

  @override
  String get profile_saved_empty_subtitle =>
      'Appuyez sur le cœur d\'un animal pour l\'enregistrer ici.';

  @override
  String get profile_my_animals_title => 'Mes animaux';

  @override
  String get profile_animals_posted => 'Animaux publiés';

  @override
  String profile_limit_reached(int limit) {
    return 'Vous avez atteint la limite de $limit animaux';
  }

  @override
  String get profile_remaining_one => 'Vous pouvez publier 1 animal de plus';

  @override
  String profile_remaining_many(int count) {
    return 'Vous pouvez publier $count animaux de plus';
  }

  @override
  String get profile_my_animals_error => 'Impossible de charger vos animaux';

  @override
  String get profile_my_animals_empty =>
      'Vous n\'avez pas encore publié d\'animal.';

  @override
  String get profile_post_animal => 'Publier un animal';

  @override
  String profile_delete_title(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get profile_delete_message =>
      'Cette annonce sera supprimée pour tout le monde. Cette action est irréversible.';

  @override
  String get profile_delete_confirm => 'Supprimer';

  @override
  String get profile_animal_details_error =>
      'Impossible de charger les détails de l\'animal.';

  @override
  String get profile_no_description =>
      'Aucune description ajoutée pour le moment.';

  @override
  String get profile_contact_shelter => 'Contacter le refuge';

  @override
  String get profile_stat_animals => 'Animaux';

  @override
  String get profile_stat_adopted => 'Adoptés';

  @override
  String get profile_stat_available => 'Disponibles';

  @override
  String get profile_our_animals => 'Nos animaux';

  @override
  String get profile_shelter_dashboard => 'Tableau de bord du refuge';

  @override
  String get profile_about_us => 'À propos de nous';

  @override
  String get edit_profile_title => 'Modifier le profil';

  @override
  String get edit_profile_no_user => 'Aucun utilisateur trouvé';

  @override
  String get edit_profile_change_photo => 'Changer la photo';

  @override
  String get edit_profile_name_label => 'Nom complet';

  @override
  String get edit_profile_name_hint => 'Entrez votre nom';

  @override
  String get edit_profile_email_label => 'E-mail';

  @override
  String get edit_profile_email_hint => 'Entrez votre e-mail';

  @override
  String get edit_profile_phone_label => 'Numéro de téléphone';

  @override
  String get edit_profile_phone_hint => 'Entrez votre téléphone';

  @override
  String get edit_profile_location_label => 'Localisation';

  @override
  String get edit_profile_location_hint => 'Entrez votre localisation';

  @override
  String get edit_profile_org_section => 'Détails de l\'organisation';

  @override
  String get edit_profile_org_name_label => 'Nom de l\'organisation';

  @override
  String get edit_profile_org_name_hint => 'Entrez le nom de l\'organisation';

  @override
  String get edit_profile_desc_label => 'Description';

  @override
  String get edit_profile_desc_hint => 'Parlez-nous de votre organisation';

  @override
  String get edit_profile_save => 'Enregistrer';

  @override
  String get edit_profile_cancel => 'Annuler';

  @override
  String get settings_title => 'Paramètres';

  @override
  String get settings_choose_language => 'Choisissez votre langue';

  @override
  String get settings_language_error => 'Impossible de changer la langue';

  @override
  String get settings_section_preferences => 'PRÉFÉRENCES';

  @override
  String get settings_language => 'Langue';

  @override
  String get settings_notifications => 'Notifications';

  @override
  String get settings_push => 'Notifications push';

  @override
  String get settings_previews => 'Aperçu des messages';

  @override
  String get settings_section_support => 'AIDE ET MENTIONS LÉGALES';

  @override
  String get settings_privacy => 'Confidentialité';

  @override
  String get settings_help => 'Centre d\'aide';

  @override
  String get settings_about => 'À propos de PetNet';

  @override
  String get settings_section_account => 'COMPTE';

  @override
  String get settings_logout => 'Se déconnecter';

  @override
  String get settings_logout_confirm_msg =>
      'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get settings_delete_account => 'Supprimer le compte';

  @override
  String get help_title_help => 'Centre d\'aide';

  @override
  String get help_title_privacy => 'Confidentialité';

  @override
  String get help_title_about => 'À propos de PetNet';

  @override
  String get help_faq_heading => 'Questions fréquentes';

  @override
  String get help_faq1_q => 'Comment fonctionne l\'adoption ?';

  @override
  String get help_faq1_a =>
      'Envoyez une demande attentionnée depuis le profil d\'un animal. L\'annonceur vous contactera pour organiser une rencontre en toute sécurité.';

  @override
  String get help_faq2_q => 'Les organisations sont-elles vérifiées ?';

  @override
  String get help_faq2_a =>
      'Les refuges et vétérinaires sont examinés par PetNet avant d\'obtenir le badge Vérifié.';

  @override
  String get help_faq3_q => 'Comment signaler une annonce ?';

  @override
  String get help_privacy_heading => 'La confidentialité, simplement expliquée';

  @override
  String get help_privacy_card_title => 'Votre confiance compte.';

  @override
  String get help_privacy_card_body =>
      'Nous collectons uniquement ce dont PetNet a besoin pour relier les animaux à des foyers sûrs. Vos coordonnées ne sont jamais vendues et les adresses précises restent privées jusqu\'à ce que vous choisissiez de les partager.';

  @override
  String get help_legal_terms => 'Conditions d\'utilisation';

  @override
  String get help_legal_policy => 'Politique de confidentialité complète';

  @override
  String get help_legal_contact => 'Contacter PetNet';

  @override
  String get help_about_tagline =>
      'Un réseau bienveillant pour les animaux d\'Algérie et ceux qui en prennent soin.';

  @override
  String get help_about_mission_title => 'Notre mission';

  @override
  String get help_about_mission_body =>
      'PetNet met en relation les refuges, propriétaires et adoptants à travers l\'Algérie, afin que chaque animal trouve un foyer sûr et aimant.';

  @override
  String get help_about_version => 'Version';

  @override
  String get post_title => 'Publier un animal';

  @override
  String get post_save_draft => 'Enregistrer le brouillon';

  @override
  String get post_subtitle => 'Aidez la bonne famille à faire sa connaissance.';

  @override
  String post_quota_used(int used, int limit) {
    return '$used sur $limit utilisés';
  }

  @override
  String get post_gallery_error => 'Impossible d\'ouvrir la galerie';

  @override
  String get post_fix_fields => 'Veuillez corriger les champs indiqués';

  @override
  String get post_photo_required => 'Ajoutez au moins une photo';

  @override
  String get post_add_photos => 'Ajouter des photos';

  @override
  String post_up_to_photos(int max) {
    return 'Jusqu\'à $max';
  }

  @override
  String get post_name_label => 'Nom de l\'animal';

  @override
  String get post_name_hint => 'ex. Rami';

  @override
  String get post_name_required => 'Entrez le nom de l\'animal';

  @override
  String get post_species_label => 'Espèce';

  @override
  String get post_species_cat => 'Chat';

  @override
  String get post_species_dog => 'Chien';

  @override
  String get post_species_bird => 'Oiseau';

  @override
  String get post_species_rabbit => 'Lapin';

  @override
  String get post_species_other => 'Autre';

  @override
  String get post_age_label => 'Âge';

  @override
  String get post_age_hint => 'Exemple : 2 ans';

  @override
  String get post_age_required => 'Entrez l\'âge';

  @override
  String get post_age_invalid =>
      'Utilisez un format comme « 2 years » ou « 8 months »';

  @override
  String get post_sex_label => 'Sexe';

  @override
  String get post_sex_male => 'Mâle';

  @override
  String get post_sex_female => 'Femelle';

  @override
  String get post_sex_unknown => 'Inconnu';

  @override
  String get post_size_label => 'Taille';

  @override
  String get post_size_small => 'Petit';

  @override
  String get post_size_medium => 'Moyen';

  @override
  String get post_size_large => 'Grand';

  @override
  String get post_vaccination_label => 'Vaccination';

  @override
  String get post_vaccination_yes => 'Vacciné';

  @override
  String get post_vaccination_no => 'Non vacciné';

  @override
  String get post_vaccination_unknown => 'Inconnu';

  @override
  String get post_notes_label => 'Informations complémentaires';

  @override
  String get post_notes_hint => 'Décrivez l\'animal et sa personnalité...';

  @override
  String get post_submit_button => 'Publier l\'animal';

  @override
  String get post_cancel_button => 'Annuler';

  @override
  String get dashboard_welcome_back => 'Bon retour,';

  @override
  String get dashboard_active_listings => 'Annonces actives';

  @override
  String get dashboard_placed_month => 'Adoptés ce mois-ci';

  @override
  String get dashboard_incoming_requests => 'Demandes reçues';

  @override
  String get dashboard_see_all => 'Voir tout';

  @override
  String get dashboard_caught_up => 'Vous êtes à jour';

  @override
  String get dashboard_post_animal => 'Publier un animal';

  @override
  String get dashboard_free_plan_badge => 'FORFAIT GRATUIT';

  @override
  String dashboard_free_plan_usage(int used, int limit) {
    return 'Animaux gratuits utilisés : $used sur $limit';
  }

  @override
  String dashboard_subscribe_cta(int count) {
    return 'Abonnez-vous pour $count animaux ou plus';
  }

  @override
  String get dashboard_plus_badge => 'COMMUNITY PLUS';

  @override
  String get dashboard_active_badge => 'Actif';

  @override
  String get dashboard_plus_title => 'Community Plus — Actif';

  @override
  String get dashboard_plus_subtitle =>
      'Animaux illimités · Renouvellement le 12 juin 2025';

  @override
  String get dashboard_manage_sub => 'Gérer l\'abonnement ›';

  @override
  String get plans_title => 'Choisissez votre forfait';

  @override
  String get plans_subtitle =>
      'Un soutien simple pour ceux qui accomplissent un travail au grand cœur.';

  @override
  String get plans_free_badge => 'GRATUIT';

  @override
  String get plans_free_title => 'Essentiel Communauté';

  @override
  String get plans_per_month => '/ mois';

  @override
  String plans_free_feat1(int count) {
    return 'Jusqu\'à $count annonces actives';
  }

  @override
  String get plans_free_feat2 => 'Recevoir des demandes d\'adoption';

  @override
  String get plans_free_feat3 => 'Profil communautaire';

  @override
  String get plans_current_plan => 'Forfait actuel';

  @override
  String get plans_plus_badge => 'COMMUNITY PLUS';

  @override
  String get plans_plus_title => 'Plus de visibilité, plus de sauvetages';

  @override
  String get plans_plus_feat1 => 'Annonces actives illimitées';

  @override
  String get plans_plus_feat2 => 'Mise en avant dans les recherches';

  @override
  String get plans_plus_feat3 => 'Tableau de bord et statistiques du refuge';

  @override
  String get plans_plus_feat4 => 'Badge partenaire vérifié';

  @override
  String get plans_choose_plus => 'Choisir Community Plus';

  @override
  String get plans_most_loved => 'LE PLUS APPRÉCIÉ';

  @override
  String get limit_sheet_title => 'Limite du forfait gratuit atteinte';

  @override
  String limit_sheet_body(int count) {
    return 'Abonnez-vous pour publier $count animaux ou plus et gérer toutes les demandes.';
  }

  @override
  String get limit_sheet_per_month => 'par mois';

  @override
  String get limit_sheet_see_plans => 'Voir les forfaits';

  @override
  String get limit_sheet_not_now => 'Pas maintenant';

  @override
  String get sub_title => 'Demande d\'abonnement';

  @override
  String get sub_sent_snackbar =>
      'Demande d\'abonnement envoyée (démo uniquement)';

  @override
  String get sub_plan_name => 'Community Plus';

  @override
  String get sub_plan_price => '1 200 DA / mois';

  @override
  String get sub_change => 'Modifier';

  @override
  String get sub_choose_method => 'Choisissez un mode de paiement';

  @override
  String get sub_method_baridimob => 'BaridiMob';

  @override
  String get sub_method_ccp => 'Virement CCP';

  @override
  String get sub_method_transfer_desc => 'Coordonnées affichées ensuite';

  @override
  String get sub_method_cash => 'Espèces chez un partenaire';

  @override
  String get sub_method_cash_desc => 'Points partenaires sélectionnés';

  @override
  String get sub_payment_ref_label => 'RÉFÉRENCE DE PAIEMENT';

  @override
  String get sub_payment_ref_help =>
      'Veuillez inclure cette référence lors de votre virement afin que nous puissions le confirmer rapidement.';

  @override
  String get sub_upload_receipt => 'Téléverser le reçu';

  @override
  String get sub_upload_title => 'Téléverser le reçu de paiement';

  @override
  String get sub_upload_formats => 'JPG, PNG ou PDF';

  @override
  String get sub_waiting_title => 'En attente de confirmation';

  @override
  String get sub_waiting_body =>
      'La plupart des paiements sont vérifiés sous un jour ouvrable.';

  @override
  String get sub_submit_button => 'Envoyer la demande';

  @override
  String get requests_title => 'Demandes';

  @override
  String get requests_tab_received => 'Reçues';

  @override
  String get requests_tab_sent => 'Envoyées';

  @override
  String get requests_caught_up => 'Vous êtes à jour';

  @override
  String requests_item_title(String type, String animalName) {
    return 'Demande ($type) - $animalName';
  }

  @override
  String get adopt_req_title => 'Envoyer une demande';

  @override
  String get adopt_req_sent => 'Demande envoyée';

  @override
  String get adopt_req_adopt => 'Adopter';

  @override
  String get adopt_req_foster => 'Famille d\'accueil';

  @override
  String get adopt_req_housing_label => 'Votre logement';

  @override
  String get adopt_req_housing_apartment => 'Appartement';

  @override
  String get adopt_req_housing_house => 'Maison avec jardin';

  @override
  String get adopt_req_housing_shared => 'Logement partagé';

  @override
  String get adopt_req_housing_other => 'Autre';

  @override
  String get adopt_req_pets_label => 'Avez-vous d\'autres animaux ?';

  @override
  String get adopt_req_pets_none => 'Aucun autre animal';

  @override
  String get adopt_req_pets_cats => 'Oui, des chats';

  @override
  String get adopt_req_pets_dogs => 'Oui, des chiens';

  @override
  String get adopt_req_pets_other => 'Oui, d\'autres animaux';

  @override
  String get adopt_req_exp_label => 'Expérience avec les animaux';

  @override
  String get adopt_req_exp_first => 'Première adoption';

  @override
  String get adopt_req_exp_some => 'Un peu d\'expérience';

  @override
  String get adopt_req_exp_experienced => 'Propriétaire expérimenté';

  @override
  String get adopt_req_message_label => 'Message au refuge';

  @override
  String adopt_req_message_hint(String name) {
    return 'Expliquez pourquoi $name serait heureux avec vous...';
  }

  @override
  String get adopt_req_note_title => 'Un message attentionné aide beaucoup.';

  @override
  String get adopt_req_note_body =>
      'Partagez votre quotidien, votre foyer et le cadre de vie que vous pouvez offrir.';

  @override
  String get adopt_req_submit => 'Envoyer la demande';

  @override
  String get animal_in_your_wilaya => 'Dans votre wilaya';

  @override
  String animal_distance_km(String distance) {
    return '$distance km';
  }

  @override
  String get messages_title => 'Messages';

  @override
  String get messages_search_hint => 'Rechercher des messages...';

  @override
  String get messages_empty => 'Aucune conversation pour le moment.';

  @override
  String get messages_search_empty =>
      'Aucune conversation ne correspond à votre recherche.';

  @override
  String get messages_load_error => 'Impossible de charger les conversations.';

  @override
  String get messages_retry => 'Réessayer';

  @override
  String get chat_open_failed =>
      'Connectez-vous pour discuter ou choisissez un autre utilisateur.';

  @override
  String get chat_send_failed => 'Impossible d\'envoyer le message.';

  @override
  String get chat_empty => 'Aucun message pour le moment. Dites bonjour !';

  @override
  String get chat_load_error => 'Impossible de charger les messages.';

  @override
  String get chat_input_hint => 'Écrire un message...';

  @override
  String get chat_today => 'Aujourd\'hui';

  @override
  String get details_message_owner => 'Contacter le propriétaire';

  @override
  String get details_edit => 'Modifier';

  @override
  String get adopt_req_own_animal =>
      'Vous ne pouvez pas envoyer de demande pour votre propre animal.';

  @override
  String get notifications_chat_fallback => 'Conversation';

  @override
  String get notifications_chat_unavailable =>
      'Impossible d\'ouvrir cette conversation.';

  @override
  String get reset_password_title => 'Réinitialiser le mot de passe';

  @override
  String get reset_password_subtitle =>
      'Entrez votre e-mail et nous vous enverrons un lien de réinitialisation.';

  @override
  String get reset_password_button => 'Envoyer le lien';

  @override
  String get reset_password_generic_sent =>
      'Si un compte existe pour cet e-mail, un lien de réinitialisation a été envoyé.';

  @override
  String get delete_account_title => 'Supprimer le compte ?';

  @override
  String get delete_account_message =>
      'Cela supprime définitivement votre profil, vos favoris, vos notifications et vos données privées, marque vos annonces comme supprimées et annule vos demandes. Entrez votre mot de passe pour confirmer.';

  @override
  String get delete_account_password_hint => 'Entrez votre mot de passe';

  @override
  String get delete_account_cancel => 'Annuler';

  @override
  String get delete_account_confirm => 'Supprimer';

  @override
  String get verify_email_title => 'Vérifiez votre e-mail';

  @override
  String verify_email_subtitle(String email) {
    return 'Nous avons envoyé un lien de vérification à $email. Ouvrez-le pour activer votre compte.';
  }

  @override
  String get verify_email_spam_hint =>
      'Si vous ne le voyez pas, vérifiez votre dossier spam ou courrier indésirable.';

  @override
  String get verify_email_check_button => 'J\'ai vérifié mon e-mail';

  @override
  String get verify_email_not_yet =>
      'Votre e-mail n\'est pas encore vérifié. Ouvrez le lien dans votre boîte de réception.';

  @override
  String get verify_email_verified => 'E-mail vérifié !';

  @override
  String get verify_email_resend_button => 'Renvoyer l\'e-mail';

  @override
  String verify_email_resend_cooldown(int seconds) {
    return 'Renvoyer l\'e-mail ($seconds s)';
  }

  @override
  String get verify_email_sign_out => 'Se déconnecter';

  @override
  String get verify_email_sign_out_msg =>
      'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get delete_account_error_wrong_password =>
      'Mot de passe incorrect. Veuillez réessayer.';

  @override
  String get delete_account_error_offline =>
      'Aucune connexion Internet. Veuillez réessayer en ligne.';

  @override
  String get delete_account_error_recent_login =>
      'Veuillez vous reconnecter pour supprimer votre compte.';

  @override
  String get delete_account_error_too_many =>
      'Trop de tentatives. Patientez puis réessayez.';

  @override
  String get delete_account_error_generic =>
      'Impossible de supprimer votre compte. Veuillez réessayer.';

  @override
  String get directory_load_error => 'Impossible de charger l\'annuaire.';

  @override
  String get directory_no_phone => 'Numéro de téléphone non disponible.';

  @override
  String get offline_banner => 'Vous êtes hors ligne';

  @override
  String get age_unit_months => 'Mois';

  @override
  String get age_unit_years => 'Ans';

  @override
  String age_months_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
    );
    return '$_temp0';
  }

  @override
  String age_years_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '1 an',
    );
    return '$_temp0';
  }

  @override
  String age_months_decimal(String value) {
    return '$value mois';
  }

  @override
  String age_years_decimal(String value) {
    return '$value ans';
  }

  @override
  String get age_error_required => 'Veuillez saisir l\'âge.';

  @override
  String get age_error_invalid =>
      'Entrez un nombre positif valide (max 1 décimale).';

  @override
  String get age_error_out_of_range =>
      'L\'âge doit être compris entre 1 et 99 mois ou jusqu\'à 30 ans.';

  @override
  String get splash_tagline => 'Un réseau,\nd\'innombrables secondes chances';

  @override
  String get splash_tap_to_continue => 'Appuyez n\'importe où pour continuer';

  @override
  String get urgent_title => 'Animaux ayant besoin d\'aide';

  @override
  String urgent_waiting_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count animaux vous attendent',
      one: '1 animal vous attend',
      zero: 'Aucun animal n\'attend pour le moment',
    );
    return '$_temp0';
  }

  @override
  String get urgent_empty => 'Aucun animal dans cette catégorie.';

  @override
  String get urgent_chip_injured => 'Blessé';

  @override
  String card_waiting_days(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Attend depuis $count jours',
      one: 'Attend depuis 1 jour',
      zero: 'En attente depuis aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get card_help_now => 'Aider maintenant';

  @override
  String get status_available => 'Disponible';

  @override
  String get status_pending => 'En attente';

  @override
  String get status_urgent => 'Urgent';

  @override
  String get status_adopted => 'Adopté';

  @override
  String get condition_injured => 'Blessé';

  @override
  String get condition_abandoned => 'Abandonné';

  @override
  String get shelter_verified_shelter => 'Refuge vérifié';

  @override
  String get shelter_verified_vet => 'Vétérinaire vérifié';

  @override
  String get shelter_verified_store => 'Boutique vérifiée';

  @override
  String get shelter_message_shelter => 'Contacter le refuge';

  @override
  String get shelter_message_clinic => 'Contacter la clinique';

  @override
  String get shelter_message_store => 'Contacter la boutique';

  @override
  String get shelter_phone => 'Téléphone';

  @override
  String get shelter_not_shared => 'Non communiqué';

  @override
  String get shelter_hours => 'Horaires';

  @override
  String get shelter_not_set => 'Non renseignés';

  @override
  String get shelter_about_us => 'À propos';

  @override
  String get shelter_no_description => 'Aucune description pour le moment.';

  @override
  String get shelter_animals_in_care => 'Animaux à notre charge';

  @override
  String shelter_listings_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count annonces',
      one: '1 annonce',
      zero: '0 annonce',
    );
    return '$_temp0';
  }

  @override
  String get shelter_no_animals => 'Aucun animal listé pour le moment.';

  @override
  String get notifications_title => 'Notifications';

  @override
  String get notifications_mark_all_read => 'Tout marquer comme lu';

  @override
  String get notifications_load_error =>
      'Impossible de charger les notifications';

  @override
  String get notifications_empty => 'Aucune notification pour le moment';

  @override
  String get notifications_today => 'Aujourd\'hui';

  @override
  String get notifications_earlier => 'Plus tôt';

  @override
  String get notifications_footer_title => 'C\'est tout pour le moment';

  @override
  String get notifications_footer_subtitle => 'Ce petit veille au grain.';

  @override
  String get chat_attachments => 'Pièces jointes';

  @override
  String get coming_soon_generic => 'Bientôt disponible';

  @override
  String coming_soon_feature(String feature) {
    return '$feature - bientôt disponible';
  }

  @override
  String get animals_load_error => 'Impossible de charger les animaux.';

  @override
  String dashboard_plus_renews(String date) {
    return 'Animaux illimités · Renouvellement le $date';
  }

  @override
  String get manage_title => 'Gérer l\'abonnement';

  @override
  String get manage_status_active => 'Actif';

  @override
  String get manage_status_pending => 'Demande en attente d\'approbation';

  @override
  String get manage_status_expired => 'Expiré';

  @override
  String get manage_status_rejected => 'Demande refusée';

  @override
  String get manage_status_none => 'Aucun abonnement';

  @override
  String manage_renews_on(String date) {
    return 'Renouvellement le $date';
  }

  @override
  String manage_ended_on(String date) {
    return 'Terminé le $date';
  }

  @override
  String get manage_renew => 'Renouveler l\'abonnement';

  @override
  String get report_title => 'Signaler une annonce';

  @override
  String get report_cancel => 'Annuler';

  @override
  String get report_subtitle =>
      'Votre signalement est confidentiel. Aidez-nous à comprendre le problème.';

  @override
  String get report_reason_fake => 'Fausse annonce';

  @override
  String get report_reason_wrong => 'Informations erronées';

  @override
  String get report_reason_inappropriate => 'Contenu inapproprié';

  @override
  String get report_reason_other => 'Autre';

  @override
  String get report_details_label => 'Plus de détails (facultatif)';

  @override
  String get report_details_hint => 'Dites-nous ce que vous avez remarqué...';

  @override
  String get report_send => 'Envoyer le signalement';

  @override
  String get report_sent => 'Signalement envoyé';

  @override
  String get report_queued =>
      'Vous êtes hors ligne. Le signalement sera envoyé plus tard.';

  @override
  String get report_sign_in => 'Connectez-vous pour signaler';

  @override
  String get report_failed => 'Impossible d’envoyer le signalement';

  @override
  String get legal_terms_t1 => 'Utiliser PetNet';

  @override
  String get legal_terms_b1 =>
      'PetNet met en relation les refuges, les propriétaires et les adoptants en Algérie. C’est un projet étudiant.';

  @override
  String get legal_terms_t2 => 'Vos annonces';

  @override
  String get legal_terms_b2 =>
      'Publiez uniquement des animaux dont vous avez la charge, avec des informations exactes et vos propres photos. La vente d’animaux est interdite.';

  @override
  String get legal_terms_t3 => 'Adoption et famille d’accueil';

  @override
  String get legal_terms_b3 =>
      'PetNet n’est pas partie à l’accord entre utilisateurs et ne garantit ni la santé d’un animal ni la conduite d’un utilisateur. Rencontrez et vérifiez avant de décider.';

  @override
  String get legal_terms_t4 => 'Community Plus';

  @override
  String get legal_terms_b4 =>
      'Le paiement est simulé dans cette version. Un administrateur approuve chaque demande.';

  @override
  String get legal_terms_t5 => 'Abus';

  @override
  String get legal_terms_b5 =>
      'Les annonces ou comptes qui enfreignent ces conditions peuvent être supprimés.';

  @override
  String get legal_privacy_t1 => 'Données collectées';

  @override
  String get legal_privacy_b1 =>
      'Nom, e-mail, téléphone, wilaya, avatar, vos annonces et photos, demandes, messages, signalements, reçus de paiement envoyés et un jeton de notification.';

  @override
  String get legal_privacy_t2 => 'Qui peut les voir';

  @override
  String get legal_privacy_b2 =>
      'Les utilisateurs connectés voient votre profil public et vos annonces. Les propriétaires et refuges affichent aussi un téléphone de contact. Votre e-mail, téléphone et jeton privés ne sont lisibles que par vous et les administrateurs du projet.';

  @override
  String get legal_privacy_t3 => 'Où elles sont stockées';

  @override
  String get legal_privacy_b3 =>
      'Sur Google Firebase, avec une copie sur votre téléphone pour l’usage hors ligne. Nous ne vendons jamais vos données.';

  @override
  String get legal_privacy_t4 => 'Suppression du compte';

  @override
  String get legal_privacy_b4 =>
      'Vous pouvez supprimer votre compte dans l’application. Votre profil est supprimé et vos annonces sont masquées. Les messages déjà envoyés peuvent rester visibles pour l’autre personne.';

  @override
  String get share_with_friends => 'Partager avec des amis';

  @override
  String share_animal_text(String name) {
    return 'Découvrez $name, à la recherche d’un foyer sur PetNet !';
  }

  @override
  String get share_failed => 'Impossible d’ouvrir le partage';

  @override
  String get contact_email_subject => 'PetNet - Contact';

  @override
  String contact_email_failed(String address) {
    return 'Aucune application e-mail. Écrivez à $address';
  }

  @override
  String get tr_name => 'Saisissez votre nom complet';

  @override
  String get tr_name3 => 'Utilisez au moins 3 lettres';

  @override
  String get tr_email => 'Saisissez votre e-mail';

  @override
  String get tr_email_bad => 'Saisissez un e-mail valide';

  @override
  String get tr_password => 'Saisissez votre mot de passe';

  @override
  String get tr_phone => '10 chiffres, par ex. 0550123456';

  @override
  String get tr_location => 'Saisissez votre lieu';

  @override
  String get tr_generic => 'Une erreur est survenue, réessayez';

  @override
  String get tr_offline => 'Pas de connexion internet';

  @override
  String get tr_signin => 'Connectez-vous d\'abord';

  @override
  String get tr_animal_name => 'Saisissez le nom de l\'animal';

  @override
  String get tr_age => 'Saisissez un nom et un âge comme \"2 years\"';

  @override
  String get tr_photo => 'Ajoutez au moins une photo';

  @override
  String tr_limit(Object count) {
    return 'Limite de $count animaux atteinte';
  }

  @override
  String get tr_posted => 'Animal publié';

  @override
  String get tr_post_fail => 'Publication impossible';

  @override
  String get tr_not_found => 'Animal introuvable';

  @override
  String get tr_deleted => 'Animal supprimé';

  @override
  String get tr_delete_fail => 'Suppression impossible';

  @override
  String get tr_adopted => 'Marqué comme adopté';

  @override
  String get tr_listing_ok => 'Annonce mise à jour';

  @override
  String get tr_connection => 'Vérifiez la connexion et réessayez';

  @override
  String get tr_profile_ok => 'Profil mis à jour';

  @override
  String get tr_profile_none => 'Profil introuvable';

  @override
  String get tr_profile_fail => 'Enregistrement du profil impossible';

  @override
  String get tr_data_ok => 'Vos données ont été supprimées';

  @override
  String get tr_data_fail => 'Suppression des données impossible';

  @override
  String get tr_setting_fail => 'Réglage non enregistré';

  @override
  String get tr_req_none => 'Demande introuvable';

  @override
  String get tr_req_accepted => 'Demande acceptée';

  @override
  String get tr_req_declined => 'Demande refusée';

  @override
  String get tr_req_fail => 'Mise à jour de la demande impossible';

  @override
  String get tr_req_send_fail => 'Envoi de la demande impossible';

  @override
  String get tr_req_type => 'Choisissez adoption ou accueil';

  @override
  String get tr_req_login => 'Connectez-vous pour envoyer une demande';

  @override
  String get tr_no_owner => 'Cet animal n\'a pas de compte propriétaire';

  @override
  String get tr_own => 'C\'est votre propre animal';

  @override
  String tr_pending_dup(Object name) {
    return 'Vous avez déjà une demande en attente pour $name';
  }

  @override
  String get tr_req_sent => 'Demande envoyée';

  @override
  String get tr_saved => 'Enregistré';

  @override
  String get tr_unsaved => 'Retiré des favoris';

  @override
  String get tr_dialer => 'Impossible d\'ouvrir le téléphone';

  @override
  String get tr_whatsapp => 'Impossible d\'ouvrir WhatsApp';

  @override
  String get tr_mail => 'Aucune application e-mail';

  @override
  String get tr_gallery => 'Impossible d\'ouvrir la galerie';

  @override
  String get tr_receipt_big => 'Le reçu doit faire 200 Ko au maximum.';

  @override
  String get tr_receipt_fail => 'Impossible de choisir le reçu';

  @override
  String get tr_sub_fail => 'Envoi impossible. Vérifiez la connexion.';

  @override
  String get tr_cancel => 'Annuler';

  @override
  String get tr_confirm => 'Confirmer';

  @override
  String get tr_delete => 'Supprimer';

  @override
  String get tr_adoption => 'Adoption';

  @override
  String get tr_foster => 'Famille d\'accueil';

  @override
  String tr_for_animal(Object name) {
    return 'pour $name';
  }

  @override
  String get tr_new => 'Nouveau';

  @override
  String get tr_decline => 'Refuser';

  @override
  String get tr_accept => 'Accepter';

  @override
  String get tr_accepted => 'Acceptée';

  @override
  String get tr_declined => 'Refusée';

  @override
  String get tr_no_requests => 'Aucune demande';

  @override
  String get tr_limit_body => 'Marquez-en un comme adopté ou supprimez-en un.';

  @override
  String get tr_go_animals => 'Voir mes animaux';

  @override
  String get tr_close => 'Fermer';

  @override
  String get tr_published => 'ANNONCE PUBLIÉE';

  @override
  String tr_now_on(Object name) {
    return '$name est maintenant sur PetNet !';
  }

  @override
  String get tr_live =>
      'Votre annonce est en ligne. Une famille la trouvera vite, espérons-le.';

  @override
  String get tr_view_post => 'Voir l\'annonce';

  @override
  String get tr_back_home => 'Retour à l\'accueil';

  @override
  String get tr_edit_listing => 'Modifier l\'annonce';

  @override
  String get tr_mark_adopted => 'Marquer comme adopté';

  @override
  String get tr_f_name => 'Nom';

  @override
  String get tr_f_age => 'Âge';

  @override
  String get tr_f_notes => 'Notes';

  @override
  String get tr_replace => 'Remplacer les photos';

  @override
  String tr_new_photos(Object count) {
    return '$count / 3 nouvelles photos';
  }

  @override
  String get tr_save => 'Enregistrer';

  @override
  String get tr_my_animals => 'Mes animaux';

  @override
  String get tr_load_fail => 'Impossible de charger vos animaux';

  @override
  String get tr_retry => 'Réessayer';

  @override
  String get tr_none_posted => 'Vous n\'avez encore publié aucun animal.';

  @override
  String tr_delete_q(Object name) {
    return 'Supprimer $name ?';
  }

  @override
  String get tr_no_undo => 'Action irréversible.';

  @override
  String get tr_urgent => 'Urgent';

  @override
  String get tr_sub_active => 'Abonnement actif';

  @override
  String get tr_sub_rejected =>
      'Demande précédente refusée. Vous pouvez en envoyer une autre.';

  @override
  String get tr_sub_pending => 'Demande en attente d\'approbation';

  @override
  String get tr_receipt_ok => 'Reçu joint';

  @override
  String tr_tap_change(Object size) {
    return '$size Ko — toucher pour changer';
  }

  @override
  String get tr_sending => 'Envoi...';

  @override
  String get tr_password_min_8 => 'Utilisez au moins 8 caractères';

  @override
  String get tr_role_invalid => 'Veuillez choisir un rôle valide';

  @override
  String get tr_wilaya_required => 'Choisissez votre wilaya';

  @override
  String get tr_account_created => 'Compte créé';

  @override
  String get tr_signed_in => 'Connecté';

  @override
  String get tr_signed_out => 'Déconnecté';

  @override
  String get tr_wrong_credentials => 'E-mail ou mot de passe incorrect';

  @override
  String get tr_email_in_use => 'Cet e-mail est déjà enregistré';

  @override
  String get tr_weak_password => 'Mot de passe trop faible';

  @override
  String get tr_verify_email_sent => 'E-mail de vérification envoyé';

  @override
  String get tr_verify_email_too_many =>
      'Trop de demandes. Patientez avant de renvoyer.';

  @override
  String get tr_verify_email_fail =>
      'Impossible d\'envoyer l\'e-mail de vérification';

  @override
  String get tr_reset_email_sent =>
      'Si un compte existe pour cet e-mail, un lien de réinitialisation a été envoyé.';

  @override
  String get tr_account_deleted => 'Compte supprimé';

  @override
  String get tr_wrong_password => 'Mot de passe incorrect';

  @override
  String get tr_recent_login => 'Reconnectez-vous pour supprimer votre compte';

  @override
  String get tr_too_many_attempts => 'Trop de tentatives, réessayez plus tard';

  @override
  String get tr_species_required => 'Veuillez choisir une espèce.';

  @override
  String get tr_age_required => 'Veuillez saisir un âge.';

  @override
  String get tr_distance_negative => 'La distance ne peut pas être négative.';

  @override
  String get tr_signin_post => 'Connectez-vous pour publier un animal.';

  @override
  String get tr_animal_id_invalid => 'Identifiant d\'animal invalide.';

  @override
  String get tr_saved_update_fail => 'Mise à jour des favoris impossible.';

  @override
  String get tr_conv_id_invalid => 'Identifiant de conversation invalide.';

  @override
  String get tr_conv_mark_read_fail => 'Impossible de marquer comme lu.';

  @override
  String get tr_msg_empty => 'Le message ne peut pas être vide.';

  @override
  String get tr_msg_too_long => 'Message trop long (max 1000 caractères).';

  @override
  String get tr_conv_not_participant =>
      'Vous ne participez pas à cette conversation.';

  @override
  String get tr_msg_send_fail => 'Impossible d\'envoyer le message.';

  @override
  String get tr_animals_load_fail => 'Impossible de charger les animaux.';

  @override
  String get tr_animals_search_fail => 'Impossible de rechercher les animaux.';

  @override
  String get tr_saved_load_fail => 'Impossible de charger les favoris.';

  @override
  String get tr_conv_load_fail => 'Impossible de charger les conversations.';

  @override
  String get tr_msg_load_fail => 'Impossible de charger les messages.';

  @override
  String get tr_notif_load_fail => 'Impossible de charger les notifications.';

  @override
  String get tr_directory_load_fail => 'Impossible de charger l\'annuaire.';
}
