# PetNet — One Network, Countless Second Chances

PetNet is a bilingual (**Arabic RTL** & **French**) Android mobile application built with Flutter that connects animal shelters, pet owners, foster families, and adopters across Algeria's 58 wilayas to coordinate animal rescue, foster placement, and adoption.

* **Team:** Atek Aya (Member A / Leader) & Zaboubi Abderrahmane (Member B)
* **Release APK (Sprint 1):** [Download `app-release.apk` on Google Drive](https://drive.google.com/file/d/1F1cSAw5t6ePVT1GVTy--DP7werW3SbRQ/view?usp=drive_link)
* **Git Tag:** `sprint1`

---

## Table of Contents
1. [How to Run the Project](#how-to-run-the-project)
2. [Accounts & Roles](#accounts--roles)
3. [Implemented Features & Screens (32 Pages)](#implemented-features--screens-32-pages)
4. [Architecture & Project Structure](#architecture--project-structure)

---

## How to Run the Project

### Option 1: Install the Release APK (Android)
1. Download the pre-built release APK from Google Drive:  
   **https://drive.google.com/file/d/1F1cSAw5t6ePVT1GVTy--DP7werW3SbRQ/view?usp=drive_link**
2. Open the downloaded `app-release.apk` file on your Android device.
3. If prompted, enable **Install unknown apps** for your browser or file manager, then tap **Install**.

### Option 2: Run from Source (Flutter SDK)
**Prerequisites:**
* Flutter SDK (3.x or later)
* Dart SDK
* Android Studio / VS Code with an Android emulator or physical Android device (USB debugging enabled)

**Steps:**
```bash
# 1. Clone the repository
git clone https://github.com/<your-org-or-username>/petnet_mobdev_project.git
cd petnet_mobdev_project

# 2. Checkout the Sprint 1 release tag (or main)
git checkout main

# 3. Install dependencies
flutter pub get

# 4. Generate localization files (Arabic & French)
flutter gen-l10n

# 5. Run on a connected Android device or emulator
flutter run

# (Optional) Build the release APK yourself
flutter build apk --release
```
*The compiled APK is generated at `build/app/outputs/flutter-apk/app-release.apk`.*

---

## Accounts & Roles

No hardcoded credentials are required—**users can register directly on the Create Account screen with any role** and immediately explore the tailored experience:

1. **Adopter (`Adopter`)**: Browse nearby animals, filter by species/age/wilaya, save favorite animals, send adoption or foster requests, and message shelters.
2. **Pet Owner (`Owner`)**: Manage personal profile, track posted animals (up to 5 active listings on the free tier), post new animals for rehoming, and view incoming requests.
3. **Shelter / Rescuer (`Shelter / Rescuer`)**: Access the Shelter Dashboard, manage active listings, accept/decline incoming adoption and foster requests, save animals, and manage **Community Plus** subscriptions (`1,200 DA / month` via BaridiMob, CCP transfer, or cash at partner).

> **Offline-First Local Storage:** The app initializes a local database pre-seeded with realistic Algerian animal profiles (*Rami, Mina, Felfel, Nougat, Louna*) and shelters (*Refuge El Rifq, Association Paw's, Cabinet Dr. Amel*), and persists newly created accounts, animal posts, saved favorites, and requests locally on the device.

---

## Implemented Features & Screens (32 Pages)

All 32 screens across 9 functional modules are implemented and wired:

| Section | Screens Included | Key Functionality |
| :--- | :--- | :--- |
| **01. Getting Started** | Splash, Welcome & Language, Create Account, Sign In | Bilingual onboarding (**العربية RTL** & **Français**), wilaya selector, role selection (Adopter / Owner / Shelter), account registration & login |
| **02. Discover Animals** | Home, Animals in Need of Help, Search, Filters | Urgent rescue carousel, species chips (*All, Dogs, Cats, Birds, Other*), wilaya & distance filtering, age range slider, keyword search |
| **03. Animals & Shelters** | Animal Details, Community Directory, Public Shelter Profile, Send a Request | Health & temperament tags, save/favorite toggle, verified shelter/vet/pet store directory, Adopt & Foster request submission |
| **04. Messages & Alerts** | Messages, Chat, Notifications | One-to-one shelter & adopter conversations, request status context header, grouped notifications (*Today / Earlier*) |
| **05. Role Profiles** | Adopter Profile, Owner Profile, Shelter Profile & Listings, Edit Profile | Role-specific headers, **Saved Animals** grid, **My Animals** management with delete confirmation, profile & organization editing |
| **06. Posting Animals** | Post an Animal, Listing Published, Owner Limit Reached | Multi-photo upload, species/age/sex/size/vaccination selectors, listing limit enforcement modal |
| **07. Shelter Dashboard** | Dashboard (Free Plan), Dashboard (Community Plus), Incoming Requests | Active listing counters, placement metrics, Received/Sent request tabs with one-tap Accept/Decline actions |
| **08. Plans & Billing** | Free Plan Limit Reached, Choose Your Plan, Subscription Request | **Community Basics** (`0 DA/month`) vs. **Community Plus** (`1,200 DA/month`) comparison, BaridiMob / CCP / Cash payment request flow |
| **09. Settings & Support** | Settings, Help & About, Report Listing, UI Components Gallery | Live language switcher (Arabic/French), privacy policy, expandable FAQ, listing report sheet, developer UI component showcase |

---

## Architecture & Project Structure

The codebase follows a feature-first structure with **BLoC / Cubit** state management and generated localizations (`app_localizations.dart`):

```text
lib/
├── core/
│   ├── router/          # Navigation helpers and route definitions
│   ├── services/        # Local database & image storage services
│   ├── theme/           # PetNet warm palette, typography, and theme data
│   ├── utils/           # Validation and return result helpers
│   └── widgets/         # Shared UI components (buttons, badges, cards, nav bar)
├── features/
│   ├── animals/         # Animal feed, details, search, filters, post animal
│   ├── auth/            # Splash, welcome/language, sign in, create account
│   ├── messages/        # Conversations list and 1-to-1 chat
│   ├── notifications/   # Activity alerts and notification state
│   ├── plans/           # Subscription tiers and checkout request
│   ├── profile/         # Adopter, Owner, and Shelter profiles + Edit Profile
│   ├── requests/        # Shelter dashboard and incoming/sent adoption requests
│   ├── saved/           # Saved/bookmarked animals state and persistence
│   └── settings/        # Language preferences, FAQ/Help, and report listing
└── l10n/                # Arabic (ar) and French (fr) ARB localization files
```