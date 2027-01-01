# PetNet Translation Review

Generated automatically from `lib/l10n/app_en.arb`, `lib/l10n/app_fr.arb`, and `lib/l10n/app_ar.arb` (Day 8, Member A).
Leave feedback in the **Comment** column for a native speaker review.

## Summary

- **Total keys:** en=620, fr=620, ar=620 (all grouped below: 620)
- **Flagged keys:** 92 / 620
  - `EMPTY`: 0
  - `UNTRANSLATED_FR`: 0
  - `UNTRANSLATED_AR`: 0
  - `LONG_FR`: 55
  - `LONG_AR`: 39
  - `LATIN_IN_AR`: 13
  - `EN_IN_FR`: 2

## Flag Legend

- `EMPTY`: empty or whitespace-only text in any language.
- `UNTRANSLATED_FR` / `UNTRANSLATED_AR`: identical to English (excluding brand names, pure placeholders, and identical French cognates).
- `LONG_FR(len/enLen)` / `LONG_AR(len/enLen)`: text longer than `1.6x` English (truncation risk).
- `LATIN_IN_AR(...)`: Latin letters in Arabic other than `PetNet`, placeholders, and ICU keywords.
- `EN_IN_FR(...)`: likely leftover English words in French.

## `adopt_req` (24)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `adopt_req_adopt` | Adopt | Adopter | تبنّي |  |  |
| `adopt_req_exp_experienced` | Experienced owner | Propriétaire expérimenté | مربٍّ ذو خبرة |  |  |
| `adopt_req_exp_first` | First-time pet parent | Première adoption | مربٍّ لأول مرة |  |  |
| `adopt_req_exp_label` | Animal care experience | Expérience avec les animaux | الخبرة في رعاية الحيوانات |  |  |
| `adopt_req_exp_some` | Some experience | Un peu d'expérience | بعض الخبرة |  |  |
| `adopt_req_foster` | Foster | Famille d'accueil | رعاية مؤقتة | LONG_FR(17/6); LONG_AR(11/6) |  |
| `adopt_req_housing_apartment` | Apartment | Appartement | شقة |  |  |
| `adopt_req_housing_house` | House with garden | Maison avec jardin | منزل مع حديقة |  |  |
| `adopt_req_housing_label` | Your housing | Votre logement | نوع السكن |  |  |
| `adopt_req_housing_other` | Other | Autre | أخرى |  |  |
| `adopt_req_housing_shared` | Shared home | Logement partagé | سكن مشترك |  |  |
| `adopt_req_message_hint` | Tell them why {name} would be happy with you... | Expliquez pourquoi {name} serait heureux avec vous... | أخبرهم لماذا سيكون {name} سعيداً معك... |  |  |
| `adopt_req_message_label` | Message to the shelter | Message au refuge | رسالة إلى الملجأ |  |  |
| `adopt_req_note_body` | Share your routine, household and what kind of home you can offer. | Partagez votre quotidien, votre foyer et le cadre de vie que vous pouvez offrir. | شارك روتينك اليومي وأفراد أسرتك ونوع المنزل الذي يمكنك توفيره. |  |  |
| `adopt_req_note_title` | A thoughtful note helps. | Un message attentionné aide beaucoup. | الرسالة الصادقة تساعد كثيراً. |  |  |
| `adopt_req_own_animal` | You cannot send a request for your own animal. | Vous ne pouvez pas envoyer de demande pour votre propre animal. | لا يمكنك إرسال طلب لحيوانك الخاص. |  |  |
| `adopt_req_pets_cats` | Yes, cats | Oui, des chats | نعم، قطط |  |  |
| `adopt_req_pets_dogs` | Yes, dogs | Oui, des chiens | نعم، كلاب | LONG_FR(15/9) |  |
| `adopt_req_pets_label` | Do you have other pets? | Avez-vous d'autres animaux ? | هل لديك حيوانات أليفة أخرى؟ |  |  |
| `adopt_req_pets_none` | No other pets | Aucun autre animal | لا توجد حيوانات أخرى |  |  |
| `adopt_req_pets_other` | Yes, other pets | Oui, d'autres animaux | نعم، حيوانات أخرى |  |  |
| `adopt_req_sent` | Request sent | Demande envoyée | تم إرسال الطلب |  |  |
| `adopt_req_submit` | Send request | Envoyer la demande | إرسال الطلب |  |  |
| `adopt_req_title` | Send a request | Envoyer une demande | إرسال طلب |  |  |

## `age` (9)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `age_error_invalid` | Enter a valid positive number (max 1 decimal). | Entrez un nombre positif valide (max 1 décimale). | أدخل رقماً موجباً صحيحاً (بحد أقصى رقم عشري واحد). |  |  |
| `age_error_out_of_range` | Age must be between 1–99 months or up to 30 years. | L'âge doit être compris entre 1 et 99 mois ou jusqu'à 30 ans. | يجب أن يكون العمر بين 1 و99 شهراً أو حتى 30 سنة. |  |  |
| `age_error_required` | Please enter the age. | Veuillez saisir l'âge. | يرجى إدخال العمر. |  |  |
| `age_months_count` | {count, plural, =1{1 month} other{{count} months}} | {count, plural, =1{1 mois} other{{count} mois}} | {count, plural, =0{أقل من شهر} =1{شهر واحد} =2{شهران} few{{count} أشهر} many{{count} شهراً} other{{count} شهر}} | LONG_AR(111/50) |  |
| `age_months_decimal` | {value} months | {value} mois | {value} شهر |  |  |
| `age_unit_months` | Months | Mois | أشهر |  |  |
| `age_unit_years` | Years | Ans | سنوات |  |  |
| `age_years_count` | {count, plural, =1{1 year} other{{count} years}} | {count, plural, =1{1 an} other{{count} ans}} | {count, plural, =0{أقل من سنة} =1{سنة واحدة} =2{سنتان} few{{count} سنوات} many{{count} سنة} other{{count} سنة}} | LONG_AR(111/48) |  |
| `age_years_decimal` | {value} years | {value} ans | {value} سنة |  |  |

## `animal` (2)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `animal_distance_km` | {distance} km | {distance} km | {distance} كم |  |  |
| `animal_in_your_wilaya` | In your wilaya | Dans votre wilaya | في ولايتك |  |  |

## `animals` (1)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `animals_load_error` | Could not load animals. | Impossible de charger les animaux. | تعذّر تحميل الحيوانات. |  |  |

## `card` (2)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `card_help_now` | Help now | Aider maintenant | ساعد الآن | LONG_FR(16/8) |  |
| `card_waiting_days` | {count, plural, =0{Waiting since today} =1{Waiting 1 day} other{Waiting {count} days}} | {count, plural, =0{En attente depuis aujourd'hui} =1{Attend depuis 1 jour} other{Attend depuis {count} jours}} | {count, plural, =0{ينتظر منذ اليوم} =1{ينتظر منذ يوم واحد} =2{ينتظر منذ يومين} few{ينتظر منذ {count} أيام} many{ينتظر منذ {count} يوماً} other{ينتظر منذ {count} يوم}} | LONG_AR(166/86) |  |

## `chat` (7)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `chat_attachments` | Attachments | Pièces jointes | مرفقات |  |  |
| `chat_empty` | No messages yet. Say hello! | Aucun message pour le moment. Dites bonjour ! | لا توجد رسائل بعد. ابدأ التحية! | LONG_FR(45/27) |  |
| `chat_input_hint` | Write a message... | Écrire un message... | اكتب رسالة... |  |  |
| `chat_load_error` | Could not load messages. | Impossible de charger les messages. | تعذّر تحميل الرسائل. |  |  |
| `chat_open_failed` | Sign in to chat, or choose another user. | Connectez-vous pour discuter ou choisissez un autre utilisateur. | سجّل الدخول للمحادثة أو اختر مستخدماً آخر. |  |  |
| `chat_send_failed` | Could not send message. | Impossible d'envoyer le message. | تعذّر إرسال الرسالة. |  |  |
| `chat_today` | Today | Aujourd'hui | اليوم | LONG_FR(11/5) |  |

## `coming_soon` (2)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `coming_soon_feature` | {feature} - coming soon | {feature} - bientôt disponible | {feature} - قريباً |  |  |
| `coming_soon_generic` | Coming soon | Bientôt disponible | قريباً | LONG_FR(18/11) |  |

## `condition` (2)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `condition_abandoned` | Abandoned | Abandonné | مهجور |  |  |
| `condition_injured` | Injured | Blessé | مصاب |  |  |

## `contact` (2)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `contact_email_failed` | No email app found. Write to {address} | Aucune application e-mail. Écrivez à {address} | لا يوجد تطبيق بريد. راسلنا على {address} |  |  |
| `contact_email_subject` | PetNet - Contact | PetNet - Contact | PetNet - تواصل |  |  |

## `dashboard` (16)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `dashboard_active_badge` | Active | Actif | نشط |  |  |
| `dashboard_active_listings` | Active listings | Annonces actives | الإعلانات النشطة |  |  |
| `dashboard_caught_up` | You're all caught up | Vous êtes à jour | اطّلعت على جميع الطلبات |  |  |
| `dashboard_free_plan_badge` | FREE PLAN | FORFAIT GRATUIT | الباقة المجانية | LONG_FR(15/9); LONG_AR(15/9) |  |
| `dashboard_free_plan_usage` | {used} of {limit} free animals used | Animaux gratuits utilisés : {used} sur {limit} | الحيوانات المجانية المستخدمة: {used} من {limit} |  |  |
| `dashboard_incoming_requests` | Incoming requests | Demandes reçues | الطلبات الواردة |  |  |
| `dashboard_manage_sub` | Manage subscription › | Gérer l'abonnement › | إدارة الاشتراك › |  |  |
| `dashboard_placed_month` | Placed this month | Adoptés ce mois-ci | تم تبنّيها هذا الشهر |  |  |
| `dashboard_plus_badge` | COMMUNITY PLUS | COMMUNITY PLUS | باقة بلس المجتمعية |  |  |
| `dashboard_plus_renews` | Unlimited animals · Renews {date} | Animaux illimités · Renouvellement le {date} | عدد غير محدود من الحيوانات · يتجدد في {date} |  |  |
| `dashboard_plus_subtitle` | Unlimited animals · Renews 12 June 2025 | Animaux illimités · Renouvellement le 12 juin 2025 | عدد غير محدود من الحيوانات · يتجدد في 12 يونيو 2025 |  |  |
| `dashboard_plus_title` | Community Plus — Active | Community Plus — Actif | Community Plus — نشط | LATIN_IN_AR(Community, Plus) |  |
| `dashboard_post_animal` | Post an animal | Publier un animal | نشر حيوان |  |  |
| `dashboard_see_all` | See all | Voir tout | عرض الكل |  |  |
| `dashboard_subscribe_cta` | Subscribe for {count} or more animals | Abonnez-vous pour {count} animaux ou plus | اشترك لنشر {count} حيوانات أو أكثر |  |  |
| `dashboard_welcome_back` | Welcome back, | Bon retour, | مرحباً بعودتك، |  |  |

## `delete_account` (10)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `delete_account_cancel` | Cancel | Annuler | إلغاء |  |  |
| `delete_account_confirm` | Delete | Supprimer | حذف |  |  |
| `delete_account_error_generic` | Could not delete your account. Please try again. | Impossible de supprimer votre compte. Veuillez réessayer. | تعذّر حذف حسابك. يرجى المحاولة مجدداً. |  |  |
| `delete_account_error_offline` | No internet connection. Please try again when online. | Aucune connexion Internet. Veuillez réessayer en ligne. | لا يوجد اتصال بالإنترنت. يرجى المحاولة عند عودة الاتصال. |  |  |
| `delete_account_error_recent_login` | Please sign in again to delete your account. | Veuillez vous reconnecter pour supprimer votre compte. | يرجى تسجيل الدخول مجدداً لحذف حسابك. |  |  |
| `delete_account_error_too_many` | Too many attempts. Please wait and try again. | Trop de tentatives. Patientez puis réessayez. | محاولات كثيرة جداً. يرجى الانتظار ثم المحاولة مجدداً. |  |  |
| `delete_account_error_wrong_password` | Wrong password. Please try again. | Mot de passe incorrect. Veuillez réessayer. | كلمة المرور غير صحيحة. يرجى المحاولة مجدداً. |  |  |
| `delete_account_message` | This permanently removes your profile, saved animals, notifications, and private data, marks your listings as deleted, and cancels your requests. Enter your password to confirm. | Cela supprime définitivement votre profil, vos favoris, vos notifications et vos données privées, marque vos annonces comme supprimées et annule vos demandes. Entrez votre mot de passe pour confirmer. | سيؤدي هذا إلى حذف ملفك الشخصي ومحفوظاتك وإشعاراتك وبياناتك الخاصة نهائياً، ووسم إعلاناتك كمحذوفة، وإلغاء طلباتك. أدخل كلمة المرور للتأكيد. |  |  |
| `delete_account_password_hint` | Enter your password | Entrez votre mot de passe | أدخل كلمة المرور |  |  |
| `delete_account_title` | Delete account? | Supprimer le compte ? | حذف الحساب؟ |  |  |

## `details` (9)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `details_edit` | Edit | Modifier | تعديل | LONG_FR(8/4) |  |
| `details_health` | Health | Santé | الصحة |  |  |
| `details_message_owner` | Message owner | Contacter le propriétaire | مراسلة المالك | LONG_FR(25/13) |  |
| `details_send_request` | Send a request | Envoyer une demande | إرسال طلب |  |  |
| `details_share` | Share | Partager | مشاركة |  |  |
| `details_story_her` | Her story | Son histoire | قصتها |  |  |
| `details_story_his` | His story | Son histoire | قصته |  |  |
| `details_story_their` | Their story | Son histoire | قصته |  |  |
| `details_temperament` | Temperament | Tempérament | الطبع |  |  |

## `directory` (11)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `directory_empty` | No organizations match your search. | Aucune organisation ne correspond. | لا توجد مؤسسات مطابقة لبحثك. |  |  |
| `directory_load_error` | Could not load the directory. | Impossible de charger l'annuaire. | تعذّر تحميل الدليل. |  |  |
| `directory_no_phone` | Phone number not available. | Numéro de téléphone non disponible. | رقم الهاتف غير متاح. |  |  |
| `directory_search_hint` | Search organizations... | Rechercher une organisation... | ابحث عن مؤسسة... |  |  |
| `directory_tab_pet_stores` | Pet stores | Animaleries | متاجر |  |  |
| `directory_tab_shelters` | Shelters | Refuges | ملاجئ |  |  |
| `directory_tab_vets` | Vets | Vétérinaires | بيطريون | LONG_FR(12/4); LONG_AR(7/4) |  |
| `directory_title` | Community directory | Annuaire communautaire | دليل المجتمع |  |  |
| `directory_trusted_subtitle` | Professional profiles are reviewed by PetNet. | Les profils professionnels sont vérifiés par PetNet. | تتم مراجعة الملفات المهنية من قِبل PetNet. |  |  |
| `directory_trusted_title` | Trusted community partners | Partenaires de confiance | شركاء موثوقون في المجتمع |  |  |
| `directory_verified` | Verified | Vérifié | موثّق |  |  |

## `edit_profile` (18)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `edit_profile_cancel` | Cancel | Annuler | إلغاء |  |  |
| `edit_profile_change_photo` | Change photo | Changer la photo | تغيير الصورة |  |  |
| `edit_profile_desc_hint` | Tell us about your organisation | Parlez-nous de votre organisation | أخبرنا عن مؤسستك |  |  |
| `edit_profile_desc_label` | Description | Description | الوصف |  |  |
| `edit_profile_email_hint` | Enter your email | Entrez votre e-mail | أدخل بريدك الإلكتروني |  |  |
| `edit_profile_email_label` | Email | E-mail | البريد الإلكتروني | LONG_AR(17/5) |  |
| `edit_profile_location_hint` | Enter your location | Entrez votre localisation | أدخل موقعك |  |  |
| `edit_profile_location_label` | Location | Localisation | الموقع |  |  |
| `edit_profile_name_hint` | Enter your name | Entrez votre nom | أدخل اسمك |  |  |
| `edit_profile_name_label` | Full name | Nom complet | الاسم الكامل |  |  |
| `edit_profile_no_user` | No user found | Aucun utilisateur trouvé | لم يتم العثور على مستخدم | LONG_FR(24/13); LONG_AR(24/13) |  |
| `edit_profile_org_name_hint` | Enter organisation name | Entrez le nom de l'organisation | أدخل اسم المؤسسة |  |  |
| `edit_profile_org_name_label` | Organisation name | Nom de l'organisation | اسم المؤسسة |  |  |
| `edit_profile_org_section` | Organisation details | Détails de l'organisation | تفاصيل المؤسسة |  |  |
| `edit_profile_phone_hint` | Enter your phone | Entrez votre téléphone | أدخل رقم هاتفك |  |  |
| `edit_profile_phone_label` | Phone number | Numéro de téléphone | رقم الهاتف |  |  |
| `edit_profile_save` | Save changes | Enregistrer | حفظ التغييرات |  |  |
| `edit_profile_title` | Edit profile | Modifier le profil | تعديل الملف الشخصي |  |  |

## `filters` (32)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `filters_age_adult` | Adult | Adulte | بالغ |  |  |
| `filters_age_baby` | Baby · under 6 months | Bébé · moins de 6 mois | صغير · أقل من 6 أشهر |  |  |
| `filters_age_max_label` | 15 years | 15 ans | 15 سنة |  |  |
| `filters_age_range_label` | Chosen range | Tranche choisie | النطاق المختار |  |  |
| `filters_age_range_value` | {min} - {max} years | {min} - {max} ans | {min} - {max} سنوات |  |  |
| `filters_age_senior` | Senior | Senior | كبير السن |  |  |
| `filters_age_title` | Age | Âge | العمر | LONG_AR(5/3) |  |
| `filters_age_young` | Young | Jeune | شاب |  |  |
| `filters_reset` | Reset | Réinitialiser | إعادة ضبط | LONG_FR(13/5); LONG_AR(9/5) |  |
| `filters_reset_all` | Reset all | Tout effacer | إعادة تعيين |  |  |
| `filters_search_hint` | Search by name or breed | Rechercher par nom ou race | ابحث بالاسم أو السلالة |  |  |
| `filters_sex_any` | Any | Indifférent | الكل | LONG_FR(11/3) |  |
| `filters_sex_female` | Female | Femelle | أنثى |  |  |
| `filters_sex_male` | Male | Mâle | ذكر |  |  |
| `filters_sex_title` | Sex | Sexe | الجنس | LONG_AR(5/3) |  |
| `filters_show_one_result` | Show 1 result | Voir 1 résultat | عرض نتيجة واحدة |  |  |
| `filters_show_results` | Show {count} results | Voir {count} résultats | عرض {count} نتائج |  |  |
| `filters_size_any` | Any | Toutes | الكل | LONG_FR(6/3) |  |
| `filters_size_large` | Large | Grand | كبير |  |  |
| `filters_size_medium` | Medium | Moyen | متوسط |  |  |
| `filters_size_small` | Small | Petit | صغير |  |  |
| `filters_size_title` | Size | Taille | الحجم |  |  |
| `filters_species_all` | All | Tous | الكل |  |  |
| `filters_species_birds` | Birds | Oiseaux | طيور |  |  |
| `filters_species_cats` | Cats | Chats | قطط |  |  |
| `filters_species_dogs` | Dogs | Chiens | كلاب |  |  |
| `filters_species_other` | Other | Autres | أخرى |  |  |
| `filters_species_rabbits` | Rabbits | Lapins | أرانب |  |  |
| `filters_species_title` | Species | Espèce | النوع |  |  |
| `filters_tab_animals` | Animals | Animaux | الحيوانات |  |  |
| `filters_tab_organizations` | Organizations | Organisations | المؤسسات |  |  |
| `filters_title` | Filters | Filtres | الفلاتر |  |  |

## `help` (19)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `help_about_mission_body` | PetNet connects shelters, owners and adopters across Algeria, so every animal can find a safe and loving home. | PetNet met en relation les refuges, propriétaires et adoptants à travers l'Algérie, afin que chaque animal trouve un foyer sûr et aimant. | يربط PetNet الملاجئ والمالكين والمتبنين عبر الجزائر، ليجد كل حيوان منزلاً آمناً ومحباً. |  |  |
| `help_about_mission_title` | Our mission | Notre mission | مهمتنا |  |  |
| `help_about_tagline` | A kinder network for Algeria's animals and the people who care for them. | Un réseau bienveillant pour les animaux d'Algérie et ceux qui en prennent soin. | شبكة أكثر رحمة لحيوانات الجزائر ومن يهتمون بها. |  |  |
| `help_about_version` | Version | Version | الإصدار |  |  |
| `help_faq_heading` | Frequently asked questions | Questions fréquentes | الأسئلة الشائعة |  |  |
| `help_faq1_a` | Send a thoughtful request from an animal's profile. The poster will contact you to arrange a safe meeting and next steps. | Envoyez une demande attentionnée depuis le profil d'un animal. L'annonceur vous contactera pour organiser une rencontre en toute sécurité. | أرسل طلباً لطيفاً من ملف الحيوان. سيتواصل معك صاحب الإعلان لترتيب لقاء آمن والخطوات التالية. |  |  |
| `help_faq1_q` | How does adoption work? | Comment fonctionne l'adoption ? | كيف تتم عملية التبني؟ |  |  |
| `help_faq2_a` | Shelters and vets are reviewed by PetNet before they get the Verified badge. | Les refuges et vétérinaires sont examinés par PetNet avant d'obtenir le badge Vérifié. | تتم مراجعة الملاجئ والأطباء البيطريين من قِبل PetNet قبل حصولهم على شارة التوثيق. |  |  |
| `help_faq2_q` | Are organizations verified? | Les organisations sont-elles vérifiées ? | هل المؤسسات موثّقة؟ |  |  |
| `help_faq3_q` | How can I report a listing? | Comment signaler une annonce ? | كيف يمكنني الإبلاغ عن إعلان؟ |  |  |
| `help_legal_contact` | Contact PetNet | Contacter PetNet | تواصل مع PetNet |  |  |
| `help_legal_policy` | Full privacy policy | Politique de confidentialité complète | سياسة الخصوصية الكاملة | LONG_FR(37/19) |  |
| `help_legal_terms` | Terms of use | Conditions d'utilisation | شروط الاستخدام | LONG_FR(24/12) |  |
| `help_privacy_card_body` | We only collect what PetNet needs to connect animals with safe homes. Your contact details are never sold, and precise addresses stay private until you choose to share them. | Nous collectons uniquement ce dont PetNet a besoin pour relier les animaux à des foyers sûrs. Vos coordonnées ne sont jamais vendues et les adresses précises restent privées jusqu'à ce que vous choisissiez de les partager. | نجمع فقط ما يحتاجه PetNet لربط الحيوانات بمنازل آمنة. لا تُباع بيانات الاتصال الخاصة بك أبداً، وتبقى العناوين الدقيقة خاصة حتى تختار مشاركتها. |  |  |
| `help_privacy_card_title` | Your trust matters. | Votre confiance compte. | ثقتك تهمنا. |  |  |
| `help_privacy_heading` | Privacy, simply explained | La confidentialité, simplement expliquée | الخصوصية ببساطة |  |  |
| `help_title_about` | About PetNet | À propos de PetNet | حول PetNet |  |  |
| `help_title_help` | Help center | Centre d'aide | مركز المساعدة |  |  |
| `help_title_privacy` | Privacy | Confidentialité | الخصوصية | LONG_FR(15/7) |  |

## `home` (15)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `home_chip_all` | All | Tous | الكل |  |  |
| `home_chip_birds` | Birds | Oiseaux | طيور |  |  |
| `home_chip_cats` | Cats | Chats | قطط |  |  |
| `home_chip_dogs` | Dogs | Chiens | كلاب |  |  |
| `home_chip_other` | Other | Autres | أخرى |  |  |
| `home_error_load` | Could not load animals. | Impossible de charger les animaux. | تعذّر تحميل الحيوانات. |  |  |
| `home_nearby_empty` | No animals near you in this category. | Aucun animal près de vous dans cette catégorie. | لا توجد حيوانات بالقرب منك في هذه الفئة. |  |  |
| `home_nearby_title` | Near you | Près de vous | بالقرب منك |  |  |
| `home_retry_button` | Try again | Réessayer | حاول مجدداً |  |  |
| `home_search_hint` | Search animals, shelters, vets | Rechercher animaux, refuges, vétérinaires | ابحث عن حيوانات، ملاجئ، بيطريين |  |  |
| `home_see_all` | See all | Voir tout | عرض الكل |  |  |
| `home_urgent_empty` | No urgent animals in this category. | Aucun animal urgent dans cette catégorie. | لا توجد حيوانات مستعجلة في هذه الفئة. |  |  |
| `home_urgent_title` | Animals in need of help | Animaux ayant besoin d'aide | حيوانات بحاجة للمساعدة |  |  |
| `home_welcome_default` | Welcome to PetNet | Bienvenue sur PetNet | مرحباً بكم في PetNet |  |  |
| `home_welcome_name` | Welcome, {name} | Bienvenue, {name} | مرحباً، {name} |  |  |

## `legal` (18)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `legal_privacy_b1` | Name, email, phone, wilaya, avatar, your listings and photos, requests, messages, reports, payment receipts you upload and a notification token. | Nom, e-mail, téléphone, wilaya, avatar, vos annonces et photos, demandes, messages, signalements, reçus de paiement envoyés et un jeton de notification. | الاسم والبريد الإلكتروني والهاتف والولاية والصورة الرمزية وإعلاناتك وصورها والطلبات والرسائل والبلاغات ووصولات الدفع التي ترفعها ورمز الإشعارات. |  |  |
| `legal_privacy_b2` | Signed-in users see your public profile and listings. Owners and shelters also show a contact phone. Your private email, phone and token are readable only by you and the project administrators. | Les utilisateurs connectés voient votre profil public et vos annonces. Les propriétaires et refuges affichent aussi un téléphone de contact. Votre e-mail, téléphone et jeton privés ne sont lisibles que par vous et les administrateurs du projet. | يرى المستخدمون المسجلون ملفك العام وإعلاناتك. ويظهر لدى أصحاب الحيوانات والملاجئ هاتف للتواصل. أما بريدك وهاتفك ورمزك الخاص فلا يقرؤها سواك ومسؤولو المشروع. |  |  |
| `legal_privacy_b3` | On Google Firebase, with a copy on your phone for offline use. We never sell your data. | Sur Google Firebase, avec une copie sur votre téléphone pour l’usage hors ligne. Nous ne vendons jamais vos données. | على Google Firebase، مع نسخة على هاتفك للاستخدام دون اتصال. لا نبيع بياناتك أبدًا. | LATIN_IN_AR(Google, Firebase) |  |
| `legal_privacy_b4` | You can delete your account in the app. Your profile is removed and your listings are hidden. Messages already sent may remain visible to the other person. | Vous pouvez supprimer votre compte dans l’application. Votre profil est supprimé et vos annonces sont masquées. Les messages déjà envoyés peuvent rester visibles pour l’autre personne. | يمكنك حذف حسابك من التطبيق. يُحذف ملفك وتُخفى إعلاناتك. قد تبقى الرسائل المرسلة ظاهرة للطرف الآخر. |  |  |
| `legal_privacy_t1` | What we collect | Données collectées | البيانات التي نجمعها |  |  |
| `legal_privacy_t2` | Who can see it | Qui peut les voir | من يمكنه رؤيتها |  |  |
| `legal_privacy_t3` | Where it is stored | Où elles sont stockées | أين تُخزن |  |  |
| `legal_privacy_t4` | Deleting your account | Suppression du compte | حذف الحساب |  |  |
| `legal_terms_b1` | PetNet connects shelters, owners and adopters in Algeria. It is a student project. | PetNet met en relation les refuges, les propriétaires et les adoptants en Algérie. C’est un projet étudiant. | يربط PetNet بين الملاجئ وأصحاب الحيوانات والمتبنين في الجزائر. وهو مشروع طلابي. |  |  |
| `legal_terms_b2` | Post only animals in your care, with true information and your own photos. Selling animals is not allowed. | Publiez uniquement des animaux dont vous avez la charge, avec des informations exactes et vos propres photos. La vente d’animaux est interdite. | انشر فقط الحيوانات التي تحت رعايتك، بمعلومات صحيحة وصورك الخاصة. بيع الحيوانات ممنوع. |  |  |
| `legal_terms_b3` | PetNet does not take part in the agreement between users and does not guarantee an animal’s health or a user’s conduct. Meet and check before you decide. | PetNet n’est pas partie à l’accord entre utilisateurs et ne garantit ni la santé d’un animal ni la conduite d’un utilisateur. Rencontrez et vérifiez avant de décider. | لا يشارك PetNet في الاتفاق بين المستخدمين ولا يضمن صحة الحيوان أو سلوك أي مستخدم. قابل وتحقق قبل أن تقرر. |  |  |
| `legal_terms_b4` | Payment is simulated in this version. An administrator approves each request. | Le paiement est simulé dans cette version. Un administrateur approuve chaque demande. | الدفع محاكى في هذه النسخة. يوافق المسؤول على كل طلب. |  |  |
| `legal_terms_b5` | Listings or accounts that break these terms may be removed. | Les annonces ou comptes qui enfreignent ces conditions peuvent être supprimés. | قد تُحذف الإعلانات أو الحسابات المخالفة لهذه الشروط. |  |  |
| `legal_terms_t1` | Using PetNet | Utiliser PetNet | استخدام PetNet |  |  |
| `legal_terms_t2` | Your listings | Vos annonces | إعلاناتك |  |  |
| `legal_terms_t3` | Adoption and foster | Adoption et famille d’accueil | التبني والرعاية المؤقتة |  |  |
| `legal_terms_t4` | Community Plus | Community Plus | Community Plus | LATIN_IN_AR(Community, Plus) |  |
| `legal_terms_t5` | Misuse | Abus | إساءة الاستخدام | LONG_AR(15/6) |  |

## `limit_sheet` (5)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `limit_sheet_body` | Subscribe to post {count} or more animals and manage all requests. | Abonnez-vous pour publier {count} animaux ou plus et gérer toutes les demandes. | اشترك لنشر {count} حيوانات أو أكثر وإدارة جميع الطلبات. |  |  |
| `limit_sheet_not_now` | Not now | Pas maintenant | ليس الآن | LONG_FR(14/7) |  |
| `limit_sheet_per_month` | per month | par mois | شهرياً |  |  |
| `limit_sheet_see_plans` | See plans | Voir les forfaits | عرض الباقات | LONG_FR(17/9) |  |
| `limit_sheet_title` | Free plan limit reached | Limite du forfait gratuit atteinte | تم الوصول إلى حد الباقة المجانية |  |  |

## `login` (15)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `login_create_account_link` | Create account | Créer un compte | إنشاء حساب |  |  |
| `login_email_hint` | hello@example.com | hello@example.com | hello@example.com | LATIN_IN_AR(hello, example, com) |  |
| `login_email_invalid` | Enter a valid email | Entrez un e-mail valide | أدخل بريداً إلكترونياً صالحاً |  |  |
| `login_email_label` | Email | E-mail | البريد الإلكتروني | LONG_AR(17/5) |  |
| `login_email_required` | Enter your email | Entrez votre e-mail | أدخل بريدك الإلكتروني |  |  |
| `login_fix_fields` | Please fix the highlighted fields | Veuillez corriger les champs indiqués | يرجى تصحيح الحقول المحددة |  |  |
| `login_forgot_password` | Forgot password? | Mot de passe oublié ? | هل نسيت كلمة المرور؟ |  |  |
| `login_new_to_petnet` | New to PetNet? | Nouveau sur PetNet ? | جديد في PetNet؟ |  |  |
| `login_password_hint` | Your password | Votre mot de passe | كلمة مرورك |  |  |
| `login_password_label` | Password | Mot de passe | كلمة المرور |  |  |
| `login_password_required` | Enter your password | Entrez votre mot de passe | أدخل كلمة المرور |  |  |
| `login_password_reset_feature` | Password reset | Réinitialisation du mot de passe | إعادة تعيين كلمة المرور | LONG_FR(32/14); LONG_AR(23/14) |  |
| `login_sign_in_button` | Sign in | Se connecter | تسجيل الدخول | LONG_FR(12/7); LONG_AR(12/7) |  |
| `login_subtitle` | Your new friend might be waiting. | Votre nouvel ami vous attend peut-être. | قد يكون صديقك الجديد في انتظارك. |  |  |
| `login_title` | Welcome back | Bon retour | مرحباً بعودتك |  |  |

## `manage` (9)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `manage_ended_on` | Ended on {date} | Terminé le {date} | انتهى في {date} |  |  |
| `manage_renew` | Renew subscription | Renouveler l'abonnement | تجديد الاشتراك |  |  |
| `manage_renews_on` | Renews on {date} | Renouvellement le {date} | يتجدد في {date} |  |  |
| `manage_status_active` | Active | Actif | نشط |  |  |
| `manage_status_expired` | Expired | Expiré | منتهي الصلاحية | LONG_AR(14/7) |  |
| `manage_status_none` | No subscription | Aucun abonnement | لا يوجد اشتراك |  |  |
| `manage_status_pending` | Request waiting for approval | Demande en attente d'approbation | الطلب في انتظار الموافقة |  |  |
| `manage_status_rejected` | Request rejected | Demande refusée | تم رفض الطلب |  |  |
| `manage_title` | Manage subscription | Gérer l'abonnement | إدارة الاشتراك |  |  |

## `messages` (6)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `messages_empty` | No conversations yet. | Aucune conversation pour le moment. | لا توجد محادثات بعد. | LONG_FR(35/21) |  |
| `messages_load_error` | Could not load conversations. | Impossible de charger les conversations. | تعذّر تحميل المحادثات. |  |  |
| `messages_retry` | Try again | Réessayer | حاول مجدداً |  |  |
| `messages_search_empty` | No conversations match your search. | Aucune conversation ne correspond à votre recherche. | لا توجد محادثات مطابقة لبحثك. |  |  |
| `messages_search_hint` | Search messages... | Rechercher des messages... | ابحث في الرسائل... |  |  |
| `messages_title` | Messages | Messages | الرسائل |  |  |

## `nav` (6)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `nav_home` | Home | Accueil | الرئيسية | LONG_FR(7/4); LONG_AR(8/4) |  |
| `nav_post` | Post | Publier | نشر | LONG_FR(7/4) |  |
| `nav_profile` | Profile | Profil | حسابي |  |  |
| `nav_requests` | Requests | Demandes | الطلبات |  |  |
| `nav_saved` | Saved | Favoris | المحفوظات | LONG_AR(9/5) |  |
| `nav_search` | Search | Chercher | بحث |  |  |

## `notifications` (10)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `notifications_chat_fallback` | Conversation | Conversation | محادثة |  |  |
| `notifications_chat_unavailable` | Could not open this conversation. | Impossible d'ouvrir cette conversation. | تعذّر فتح هذه المحادثة. |  |  |
| `notifications_earlier` | Earlier | Plus tôt | سابقاً |  |  |
| `notifications_empty` | No notifications yet | Aucune notification pour le moment | لا توجد إشعارات بعد | LONG_FR(34/20) |  |
| `notifications_footer_subtitle` | This little one is keeping watch. | Ce petit veille au grain. | هذا الصغير يراقب الإشعارات نيابةً عنك. |  |  |
| `notifications_footer_title` | That's all for now | C'est tout pour le moment | هذا كل شيء حالياً |  |  |
| `notifications_load_error` | Could not load notifications | Impossible de charger les notifications | تعذّر تحميل الإشعارات |  |  |
| `notifications_mark_all_read` | Mark all read | Tout marquer comme lu | تحديد الكل كمقروء | LONG_FR(21/13) |  |
| `notifications_title` | Notifications | Notifications | الإشعارات |  |  |
| `notifications_today` | Today | Aujourd'hui | اليوم | LONG_FR(11/5) |  |

## `offline` (1)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `offline_banner` | You are offline | Vous êtes hors ligne | أنت غير متصل بالإنترنت |  |  |

## `plans` (17)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `plans_choose_plus` | Choose Community Plus | Choisir Community Plus | اختر Community Plus | LATIN_IN_AR(Community, Plus) |  |
| `plans_current_plan` | Current plan | Forfait actuel | الباقة الحالية |  |  |
| `plans_free_badge` | FREE | GRATUIT | مجاني | LONG_FR(7/4) |  |
| `plans_free_feat1` | Up to {count} active listings | Jusqu'à {count} annonces actives | حتى {count} إعلانات نشطة |  |  |
| `plans_free_feat2` | Receive adoption requests | Recevoir des demandes d'adoption | استقبال طلبات التبني |  |  |
| `plans_free_feat3` | Community profile | Profil communautaire | ملف تعريفي مجتمعي |  |  |
| `plans_free_title` | Community Basics | Essentiel Communauté | أساسيات المجتمع |  |  |
| `plans_most_loved` | MOST LOVED | LE PLUS APPRÉCIÉ | الأكثر طلباً |  |  |
| `plans_per_month` | / month | / mois | / شهر |  |  |
| `plans_plus_badge` | COMMUNITY PLUS | COMMUNITY PLUS | COMMUNITY PLUS | LATIN_IN_AR(COMMUNITY, PLUS) |  |
| `plans_plus_feat1` | Unlimited active listings | Annonces actives illimitées | إعلانات نشطة غير محدودة |  |  |
| `plans_plus_feat2` | Priority search placement | Mise en avant dans les recherches | أولوية الظهور في البحث |  |  |
| `plans_plus_feat3` | Shelter dashboard & insights | Tableau de bord et statistiques du refuge | لوحة تحكم وإحصائيات الملجأ |  |  |
| `plans_plus_feat4` | Verified partner highlight | Badge partenaire vérifié | تمييز الشريك الموثّق |  |  |
| `plans_plus_title` | More reach, more rescues | Plus de visibilité, plus de sauvetages | وصول أوسع، إنقاذ أكثر |  |  |
| `plans_subtitle` | Simple support for people doing big-hearted work. | Un soutien simple pour ceux qui accomplissent un travail au grand cœur. | دعم بسيط لأشخاص يقومون بعمل إنساني عظيم. |  |  |
| `plans_title` | Choose your plan | Choisissez votre forfait | اختر باقتك |  |  |

## `post` (38)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `post_add_photos` | Add photos | Ajouter des photos | إضافة صور | LONG_FR(18/10) |  |
| `post_age_hint` | Example: 2 years | Exemple : 2 ans | مثال: 2 years | LATIN_IN_AR(years) |  |
| `post_age_invalid` | Use a format like "2 years" or "8 months" | Utilisez un format comme « 2 years » ou « 8 months » | استخدم صيغة مثل "2 years" أو "8 months" | LATIN_IN_AR(years, months); EN_IN_FR(years, months) |  |
| `post_age_label` | Age | Âge | العمر | LONG_AR(5/3) |  |
| `post_age_required` | Enter the age | Entrez l'âge | أدخل العمر |  |  |
| `post_cancel_button` | Cancel | Annuler | إلغاء |  |  |
| `post_fix_fields` | Please fix the highlighted fields | Veuillez corriger les champs indiqués | يرجى تصحيح الحقول المحددة |  |  |
| `post_gallery_error` | Could not open the gallery | Impossible d'ouvrir la galerie | تعذّر فتح معرض الصور |  |  |
| `post_name_hint` | e.g. Rami | ex. Rami | مثال: رامي |  |  |
| `post_name_label` | Animal's name | Nom de l'animal | اسم الحيوان |  |  |
| `post_name_required` | Enter the animal's name | Entrez le nom de l'animal | أدخل اسم الحيوان |  |  |
| `post_notes_hint` | Describe the animal and its personality... | Décrivez l'animal et sa personnalité... | صف الحيوان وشخصيته... |  |  |
| `post_notes_label` | Additional information | Informations complémentaires | معلومات إضافية |  |  |
| `post_photo_required` | Add at least one photo | Ajoutez au moins une photo | أضف صورة واحدة على الأقل |  |  |
| `post_quota_used` | {used} of {limit} used | {used} sur {limit} utilisés | تم استخدام {used} من {limit} |  |  |
| `post_save_draft` | Save draft | Enregistrer le brouillon | حفظ المسودة | LONG_FR(24/10) |  |
| `post_sex_female` | Female | Femelle | أنثى |  |  |
| `post_sex_label` | Sex | Sexe | الجنس | LONG_AR(5/3) |  |
| `post_sex_male` | Male | Mâle | ذكر |  |  |
| `post_sex_unknown` | Unknown | Inconnu | غير معروف |  |  |
| `post_size_label` | Size | Taille | الحجم |  |  |
| `post_size_large` | Large | Grand | كبير |  |  |
| `post_size_medium` | Medium | Moyen | متوسط |  |  |
| `post_size_small` | Small | Petit | صغير |  |  |
| `post_species_bird` | Bird | Oiseau | طائر |  |  |
| `post_species_cat` | Cat | Chat | قط |  |  |
| `post_species_dog` | Dog | Chien | كلب | LONG_FR(5/3) |  |
| `post_species_label` | Species | Espèce | النوع |  |  |
| `post_species_other` | Other | Autre | أخرى |  |  |
| `post_species_rabbit` | Rabbit | Lapin | أرنب |  |  |
| `post_submit_button` | Post animal | Publier l'animal | نشر الحيوان |  |  |
| `post_subtitle` | Help the right family get to know them. | Aidez la bonne famille à faire sa connaissance. | ساعد العائلة المناسبة على التعرّف عليه. |  |  |
| `post_title` | Post an animal | Publier un animal | نشر حيوان |  |  |
| `post_up_to_photos` | Up to {max} | Jusqu'à {max} | حتى {max} صور |  |  |
| `post_vaccination_label` | Vaccination | Vaccination | التطعيم |  |  |
| `post_vaccination_no` | Not vaccinated | Non vacciné | غير مُطعّم |  |  |
| `post_vaccination_unknown` | Unknown | Inconnu | غير معروف |  |  |
| `post_vaccination_yes` | Vaccinated | Vacciné | مُطعّم |  |  |

## `profile` (34)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `profile_about_us` | About us | À propos de nous | من نحن | LONG_FR(16/8) |  |
| `profile_animal_details_error` | Could not load animal details. | Impossible de charger les détails de l'animal. | تعذّر تحميل تفاصيل الحيوان. |  |  |
| `profile_animals_posted` | Animals posted | Animaux publiés | الحيوانات المنشورة |  |  |
| `profile_contact_shelter` | Contact shelter | Contacter le refuge | تواصل مع الملجأ |  |  |
| `profile_delete_confirm` | Delete | Supprimer | حذف |  |  |
| `profile_delete_message` | This listing will be removed for everyone. This cannot be undone. | Cette annonce sera supprimée pour tout le monde. Cette action est irréversible. | سيتم إزالة هذا الإعلان للجميع. لا يمكن التراجع عن هذا الإجراء. |  |  |
| `profile_delete_title` | Delete {name}? | Supprimer {name} ? | حذف {name}؟ |  |  |
| `profile_edit_button` | Edit profile | Modifier le profil | تعديل الملف الشخصي |  |  |
| `profile_edit_my_button` | Edit my profile | Modifier mon profil | تعديل ملفي الشخصي |  |  |
| `profile_limit_reached` | You reached the limit of {limit} animals | Vous avez atteint la limite de {limit} animaux | لقد وصلت إلى الحد الأقصى وهو {limit} حيوانات |  |  |
| `profile_load_error` | Could not load profile | Impossible de charger le profil | تعذّر تحميل الملف الشخصي |  |  |
| `profile_my_animals_empty` | You have not posted any animal yet. | Vous n'avez pas encore publié d'animal. | لم تقم بنشر أي حيوان بعد. |  |  |
| `profile_my_animals_error` | Could not load your animals | Impossible de charger vos animaux | تعذّر تحميل حيواناتك |  |  |
| `profile_my_animals_title` | My animals | Mes animaux | حيواناتي |  |  |
| `profile_no_description` | No description added yet. | Aucune description ajoutée pour le moment. | لم يُضف وصف بعد. | LONG_FR(42/25) |  |
| `profile_our_animals` | Our animals | Nos animaux | حيواناتنا |  |  |
| `profile_post_animal` | Post an animal | Publier un animal | نشر حيوان |  |  |
| `profile_recent_requests` | Recent requests | Demandes récentes | الطلبات الأخيرة |  |  |
| `profile_remaining_many` | You can post {count} more animals | Vous pouvez publier {count} animaux de plus | يمكنك نشر {count} حيوانات إضافية |  |  |
| `profile_remaining_one` | You can post 1 more animal | Vous pouvez publier 1 animal de plus | يمكنك نشر حيوان واحد إضافي |  |  |
| `profile_retry` | Retry | Réessayer | إعادة المحاولة | LONG_FR(9/5); LONG_AR(14/5) |  |
| `profile_role_adopter` | Animal lover | Ami des animaux | محبّ للحيوانات |  |  |
| `profile_role_owner` | Animal owner | Propriétaire | مالك حيوان |  |  |
| `profile_role_shelter` | Verified shelter | Refuge vérifié | ملجأ موثّق |  |  |
| `profile_saved_empty_subtitle` | Tap the heart on an animal to save it here. | Appuyez sur le cœur d'un animal pour l'enregistrer ici. | اضغط على القلب لحفظ الحيوان هنا. |  |  |
| `profile_saved_empty_title` | No saved animals yet | Aucun animal enregistré | لا توجد حيوانات محفوظة بعد |  |  |
| `profile_shelter_dashboard` | Shelter dashboard | Tableau de bord du refuge | لوحة تحكم الملجأ |  |  |
| `profile_stat_adopted` | Adopted | Adoptés | تم تبنّيها |  |  |
| `profile_stat_animals` | Animals | Animaux | حيوانات |  |  |
| `profile_stat_available` | Available | Disponibles | متاحة |  |  |
| `profile_tab_requests` | My requests | Mes demandes | طلباتي |  |  |
| `profile_tab_saved` | Saved animals | Animaux enregistrés | الحيوانات المحفوظة |  |  |
| `profile_title` | My profile | Mon profil | ملفي الشخصي |  |  |
| `profile_try_again` | Try again | Réessayer | حاول مجدداً |  |  |

## `report` (14)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `report_cancel` | Cancel | Annuler | إلغاء |  |  |
| `report_details_hint` | Tell us what you noticed... | Dites-nous ce que vous avez remarqué... | أخبرنا بما لاحظته... |  |  |
| `report_details_label` | More details (optional) | Plus de détails (facultatif) | تفاصيل إضافية (اختياري) |  |  |
| `report_failed` | Could not send the report | Impossible d’envoyer le signalement | تعذر إرسال البلاغ |  |  |
| `report_queued` | You are offline. The report will be sent later. | Vous êtes hors ligne. Le signalement sera envoyé plus tard. | أنت غير متصل. سيُرسل البلاغ لاحقًا. |  |  |
| `report_reason_fake` | Fake listing | Fausse annonce | إعلان مزيف |  |  |
| `report_reason_inappropriate` | Inappropriate content | Contenu inapproprié | محتوى غير لائق |  |  |
| `report_reason_other` | Other | Autre | سبب آخر |  |  |
| `report_reason_wrong` | Wrong information | Informations erronées | معلومات خاطئة |  |  |
| `report_send` | Send report | Envoyer le signalement | إرسال البلاغ | LONG_FR(22/11) |  |
| `report_sent` | Report sent | Signalement envoyé | تم إرسال البلاغ | LONG_FR(18/11) |  |
| `report_sign_in` | Please sign in to report | Connectez-vous pour signaler | سجّل الدخول للإبلاغ |  |  |
| `report_subtitle` | Your report is confidential. Help us understand what's wrong. | Votre signalement est confidentiel. Aidez-nous à comprendre le problème. | بلاغك سري. ساعدنا على فهم المشكلة. |  |  |
| `report_title` | Report listing | Signaler une annonce | الإبلاغ عن إعلان |  |  |

## `requests` (5)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `requests_caught_up` | You're all caught up | Vous êtes à jour | اطّلعت على جميع الطلبات |  |  |
| `requests_item_title` | {type} request - {animalName} | Demande ({type}) - {animalName} | طلب {type} - {animalName} |  |  |
| `requests_tab_received` | Received | Reçues | الواردة |  |  |
| `requests_tab_sent` | Sent | Envoyées | المرسلة | LONG_FR(8/4); LONG_AR(7/4) |  |
| `requests_title` | Requests | Demandes | الطلبات |  |  |

## `reset_password` (4)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `reset_password_button` | Send reset link | Envoyer le lien | إرسال الرابط |  |  |
| `reset_password_generic_sent` | If an account exists for this email, a reset link was sent. | Si un compte existe pour cet e-mail, un lien de réinitialisation a été envoyé. | إذا كان هناك حساب مرتبط بهذا البريد الإلكتروني، فقد تم إرسال رابط إعادة التعيين. |  |  |
| `reset_password_subtitle` | Enter your email and we will send you a password reset link. | Entrez votre e-mail et nous vous enverrons un lien de réinitialisation. | أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور. |  |  |
| `reset_password_title` | Reset password | Réinitialiser le mot de passe | إعادة تعيين كلمة المرور | LONG_FR(29/14); LONG_AR(23/14) |  |

## `saved` (4)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `saved_empty_subtitle` | Tap the heart on an animal to save it here. | Appuyez sur le cœur d'un animal pour l'enregistrer ici. | اضغط على القلب لحفظ الحيوان هنا. |  |  |
| `saved_empty_title` | No saved animals yet | Aucun animal enregistré | لا توجد حيوانات محفوظة بعد |  |  |
| `saved_retry` | Try again | Réessayer | حاول مجدداً |  |  |
| `saved_title` | Saved animals | Animaux enregistrés | الحيوانات المحفوظة |  |  |

## `search` (12)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `search_clear_filters` | Clear all filters | Effacer les filtres | مسح جميع الفلاتر |  |  |
| `search_empty_subtitle` | Try adjusting your filters or search term. | Essayez de modifier vos filtres ou votre recherche. | جرّب تعديل الفلاتر أو كلمة البحث. |  |  |
| `search_empty_title` | No animals match your search | Aucun animal ne correspond | لا توجد حيوانات مطابقة لبحثك |  |  |
| `search_eyebrow` | A FRIEND IS WAITING | UN AMI VOUS ATTEND | صديق ينتظرك |  |  |
| `search_hint` | Search by name or breed | Rechercher par nom ou race | ابحث بالاسم أو السلالة |  |  |
| `search_result_one` | 1 animal found | 1 animal trouvé | تم العثور على حيوان واحد | LONG_AR(24/14) |  |
| `search_results_many` | {count} animals found | {count} animaux trouvés | تم العثور على {count} حيوانات |  |  |
| `search_retry` | Try again | Réessayer | حاول مجدداً |  |  |
| `search_sort_farthest` | Farthest | Plus éloigné | الأبعد |  |  |
| `search_sort_name` | Name (A-Z) | Nom (A-Z) | الاسم (أ-ي) |  |  |
| `search_sort_nearest` | Nearest | Plus proche | الأقرب |  |  |
| `search_title` | Search | Recherche | بحث |  |  |

## `settings` (16)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `settings_about` | About PetNet | À propos de PetNet | حول PetNet |  |  |
| `settings_choose_language` | Choose your language | Choisissez votre langue | اختر لغتك |  |  |
| `settings_delete_account` | Delete account | Supprimer le compte | حذف الحساب |  |  |
| `settings_help` | Help center | Centre d'aide | مركز المساعدة |  |  |
| `settings_language` | Language | Langue | اللغة |  |  |
| `settings_language_error` | Could not change the language | Impossible de changer la langue | تعذّر تغيير اللغة |  |  |
| `settings_logout` | Log out | Se déconnecter | تسجيل الخروج | LONG_FR(14/7); LONG_AR(12/7) |  |
| `settings_logout_confirm_msg` | Are you sure you want to log out? | Voulez-vous vraiment vous déconnecter ? | هل أنت متأكد من رغبتك في تسجيل الخروج؟ |  |  |
| `settings_notifications` | Notifications | Notifications | الإشعارات |  |  |
| `settings_previews` | Message previews | Aperçu des messages | معاينة الرسائل |  |  |
| `settings_privacy` | Privacy | Confidentialité | الخصوصية | LONG_FR(15/7) |  |
| `settings_push` | Push notifications | Notifications push | الإشعارات الفورية |  |  |
| `settings_section_account` | ACCOUNT | COMPTE | الحساب |  |  |
| `settings_section_preferences` | PREFERENCES | PRÉFÉRENCES | التفضيلات |  |  |
| `settings_section_support` | SUPPORT & LEGAL | AIDE ET MENTIONS LÉGALES | الدعم والشؤون القانونية |  |  |
| `settings_title` | Settings | Paramètres | الإعدادات |  |  |

## `share` (3)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `share_animal_text` | Meet {name}, looking for a loving home on PetNet! | Découvrez {name}, à la recherche d’un foyer sur PetNet ! | تعرّف على {name}، يبحث عن بيت دافئ على PetNet! |  |  |
| `share_failed` | Could not open sharing | Impossible d’ouvrir le partage | تعذّر فتح المشاركة |  |  |
| `share_with_friends` | Share with friends | Partager avec des amis | شارك مع الأصدقاء |  |  |

## `shelter` (15)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `shelter_about_us` | About us | À propos | من نحن |  |  |
| `shelter_animals_in_care` | Animals in our care | Animaux à notre charge | حيوانات في رعايتنا |  |  |
| `shelter_hours` | Hours | Horaires | ساعات العمل | LONG_AR(11/5) |  |
| `shelter_listings_count` | {count, plural, =0{0 listings} =1{1 listing} other{{count} listings}} | {count, plural, =0{0 annonce} =1{1 annonce} other{{count} annonces}} | {count, plural, =0{0 إعلان} =1{إعلان واحد} =2{إعلانان} few{{count} إعلانات} many{{count} إعلاناً} other{{count} إعلان}} | LONG_AR(119/69) |  |
| `shelter_message_clinic` | Message clinic | Contacter la clinique | مراسلة العيادة |  |  |
| `shelter_message_shelter` | Message shelter | Contacter le refuge | مراسلة الملجأ |  |  |
| `shelter_message_store` | Message store | Contacter la boutique | مراسلة المتجر | LONG_FR(21/13) |  |
| `shelter_no_animals` | No animals listed right now. | Aucun animal listé pour le moment. | لا توجد حيوانات معروضة حالياً. |  |  |
| `shelter_no_description` | No description yet. | Aucune description pour le moment. | لا يوجد وصف بعد. | LONG_FR(34/19) |  |
| `shelter_not_set` | Not set | Non renseignés | غير محددة | LONG_FR(14/7) |  |
| `shelter_not_shared` | Not shared | Non communiqué | غير متاح |  |  |
| `shelter_phone` | Phone | Téléphone | الهاتف | LONG_FR(9/5) |  |
| `shelter_verified_shelter` | Verified shelter | Refuge vérifié | ملجأ موثّق |  |  |
| `shelter_verified_store` | Verified store | Boutique vérifiée | متجر موثّق |  |  |
| `shelter_verified_vet` | Verified vet | Vétérinaire vérifié | طبيب بيطري موثّق |  |  |

## `signup` (31)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `signup_already_account` | Already have an account? | Vous avez déjà un compte ? | هل لديك حساب بالفعل؟ |  |  |
| `signup_create_button` | Create account | Créer un compte | إنشاء حساب |  |  |
| `signup_email_hint` | hello@example.com | hello@example.com | hello@example.com | LATIN_IN_AR(hello, example, com) |  |
| `signup_email_invalid` | Enter a valid email | Entrez un e-mail valide | أدخل بريداً إلكترونياً صالحاً |  |  |
| `signup_email_label` | Email | E-mail | البريد الإلكتروني | LONG_AR(17/5) |  |
| `signup_email_required` | Enter your email | Entrez votre e-mail | أدخل بريدك الإلكتروني |  |  |
| `signup_fix_fields` | Please fix the highlighted fields | Veuillez corriger les champs indiqués | يرجى تصحيح الحقول المحددة |  |  |
| `signup_joining_as` | I am joining as | Je m'inscris en tant que | أنضم بصفتي |  |  |
| `signup_name_hint` | Your name | Votre nom | اسمك |  |  |
| `signup_name_label` | Full name | Nom complet | الاسم الكامل |  |  |
| `signup_name_required` | Enter your full name | Entrez votre nom complet | أدخل اسمك الكامل |  |  |
| `signup_password_hint` | At least 8 characters | Au moins 8 caractères | 8 أحرف على الأقل |  |  |
| `signup_password_label` | Password | Mot de passe | كلمة المرور |  |  |
| `signup_password_min_length` | Use at least 8 characters | Utilisez au moins 8 caractères | استخدم 8 أحرف على الأقل |  |  |
| `signup_password_required` | Enter a password | Entrez un mot de passe | أدخل كلمة المرور |  |  |
| `signup_role_adopter_desc` | I want to adopt or foster an animal. | Je souhaite adopter ou accueillir un animal. | أريد تبنّي أو رعاية حيوان مؤقتاً. |  |  |
| `signup_role_adopter_tag` | Browse, request, save. | Parcourir, demander, enregistrer. | تصفّح، قدّم طلباً، احفظ. |  |  |
| `signup_role_adopter_title` | Adopter | Adoptant | متبنٍّ |  |  |
| `signup_role_owner_desc` | I must rehome my pet. | Je dois confier mon animal à une nouvelle famille. | أحتاج لإيجاد عائلة جديدة لحيواني. | LONG_FR(50/21) |  |
| `signup_role_owner_tag` | Up to 5 animals, free. | Jusqu'à 5 animaux, gratuit. | حتى 5 حيوانات مجاناً. |  |  |
| `signup_role_owner_title` | Owner | Propriétaire | مالك | LONG_FR(12/5) |  |
| `signup_role_shelter_desc` | I run a shelter or rescue. | Je gère un refuge ou un sauvetage. | أدير ملجأ أو جمعية إنقاذ. |  |  |
| `signup_role_shelter_tag` | 2 free animals, subscribe for 3 or more. | 2 animaux gratuits, abonnez-vous pour 3 ou plus. | حيوانان مجاناً، اشترك لـ 3 أو أكثر. |  |  |
| `signup_role_shelter_title` | Shelter / Rescuer | Refuge / Sauveteur | ملجأ / منقذ |  |  |
| `signup_sign_in_link` | Sign in | Se connecter | تسجيل الدخول | LONG_FR(12/7); LONG_AR(12/7) |  |
| `signup_subtitle` | Join Algeria's caring animal community. | Rejoignez la communauté solidaire des animaux en Algérie. | انضم إلى مجتمع الرفق بالحيوان في الجزائر. |  |  |
| `signup_title` | Create account | Créer un compte | إنشاء حساب |  |  |
| `signup_wilaya_hint` | Select your wilaya | Sélectionnez votre wilaya | اختر ولايتك |  |  |
| `signup_wilaya_label` | Wilaya | Wilaya | الولاية |  |  |
| `signup_wilaya_picker_title` | Select your wilaya | Sélectionnez votre wilaya | اختر ولايتك |  |  |
| `signup_wilaya_required` | Choose your wilaya | Choisissez votre wilaya | اختر ولايتك |  |  |

## `splash` (2)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `splash_tagline` | One Network,<br>Countless Second Chances | Un réseau,<br>d'innombrables secondes chances | شبكة واحدة،<br>فرص ثانية لا تُحصى |  |  |
| `splash_tap_to_continue` | Tap anywhere to continue | Appuyez n'importe où pour continuer | اضغط في أي مكان للمتابعة |  |  |

## `status` (4)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `status_adopted` | Adopted | Adopté | تم التبني |  |  |
| `status_available` | Available | Disponible | متاح |  |  |
| `status_pending` | Pending | En attente | قيد الانتظار | LONG_AR(12/7) |  |
| `status_urgent` | Urgent | Urgent | عاجل |  |  |

## `sub` (19)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `sub_change` | Change | Modifier | تغيير |  |  |
| `sub_choose_method` | Choose payment method | Choisissez un mode de paiement | اختر طريقة الدفع |  |  |
| `sub_method_baridimob` | BaridiMob | BaridiMob | بريدي موب |  |  |
| `sub_method_cash` | Cash at partner | Espèces chez un partenaire | نقداً لدى شريك | LONG_FR(26/15) |  |
| `sub_method_cash_desc` | Selected partner locations | Points partenaires sélectionnés | نقاط الشركاء المعتمدة |  |  |
| `sub_method_ccp` | CCP transfer | Virement CCP | تحويل بريدي CCP | LATIN_IN_AR(CCP) |  |
| `sub_method_transfer_desc` | Transfer details shown next | Coordonnées affichées ensuite | تظهر تفاصيل التحويل في الخطوة التالية |  |  |
| `sub_payment_ref_help` | Please include this reference with your transfer so we can confirm it quickly. | Veuillez inclure cette référence lors de votre virement afin que nous puissions le confirmer rapidement. | يرجى إرفاق هذا المرجع مع التحويل حتى نتمكن من تأكيده بسرعة. |  |  |
| `sub_payment_ref_label` | PAYMENT REFERENCE | RÉFÉRENCE DE PAIEMENT | مرجع الدفع |  |  |
| `sub_plan_name` | Community Plus | Community Plus | Community Plus | LATIN_IN_AR(Community, Plus) |  |
| `sub_plan_price` | 1,200 DA / month | 1 200 DA / mois | 1,200 دج / شهر |  |  |
| `sub_sent_snackbar` | Subscription request sent (demo only) | Demande d'abonnement envoyée (démo uniquement) | تم إرسال طلب الاشتراك (تجريبي فقط) |  |  |
| `sub_submit_button` | Submit request | Envoyer la demande | إرسال الطلب |  |  |
| `sub_title` | Subscription request | Demande d'abonnement | طلب اشتراك |  |  |
| `sub_upload_formats` | JPG, PNG or PDF | JPG, PNG ou PDF | JPG أو PNG أو PDF | LATIN_IN_AR(JPG, PNG, PDF) |  |
| `sub_upload_receipt` | Upload receipt | Téléverser le reçu | رفع إيصال الدفع |  |  |
| `sub_upload_title` | Upload payment receipt | Téléverser le reçu de paiement | رفع إيصال الدفع |  |  |
| `sub_waiting_body` | Most payments are reviewed within one business day. | La plupart des paiements sont vérifiés sous un jour ouvrable. | تُراجع معظم المدفوعات خلال يوم عمل واحد. |  |  |
| `sub_waiting_title` | Waiting for confirmation | En attente de confirmation | في انتظار التأكيد |  |  |

## `tr` (125)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `tr_accept` | Accept | Accepter | قبول |  |  |
| `tr_accepted` | Accepted | Acceptée | مقبول |  |  |
| `tr_account_created` | Account created | Compte créé | تم إنشاء الحساب |  |  |
| `tr_account_deleted` | Account deleted | Compte supprimé | تم حذف الحساب |  |  |
| `tr_adopted` | Marked as adopted | Marqué comme adopté | تم تعليمه كمتبنى |  |  |
| `tr_adoption` | Adoption | Adoption | تبني |  |  |
| `tr_age` | Enter a name and an age like "2 years" | Saisissez un nom et un âge comme "2 years" | أدخل الاسم وعمرا مثل "2 years" | LATIN_IN_AR(years); EN_IN_FR(years) |  |
| `tr_age_required` | Please enter an age. | Veuillez saisir un âge. | يرجى إدخال العمر. |  |  |
| `tr_animal_id_invalid` | Invalid animal id. | Identifiant d'animal invalide. | معرّف الحيوان غير صالح. | LONG_FR(30/18) |  |
| `tr_animal_name` | Enter the animal's name | Saisissez le nom de l'animal | أدخل اسم الحيوان |  |  |
| `tr_animals_load_fail` | Could not load animals. | Impossible de charger les animaux. | تعذّر تحميل الحيوانات. |  |  |
| `tr_animals_search_fail` | Could not search animals. | Impossible de rechercher les animaux. | تعذّر البحث عن الحيوانات. |  |  |
| `tr_back_home` | Back to home | Retour à l'accueil | العودة للرئيسية |  |  |
| `tr_cancel` | Cancel | Annuler | إلغاء |  |  |
| `tr_close` | Close | Fermer | إغلاق |  |  |
| `tr_confirm` | Confirm | Confirmer | تأكيد |  |  |
| `tr_connection` | Check your connection and try again | Vérifiez la connexion et réessayez | تحقق من الاتصال وحاول مجددا |  |  |
| `tr_conv_id_invalid` | Invalid conversation id. | Identifiant de conversation invalide. | معرّف المحادثة غير صالح. |  |  |
| `tr_conv_load_fail` | Could not load conversations. | Impossible de charger les conversations. | تعذّر تحميل المحادثات. |  |  |
| `tr_conv_mark_read_fail` | Could not mark conversation as read. | Impossible de marquer comme lu. | تعذّر تحديد المحادثة كمقروءة. |  |  |
| `tr_conv_not_participant` | Not a participant in this conversation. | Vous ne participez pas à cette conversation. | لست مشاركاً في هذه المحادثة. |  |  |
| `tr_data_fail` | Could not delete your data | Suppression des données impossible | تعذّر حذف بياناتك |  |  |
| `tr_data_ok` | Your data was deleted | Vos données ont été supprimées | تم حذف بياناتك |  |  |
| `tr_decline` | Decline | Refuser | رفض |  |  |
| `tr_declined` | Declined | Refusée | مرفوض |  |  |
| `tr_delete` | Delete | Supprimer | حذف |  |  |
| `tr_delete_fail` | Could not delete the animal | Suppression impossible | تعذّر حذف الحيوان |  |  |
| `tr_delete_q` | Delete {name}? | Supprimer {name} ? | حذف {name}؟ |  |  |
| `tr_deleted` | Animal deleted | Animal supprimé | تم حذف الحيوان |  |  |
| `tr_dialer` | Could not open the dialer | Impossible d'ouvrir le téléphone | تعذّر فتح تطبيق الاتصال |  |  |
| `tr_directory_load_fail` | Could not load directory. | Impossible de charger l'annuaire. | تعذّر تحميل الدليل. |  |  |
| `tr_distance_negative` | Distance cannot be negative. | La distance ne peut pas être négative. | لا يمكن أن تكون المسافة سالبة. |  |  |
| `tr_edit_listing` | Edit listing | Modifier l'annonce | تعديل الإعلان |  |  |
| `tr_email` | Enter your email | Saisissez votre e-mail | أدخل بريدك الإلكتروني |  |  |
| `tr_email_bad` | Enter a valid email | Saisissez un e-mail valide | أدخل بريدا إلكترونيا صحيحا |  |  |
| `tr_email_in_use` | This email is already registered | Cet e-mail est déjà enregistré | هذا البريد الإلكتروني مسجّل بالفعل |  |  |
| `tr_f_age` | Age | Âge | العمر | LONG_AR(5/3) |  |
| `tr_f_name` | Name | Nom | الاسم |  |  |
| `tr_f_notes` | Notes | Notes | ملاحظات |  |  |
| `tr_for_animal` | for {name} | pour {name} | من أجل {name} |  |  |
| `tr_foster` | Foster | Famille d'accueil | رعاية مؤقتة | LONG_FR(17/6); LONG_AR(11/6) |  |
| `tr_gallery` | Could not open the gallery | Impossible d'ouvrir la galerie | تعذّر فتح المعرض |  |  |
| `tr_generic` | Something went wrong, try again | Une erreur est survenue, réessayez | حدث خطأ، حاول مجددا |  |  |
| `tr_go_animals` | Go to my animals | Voir mes animaux | الذهاب إلى حيواناتي |  |  |
| `tr_limit` | You reached {count} animals | Limite de {count} animaux atteinte | بلغت الحد: {count} حيوانات |  |  |
| `tr_limit_body` | Mark one as adopted or remove one to post a new animal. | Marquez-en un comme adopté ou supprimez-en un. | علّم أحدها كمتبنى أو احذفه لنشر حيوان جديد |  |  |
| `tr_listing_ok` | Listing updated | Annonce mise à jour | تم تحديث الإعلان |  |  |
| `tr_live` | Your post is live. We hope the perfect family finds them very soon. | Votre annonce est en ligne. Une famille la trouvera vite, espérons-le. | إعلانك منشور، نتمنى أن يجد عائلة قريبا |  |  |
| `tr_load_fail` | Could not load your animals | Impossible de charger vos animaux | تعذّر تحميل حيواناتك |  |  |
| `tr_location` | Enter your location | Saisissez votre lieu | أدخل موقعك |  |  |
| `tr_mail` | Could not open an email app | Aucune application e-mail | تعذّر فتح تطبيق البريد |  |  |
| `tr_mark_adopted` | Mark as adopted | Marquer comme adopté | تعليم كمتبنى |  |  |
| `tr_msg_empty` | Message cannot be empty. | Le message ne peut pas être vide. | لا يمكن أن تكون الرسالة فارغة. |  |  |
| `tr_msg_load_fail` | Could not load messages. | Impossible de charger les messages. | تعذّر تحميل الرسائل. |  |  |
| `tr_msg_send_fail` | Could not send message. | Impossible d'envoyer le message. | تعذّر إرسال الرسالة. |  |  |
| `tr_msg_too_long` | Message is too long (max 1000 chars). | Message trop long (max 1000 caractères). | الرسالة طويلة جداً (الحد الأقصى 1000 حرف). |  |  |
| `tr_my_animals` | My animals | Mes animaux | حيواناتي |  |  |
| `tr_name` | Enter your full name | Saisissez votre nom complet | أدخل اسمك الكامل |  |  |
| `tr_name3` | Use at least 3 letters | Utilisez au moins 3 lettres | استعمل 3 أحرف على الأقل |  |  |
| `tr_new` | New | Nouveau | جديد | LONG_FR(7/3) |  |
| `tr_new_photos` | {count} / 3 new photos | {count} / 3 nouvelles photos | {count} / 3 صور جديدة |  |  |
| `tr_no_owner` | This animal has no owner account | Cet animal n'a pas de compte propriétaire | لا يوجد حساب لصاحب هذا الحيوان |  |  |
| `tr_no_requests` | No requests yet | Aucune demande | لا توجد طلبات بعد |  |  |
| `tr_no_undo` | This cannot be undone. | Action irréversible. | لا يمكن التراجع |  |  |
| `tr_none_posted` | You have not posted any animal yet. | Vous n'avez encore publié aucun animal. | لم تنشر أي حيوان بعد |  |  |
| `tr_not_found` | Animal not found | Animal introuvable | الحيوان غير موجود |  |  |
| `tr_notif_load_fail` | Could not load notifications. | Impossible de charger les notifications. | تعذّر تحميل الإشعارات. |  |  |
| `tr_now_on` | {name} is now on PetNet! | {name} est maintenant sur PetNet ! | {name} متاح الآن على PetNet! |  |  |
| `tr_offline` | No internet connection | Pas de connexion internet | لا يوجد اتصال بالإنترنت |  |  |
| `tr_own` | This is your own animal | C'est votre propre animal | هذا حيوانك |  |  |
| `tr_password` | Enter your password | Saisissez votre mot de passe | أدخل كلمة المرور |  |  |
| `tr_password_min_8` | Password must be at least 8 characters | Utilisez au moins 8 caractères | استخدم 8 أحرف على الأقل |  |  |
| `tr_pending_dup` | You already have a pending request for {name} | Vous avez déjà une demande en attente pour {name} | لديك طلب معلّق من أجل {name} |  |  |
| `tr_phone` | Use 10 digits, like 0550123456 | 10 chiffres, par ex. 0550123456 | استعمل 10 أرقام مثل 0550123456 |  |  |
| `tr_photo` | Add at least one photo | Ajoutez au moins une photo | أضف صورة واحدة على الأقل |  |  |
| `tr_post_fail` | Could not post the animal | Publication impossible | تعذّر نشر الحيوان |  |  |
| `tr_posted` | Animal posted | Animal publié | تم نشر الحيوان |  |  |
| `tr_profile_fail` | Could not save the profile | Enregistrement du profil impossible | تعذّر حفظ الملف |  |  |
| `tr_profile_none` | Profile not found | Profil introuvable | الملف غير موجود |  |  |
| `tr_profile_ok` | Profile updated | Profil mis à jour | تم تحديث الملف |  |  |
| `tr_published` | LISTING PUBLISHED | ANNONCE PUBLIÉE | تم نشر الإعلان |  |  |
| `tr_receipt_big` | Receipt must be 200 KB or smaller. Please choose a smaller image. | Le reçu doit faire 200 Ko au maximum. | يجب ألا يتجاوز الوصل 200 كيلوبايت |  |  |
| `tr_receipt_fail` | Could not pick the receipt image. | Impossible de choisir le reçu | تعذّر اختيار صورة الوصل |  |  |
| `tr_receipt_ok` | Receipt attached | Reçu joint | تم إرفاق الوصل |  |  |
| `tr_recent_login` | Please sign in again to delete your account | Reconnectez-vous pour supprimer votre compte | سجّل الدخول مجدداً لحذف حسابك |  |  |
| `tr_replace` | Replace photos | Remplacer les photos | استبدال الصور |  |  |
| `tr_req_accepted` | Request accepted | Demande acceptée | تم قبول الطلب |  |  |
| `tr_req_declined` | Request declined | Demande refusée | تم رفض الطلب |  |  |
| `tr_req_fail` | Could not update the request | Mise à jour de la demande impossible | تعذّر تحديث الطلب |  |  |
| `tr_req_login` | Please sign in to send a request | Connectez-vous pour envoyer une demande | سجّل الدخول لإرسال طلب |  |  |
| `tr_req_none` | Request not found | Demande introuvable | الطلب غير موجود |  |  |
| `tr_req_send_fail` | Could not send the request | Envoi de la demande impossible | تعذّر إرسال الطلب |  |  |
| `tr_req_sent` | Request sent | Demande envoyée | تم إرسال الطلب |  |  |
| `tr_req_type` | Choose Adopt or Foster | Choisissez adoption ou accueil | اختر التبني أو الرعاية |  |  |
| `tr_reset_email_sent` | If an account exists for this email, a reset link was sent. | Si un compte existe pour cet e-mail, un lien de réinitialisation a été envoyé. | إذا كان هناك حساب مرتبط بهذا البريد الإلكتروني، فقد تم إرسال رابط إعادة التعيين. |  |  |
| `tr_retry` | Retry | Réessayer | إعادة المحاولة | LONG_FR(9/5); LONG_AR(14/5) |  |
| `tr_role_invalid` | Please choose a valid role | Veuillez choisir un rôle valide | يرجى اختيار دور صالح |  |  |
| `tr_save` | Save | Enregistrer | حفظ | LONG_FR(11/4) |  |
| `tr_saved` | Saved | Enregistré | تم الحفظ | LONG_FR(10/5) |  |
| `tr_saved_load_fail` | Could not load saved animals. | Impossible de charger les favoris. | تعذّر تحميل المحفوظات. |  |  |
| `tr_saved_update_fail` | Could not update saved animals. | Mise à jour des favoris impossible. | تعذّر تحديث المحفوظات. |  |  |
| `tr_sending` | Submitting... | Envoi... | جار الإرسال... |  |  |
| `tr_setting_fail` | Could not save the setting | Réglage non enregistré | تعذّر حفظ الإعداد |  |  |
| `tr_signed_in` | Signed in | Connecté | تم تسجيل الدخول | LONG_AR(15/9) |  |
| `tr_signed_out` | Signed out | Déconnecté | تم تسجيل الخروج |  |  |
| `tr_signin` | Please sign in first | Connectez-vous d'abord | سجّل الدخول أولا |  |  |
| `tr_signin_post` | Please sign in to post an animal. | Connectez-vous pour publier un animal. | سجّل الدخول لنشر حيوان. |  |  |
| `tr_species_required` | Please choose a species. | Veuillez choisir une espèce. | يرجى اختيار النوع. |  |  |
| `tr_sub_active` | Active subscription | Abonnement actif | اشتراك نشط |  |  |
| `tr_sub_fail` | Could not submit subscription request. Check your connection. | Envoi impossible. Vérifiez la connexion. | تعذّر إرسال الطلب، تحقق من الاتصال |  |  |
| `tr_sub_pending` | Request pending admin approval | Demande en attente d'approbation | الطلب في انتظار الموافقة |  |  |
| `tr_sub_rejected` | Previous request was rejected. You can submit a new one. | Demande précédente refusée. Vous pouvez en envoyer une autre. | رُفض الطلب السابق، يمكنك إرسال طلب جديد |  |  |
| `tr_tap_change` | {size} KB — tap to change | {size} Ko — toucher pour changer | {size} كيلوبايت — اضغط للتغيير |  |  |
| `tr_too_many_attempts` | Too many attempts, try again later | Trop de tentatives, réessayez plus tard | محاولات كثيرة جداً، حاول لاحقاً |  |  |
| `tr_unsaved` | Removed from saved | Retiré des favoris | أزيل من المحفوظات |  |  |
| `tr_urgent` | Urgent | Urgent | عاجل |  |  |
| `tr_verify_email_fail` | Could not send verification email | Impossible d'envoyer l'e-mail de vérification | تعذّر إرسال بريد التحقق |  |  |
| `tr_verify_email_sent` | Verification email sent | E-mail de vérification envoyé | تم إرسال بريد التحقق |  |  |
| `tr_verify_email_too_many` | Too many requests. Please wait before resending. | Trop de demandes. Patientez avant de renvoyer. | طلبات كثيرة جداً. انتظر قبل إعادة الإرسال. |  |  |
| `tr_view_post` | View post | Voir l'annonce | عرض الإعلان |  |  |
| `tr_weak_password` | Password is too weak | Mot de passe trop faible | كلمة المرور ضعيفة جداً |  |  |
| `tr_whatsapp` | Could not open WhatsApp | Impossible d'ouvrir WhatsApp | تعذّر فتح واتساب |  |  |
| `tr_wilaya_required` | Choose your wilaya | Choisissez votre wilaya | اختر ولايتك |  |  |
| `tr_wrong_credentials` | Wrong email or password | E-mail ou mot de passe incorrect | البريد الإلكتروني أو كلمة المرور غير صحيحة | LONG_AR(42/23) |  |
| `tr_wrong_password` | Wrong password | Mot de passe incorrect | كلمة المرور غير صحيحة |  |  |

## `urgent` (4)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `urgent_chip_injured` | Injured | Blessé | مصاب |  |  |
| `urgent_empty` | No animals in this category. | Aucun animal dans cette catégorie. | لا توجد حيوانات في هذه الفئة. |  |  |
| `urgent_title` | Animals in need of help | Animaux ayant besoin d'aide | حيوانات بحاجة إلى مساعدة |  |  |
| `urgent_waiting_count` | {count, plural, =0{No animals are waiting right now} =1{1 animal is waiting for you} other{{count} animals are waiting for you}} | {count, plural, =0{Aucun animal n'attend pour le moment} =1{1 animal vous attend} other{{count} animaux vous attendent}} | {count, plural, =0{لا توجد حيوانات بانتظار المساعدة حالياً} =1{حيوان واحد بانتظارك} =2{حيوانان بانتظارك} few{{count} حيوانات بانتظارك} many{{count} حيواناً بانتظارك} other{{count} حيوان بانتظارك}} |  |  |

## `verify_email` (10)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `verify_email_check_button` | I verified my email | J'ai vérifié mon e-mail | لقد تحقّقت من بريدي الإلكتروني |  |  |
| `verify_email_not_yet` | Your email is not verified yet. Please open the link in your inbox. | Votre e-mail n'est pas encore vérifié. Ouvrez le lien dans votre boîte de réception. | لم يتم التحقق من بريدك الإلكتروني بعد. يرجى فتح الرابط في صندوق الوارد. |  |  |
| `verify_email_resend_button` | Resend email | Renvoyer l'e-mail | إعادة إرسال البريد |  |  |
| `verify_email_resend_cooldown` | Resend email ({seconds}s) | Renvoyer l'e-mail ({seconds} s) | إعادة إرسال البريد ({seconds} ث) |  |  |
| `verify_email_sign_out` | Sign out | Se déconnecter | تسجيل الخروج | LONG_FR(14/8) |  |
| `verify_email_sign_out_msg` | Are you sure you want to sign out? | Voulez-vous vraiment vous déconnecter ? | هل أنت متأكد من رغبتك في تسجيل الخروج؟ |  |  |
| `verify_email_spam_hint` | If you do not see it, check your spam or junk folder. | Si vous ne le voyez pas, vérifiez votre dossier spam ou courrier indésirable. | إذا لم تجده، تحقّق من مجلد الرسائل غير المرغوب فيها. |  |  |
| `verify_email_subtitle` | We sent a verification link to {email}. Open it to activate your account. | Nous avons envoyé un lien de vérification à {email}. Ouvrez-le pour activer votre compte. | أرسلنا رابط تحقق إلى {email}. افتحه لتفعيل حسابك. |  |  |
| `verify_email_title` | Verify your email | Vérifiez votre e-mail | تحقّق من بريدك الإلكتروني |  |  |
| `verify_email_verified` | Email verified! | E-mail vérifié ! | تم التحقق من البريد الإلكتروني! | LONG_AR(31/15) |  |

## `welcome` (12)

| Key | English | French | Arabic | Flags | Comment |
| --- | --- | --- | --- | --- | --- |
| `welcome_get_started` | Get started | Commencer | ابدأ الآن |  |  |
| `welcome_lang_ar_caption` | Arabic · RTL | Arabe · RTL | العربية · من اليمين لليسار | LONG_AR(26/12) |  |
| `welcome_lang_en_caption` | English · LTR | Anglais · LTR | الإنجليزية · من اليسار لليمين | LONG_AR(29/13) |  |
| `welcome_lang_fr_caption` | French · LTR | Français · LTR | الفرنسية · من اليسار لليمين | LONG_AR(27/12) |  |
| `welcome_slide1_subtitle` | Discover loving animals near you, ready for their second chance. | Découvrez des animaux affectueux près de chez vous, prêts pour une seconde chance. | اكتشف حيوانات أليفة بالقرب منك، مستعدة لفرصة ثانية. |  |  |
| `welcome_slide1_title` | A home is waiting | Un foyer vous attend | منزل ينتظر |  |  |
| `welcome_slide2_subtitle` | Send a thoughtful message and meet them in a safe, simple way. | Envoyez un message attentionné et rencontrez-les en toute simplicité et sécurité. | أرسل رسالة لطيفة وتعرّف عليها بطريقة آمنة وبسيطة. |  |  |
| `welcome_slide2_title` | Every request counts | Chaque demande compte | كل طلب مهم |  |  |
| `welcome_slide3_subtitle` | Shelters, vets and animal lovers across Algeria, together. | Refuges, vétérinaires et amis des animaux à travers l'Algérie, ensemble. | ملاجئ وأطباء بيطريون ومحبو الحيوانات عبر الجزائر، معاً. |  |  |
| `welcome_slide3_title` | A caring community | Une communauté bienveillante | مجتمع متضامن |  |  |
| `welcome_subtitle` | Choose your preferred language | Choisissez votre langue préférée | اختر لغتك المفضلة |  |  |
| `welcome_title` | Welcome to PetNet | Bienvenue sur PetNet | مرحباً بكم في PetNet |  |  |

