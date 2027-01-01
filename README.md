# PetNet — One Network, Countless Second Chances

PetNet is a trilingual (**English**, **French**, and **Arabic RTL**) Android application built with Flutter, SQLite, and Firebase (Spark plan). It connects adopters, pet owners, and animal shelters across Algeria's 58 wilayas for animal rescue, fostering, and adoption.

---

## Table of Contents

1. [What PetNet Is and Features by Role](#1-what-petnet-is-and-features-by-role)
2. [Architecture](#2-architecture)
3. [Requirements and Setup](#3-requirements-and-setup)
4. [Firebase Setup from Zero](#4-firebase-setup-from-zero)
5. [Accounts](#5-accounts)
6. [Business Rules and Limits](#6-business-rules-and-limits)
7. [Admin Steps in the Firebase Console](#7-admin-steps-in-the-firebase-console)
8. [Firestore Schema](#8-firestore-schema)
9. [Local SQLite Tables and Sync Listeners](#9-local-sqlite-tables-and-sync-listeners)
10. [Localisation](#10-localisation)
11. [Tests](#11-tests)
12. [Release Build](#12-release-build)
13. [Known Limits](#13-known-limits)
14. [Team and Course](#14-team-and-course)

---

## 1. What PetNet Is and Features by Role

PetNet lets two users on separate Android phones publish animals with photos, send and answer adoption/foster requests, chat in real time, receive in-app and local notifications, browse a community directory, and request a shelter subscription in three languages with offline caching via SQLite.

### Features by role

- **Adopter (`adopter`)**
  - Browse Home (urgent and nearby animals), Animals in Need, Search, and Filters (species, sex, age range/group, sort by Nearest/Farthest/Name using wilaya distances).
  - View Animal Details with lazy-loaded full photos cached locally, share a listing, or report a listing.
  - Save / bookmark favorite animals synced per account (`users/{uid}/saved/{animalId}`).
  - Send Adoption or Foster requests (one pending request per adopter per animal), track live status under **My requests**, and open chat once accepted or from animal details.
  - Browse the Community Directory (real shelter accounts, vets, pet stores) with call and WhatsApp links; chat is available for shelter accounts only.
  - Edit profile and avatar, switch language (EN / FR / AR RTL), manage notification switches, read Terms/Privacy/Help, contact support, and delete account.

- **Owner (`owner`)**
  - All browsing, saving, directory, chat, profile, and settings features.
  - Post animals (up to **`PlanConfig.ownerLimit` = 5** active listings; adopted and deleted listings free their slot) with up to **3 photos**.
  - Edit listings (name, age, notes, photos), mark as adopted (notifies requesters), and soft-delete listings.
  - Receive, accept, or decline incoming adoption/foster requests and chat with requesters.

- **Shelter / Rescuer (`shelter`)**
  - All Owner features plus public organization profile (`orgName`, `about`, `contactPhone`, admin-controlled `verified` badge) listed in the Community Directory.
  - Access the Shelter Dashboard with live counters (active listings, adopted, plan usage) and incoming requests inbox.
  - Free tier allows **`PlanConfig.freeShelterLimit` = 2** active listings.
  - Request **Community Plus** (**`PlanConfig.formattedPriceDa` = 1,200 DA** / month, unlimited active listings while active and unexpired) via simulated payment (BaridiMob, CCP, or cash reference + optional receipt upload up to **200 KB**), and view status/renewal on **Manage subscription**.

> **Check:** The Sprint 1 README link for the APK was removed/not re-verified for v1.0. Add the final signed v1.0 APK download link once Member B uploads it (Day 10).

---

## 2. Architecture

PetNet keeps the layered **UI → Cubit → Repository** architecture with a cloud source (Firebase Auth, Cloud Firestore, FCM) and a local cache (SQLite `petnet.db` v3 + cached image files).

- **Reads:** Always served from local SQLite (works offline; `ConnectivityService` displays an offline banner when DNS lookup fails).
- **Writes:** Core cloud writes go **Firestore first, then SQLite** (posting animals, editing/adopting/deleting listings, sending/updating requests, sending chat messages, pushing profile updates). **Exceptions confirmed in code:** `SavedRepository.toggle` updates SQLite first and dispatches the Firestore write with `unawaited(...)`; `NotificationsRepository.markRead` / `markAllRead` fire the Firestore update with `unawaited(...)` and update SQLite immediately.
- **Sync:** `SyncController.start(uid)` attaches 8 `SyncListener` instances (4 Member A, 4 Member B). On sign-out or account switch, `SyncController.stop(clear: true)` cancels every listener and clears the 5 personal tables (`saved_animals`, `requests`, `conversations`, `messages`, `notifications`), leaving `animals`, `organizations`, and `settings` (language/push preferences) intact.

The exact Mermaid source below is also saved in [`docs/architecture.mmd`](docs/architecture.mmd) for the presentation slides:

```mermaid
flowchart TB
  subgraph UI["UI Layer (Screens & Widgets)"]
    direction LR
    Screens["32 Screens\n(en / fr / ar RTL)"]
    Widgets["Shared Widgets &\nOfflineBannerHost"]
  end

  subgraph State["State Layer (BLoC / Cubit)"]
    direction LR
    CubitsA["Member A Cubits:\nAuthCubit, AnimalsCubit,\nSavedCubit, MessagesCubit,\nDirectoryCubit"]
    CubitsB["Member B Cubits:\nProfileCubit, MyAnimalsCubit,\nRequestsCubit, SettingsCubit,\nNotificationsCubit"]
  end

  subgraph Data["Repository & Service Layer"]
    direction LR
    Repos["Repositories:\nAnimals, AnimalPhotos, Auth,\nSaved, Conversations, Messages,\nDirectory, Profile, MyAnimals,\nRequests, Notifications,\nReports, Settings"]
    Services["Services:\nPhotoUpload, Thumbnail,\nImageStorage, Connectivity,\nNotificationService, Share"]
  end

  subgraph Local["Local Storage (On Device)"]
    direction LR
    SQLite[("SQLite (petnet.db v3)\nusers, animals, saved_animals,\nrequests, conversations, messages,\nnotifications, organizations,\nsync_state, settings")]
    Files[("App Documents Cache\nanimal_cache/*.jpg\navatar_*.jpg")]
  end

  subgraph Cloud["Firebase (Spark Plan)"]
    direction LR
    Auth["Firebase Auth\n(Email / Password)"]
    Firestore[("Cloud Firestore\nusers (+ private, saved, notifications),\nanimals, animal_photos, requests,\nconversations (+ messages),\nsubscriptions, reports, organizations")]
    FCM["Firebase Cloud Messaging\n(topic: petnet_all +\nfcmToken in private doc)"]
  end

  subgraph Sync["Sync Layer (SyncController)"]
    direction LR
    SyncA["Member A Listeners:\nAnimalsSync, SavedSync,\nMessagesSync, DirectorySync"]
    SyncB["Member B Listeners:\nRequestsSync, NotificationsSync,\nProfileSync, SubscriptionSync"]
  end

  UI --> State
  State --> Repos
  Repos --> Services
  Repos -- "Reads (cache always)" --> SQLite
  Repos -- "Writes (Firestore first*)" --> Firestore
  Repos --> Auth
  Repos --> Files
  Auth -. "start(uid) / stop(clear)" .-> Sync
  Firestore -- "Snapshot listeners" --> SyncA
  Firestore -- "Snapshot listeners" --> SyncB
  SyncA -- "Upsert / soft-delete" --> SQLite
  SyncB -- "Upsert / local notif" --> SQLite
  SyncA -- "delete cache on update" --> Files
  SyncB -- "avatar file cache" --> Files
  SyncB -- "in-memory hasPlus" --> State
  SyncA -- "changes stream" --> State
  SyncB -- "changes stream" --> State
  SyncB -- "showLocal()" --> Services
  FCM --> Services
```

### `lib/` Directory Layout

```text
lib/
├── main.dart                     # App bootstrap, Firebase/FCM init, MultiBlocProvider, OfflineBannerHost
├── firebase_options.dart         # Generated by FlutterFire CLI (Android only)
├── core/
│   ├── config/                   # plan_config.dart, posting_limits.dart, app_contact.dart, service_locator.dart
│   ├── constants/                # cloud_paths.dart, wilayas.dart, wilaya_coordinates.dart
│   ├── database/                 # db_helper.dart (v3), seed_data.dart, mock_data.dart
│   ├── router/                   # routes.dart, nav_helper.dart, chat_launcher.dart
│   ├── services/                 # connectivity, notification, photo_upload, thumbnail, image_storage, share, external_launcher
│   │   └── sync/                 # SyncController, SyncListener, SyncStateStore, Notifications/Profile/Requests/Subscription sync
│   ├── theme/                    # app_colors.dart, app_theme.dart
│   ├── utils/                    # age_utils, distance, return_result, message_codes, message_translator
│   └── widgets/                  # Shared UI components, OfflineBanner, StateViews
├── dev/                          # Developer utilities (incl. cloud_seed_main.dart)
├── features/
│   ├── animals/                  # {data, logic, presentation} — Feed, details, search, filters, post animal, AnimalsSync
│   ├── auth/                     # {data, logic, presentation} — Splash, welcome, login, signup, verify email, delete account
│   ├── messages/                 # {data, logic, presentation} — Conversations, chat, notifications, MessagesSync
│   ├── organizations/            # {data, logic, presentation} — Directory, shelter details, DirectorySync
│   ├── plans/                    # {data, logic, presentation} — Choose plan, free limit sheet, subscription request, manage
│   ├── profile/                  # {data, logic, presentation} — Adopter/Owner/Shelter profiles, edit, listing cloud, delete data
│   ├── requests/                 # {data, logic, presentation} — Dashboard, incoming/sent requests, adoption request form
│   ├── saved/                    # {data, logic, presentation} — Saved animals and SavedSync
│   └── settings/                 # {data, logic, presentation} — Settings, help, legal pages, report listing, components gallery
└── l10n/                         # app_en.arb, app_fr.arb, app_ar.arb + generated app_localizations*.dart
```

---

## 3. Requirements and Setup

### Versions Confirmed from Source

- **Dart SDK:** `^3.13.7` (from `pubspec.yaml`).
  > **Check:** The exact Flutter SDK version is not pinned in `pubspec.yaml`. Confirm and document the team's `flutter --version` output before final submission.
- **Android Gradle (`android/app/build.gradle.kts`):**
  - `compileSdk = 37`
  - `minSdk = flutter.minSdkVersion` (comment notes it was previously `24`)
  - `targetSdk = flutter.targetSdkVersion`
  - Java / Kotlin target: `JavaVersion.VERSION_17` / `JvmTarget.JVM_17`
  - Core library desugaring enabled: `com.android.tools:desugar_jdk_libs:2.1.4`
- **Key dependencies (`pubspec.yaml`):** `flutter_bloc ^9.1.2`, `get_it ^9.3.0`, `sqflite ^2.4.6`, `path_provider ^2.1.6`, `intl ^0.20.3`, `image_picker ^1.2.4`, `image ^4.15.0`, `url_launcher ^6.3.3`, `share_plus ^13.3.1`, `firebase_core ^5.2.0`, `firebase_auth ^7.1.0`, `cloud_firestore ^7.2.0`, `firebase_messaging ^17.1.0`, `flutter_local_notifications ^23.0.4`, `google_fonts ^9.0.0`.

### Setup and Run Commands

```bash
flutter pub get
flutter gen-l10n
flutter run
```

---

## 4. Firebase Setup from Zero

PetNet is designed for the **Firebase Spark (free) plan** (no Cloud Functions, no Firebase Storage).

1. **Create a Firebase project** in the Firebase Console.
   > **Check:** `firebase.json` currently points to project ID `petnet-app-dz` (`appId: 1:1077359578475:android:6270d7ef1d548f32fd102e`), while `lib/firebase_options.dart` points to project ID `petnet-app-29089` (`appId: 1:1063164158223:android:dbb0bb03892f8b05b01e7a`). Confirm which project is the real production project and re-run `flutterfire configure` so both files match.
2. **Register an Android app** using the package name from `android/app/build.gradle.kts`:
   - Current `applicationId` / `namespace`: `com.example.petnet_mobdev_project`
   > **Check:** `android/app/build.gradle.kts` still has the template `TODO` comment to replace `com.example.petnet_mobdev_project` with a unique Application ID before release. If you change it, re-register the Android app in Firebase and regenerate `google-services.json`.
3. **Download `google-services.json`** and place it at `android/app/google-services.json` (present in the repository).
   > **Check:** `android/app/build.gradle.kts` does not currently apply the `com.google.gms.google-services` Gradle plugin (it initializes Firebase via `DefaultFirebaseOptions.currentPlatform` in Dart). Confirm whether native FCM background delivery requires adding the plugin.
4. **Configure FlutterFire:**
   ```bash
   flutterfire configure
   ```
   This regenerates `lib/firebase_options.dart` and updates `firebase.json`.
5. **Enable Authentication → Sign-in method → Email/Password.**
6. **Create Cloud Firestore** in the Firebase Console (production mode, **not** test mode).
7. **Publish `firestore.rules`** from the repository root (`firestore.rules`).
8. **Create composite indexes:** The repository does **not** contain a `firestore.indexes.json` file. When you first run compound queries in the app, click the index-creation link printed in the Firestore error log. Known compound queries in code:
   - `requests`: `requesterId == uid` AND `animalId == id` (`RequestsRepository.addSent`)
   - `requests`: `ownerId == uid` AND `animalId == id` (`ListingCloud._notifyRequesters`)
   - (`AnimalsSync` filters and orders by `updatedAt` only; `SubscriptionSync` filters by `uid` without `orderBy` to avoid needing a composite index.)
9. **Enable Cloud Messaging (FCM).** `android/app/src/main/AndroidManifest.xml` already declares `POST_NOTIFICATIONS`, `default_notification_channel_id = petnet_default`, and `default_notification_icon = @mipmap/ic_launcher`.
10. **Run the Cloud Seed Tool (`lib/dev/cloud_seed_main.dart`):**
    ```bash
    flutter run -t lib/dev/cloud_seed_main.dart
    ```
    On the **Cloud Seed Tool** screen:
    - Sign in first with a Firebase Auth email/password account (required so security rules allow writes).
    - **Seed 7 Animals & Photos (with location):** deletes `animal_photos/seed_1_0`..`seed_7_0` (because rules disallow `update` on `animal_photos`), then writes `animals/seed_1`..`seed_7` (`Rami`, `Nougat`, `Mina`, `Louna`, `Felfel`, `Coco`, `Peluche`) owned by the signed-in `user.uid` (`ownerName: 'PetNet Seed Shelter'`, `shelterName: 'Refuge El Rifq'`, `location: '<wilaya>, Algeria'`, `photoCount: 1`, `status: 'available'`, `thumb` Blob) plus `animal_photos/seed_1_0`..`seed_7_0` (JPEG max width 800 px, quality 60).
    - **Delete Old Seed Photos:** manually deletes `animal_photos/seed_1_0`..`seed_7_0` if re-seeding.
    - **Seed 3 Demo Shelter Accounts:** creates the 3 demo shelter accounts in Firebase Auth along with `users/{uid}` (public, without `verified`) and `users/{uid}/private/account`.
    > **Check:** `lib/dev/cloud_seed_main.dart` does **not** seed the `organizations` collection (vets and pet stores). Document or add them directly in the Firebase Console (`organizations/{id}`).

---

## 5. Accounts

### Demo Shelter Accounts (from `lib/dev/cloud_seed_main.dart`)

| Email | Password | Organization Name | Wilaya | Contact Phone |
| :--- | :--- | :--- | :--- | :--- |
| `shelter1@petnet.dz` | `PetNet123!` | Refuge El Rifq | Alger | `0550000001` |
| `shelter2@petnet.dz` | `PetNet123!` | Paws of Oran | Oran | `0550000002` |
| `shelter3@petnet.dz` | `PetNet123!` | Blida Rescue | Blida | `0550000003` |

*(The local SQLite seed file `lib/core/database/seed_data.dart` also inserts a local-only fallback row `u_demo` / `adopter@petnet.dz` with no password.)*

### `@petnet.dz` Verification Exemption

In `lib/features/auth/data/verification_policy.dart`, `kVerificationExemptDomains = ['petnet.dz']`. Any account ending in `@petnet.dz` bypasses the email verification screen.

### Creating Owner, Adopter, and Shelter Accounts

1. Launch PetNet and tap through **Welcome** (choose English, العربية, or Français) → **Get Started** → **Create Account**.
2. Select a role: **`adopter`**, **`owner`**, or **`shelter`**.
3. Enter name (≥ 3 chars), valid email, password (≥ 8 chars), wilaya, and optional phone / orgName / about (for shelters).
4. `AuthRepository.signUp` creates the Firebase Auth user, writes `users/{uid}` (public, without `verified`, `email`, or `phone`), writes `users/{uid}/private/account` (`email`, optional `phone`, `createdAt`), and saves the local SQLite row.
5. Non-`@petnet.dz` accounts created at or after the verification cutoff must click the link sent by Firebase email verification before entering the main app.

---

## 6. Business Rules and Limits

| Rule / Constant | Value | Source |
| :--- | :--- | :--- |
| Free shelter active listings | **`2`** (`PlanConfig.freeShelterLimit`) | `lib/core/config/plan_config.dart` |
| Owner active listings | **`5`** (`PlanConfig.ownerLimit`) | `lib/core/config/plan_config.dart` |
| Community Plus price | **`1200`** (`1,200 DA` / month, `PlanConfig.priceDa`) | `lib/core/config/plan_config.dart` |
| Max photos per listing | **`3`** (`PlanConfig.maxPhotos`, `PhotoUploadService.maxPhotos`) | `plan_config.dart`, `photo_upload_service.dart` |
| Max payment receipt size | **`200 KB`** (`200 * 1024`, `PlanConfig.maxReceiptBytes`) | `lib/core/config/plan_config.dart` |
| Initial animals sync cap | **`300`** newest docs (`AnimalsSync._initialLimit`) | `lib/features/animals/data/animals_sync.dart` |
| Max full photo size (code check) | **`300 KB`** (`300 * 1024`, `PhotoUploadService.maxFullPhotoBytes`) | `lib/core/services/photo_upload_service.dart` |
| Max thumbnail size | **`30 KB`** (`30 * 1024`, `PhotoUploadService.maxThumbBytes`) | `lib/core/services/photo_upload_service.dart` |
| Thumbnail resize loop | Starts width ≤ 400 px, JPEG quality 60→30 step 10, width × 0.8 until ≤ 30 KB | `lib/core/services/thumbnail_service.dart` |
| Gallery picker compression | `PhotoUploadService.pickCompressedPhoto()`: `maxWidth: 800, imageQuality: 60`; `ImageStorageService.pickFromGallery()`: `maxWidth: 1000, imageQuality: 80` | `photo_upload_service.dart`, `image_storage_service.dart` |
| Max chat message length | **`1000`** characters (`ConversationsRepository.maxMessageLength`) | `conversations_repository.dart` |
| Active listing counting | Excludes `adopted` and `deleted` listings (`MyAnimalsRepository.countMine`). Client/repository enforced only (rules cannot count documents). | `posting_limits.dart`, `my_animals_repository.dart` |
| One pending request per animal | Checked against Firestore `requests` (`requesterId == uid`, `animalId == id`, `status == 'pending'`) before creating. | `requests_repository.dart` |
| Simulated payment | Shelter submits `subscriptions/{id}` with `plan: 'community_plus'`, `method` (`baridimob` \| `ccp` \| `cash`), `reference` (`PN-<year>-<6-char-uid>`), optional `receipt` Blob, `status: 'pending'`. Admin approves in console. `hasPlus` is computed live by `SubscriptionSync` + `SubscriptionInfo.from` (`status == 'active'` and `planUntil > now`). | `subscription_request_screen.dart`, `subscription_info.dart`, `subscription_sync.dart` |
| Email verification policy | Required when `!emailVerified`, domain not in `['petnet.dz']`, and `createdAt >= 2026-12-28T21:00:00Z` (`kEmailVerificationRequiredFrom`). | `verification_policy.dart` |
| Soft delete | `animals`: sets `status = 'deleted'`, updates `updatedAt`, deletes `animal_photos/{id}_{n}`. `requests`: sets `status = 'cancelled'`, updates `updatedAt`. Client hard delete is blocked in `firestore.rules` (`allow delete: if false`). | `listing_cloud.dart`, `account_data_service.dart`, `firestore.rules` |

> **Check:** `PhotoUploadService.maxFullPhotoBytes` is `300 * 1024` (300 KB) in code, while `CloudPaths` comments and the final plan PDF state **150 KB** (and `PostAnimalScreen` calls `ImageStorageService.pickFromGallery()` with `maxWidth: 1000, imageQuality: 80` instead of `PhotoUploadService.pickCompressedPhoto()`). Confirm whether the 300 KB cap is intentional before release.

---

## 7. Admin Steps in the Firebase Console

> **Check:** Record which shared team Google account owns the Firebase Console (Decision D6). Do not put passwords in this README.

### Approve or Reject a Subscription

1. Open **Firestore Database → `subscriptions`**.
2. Locate the shelter's document (`subscriptions/{id}`) by `uid`, `reference` (`PN-<year>-<UID6>`), or `createdAt`. Inspect the optional `receipt` Blob if present.
3. To **approve**, edit in the same save:
   - Set `status` (string) to `"active"`.
   - Add/set `planUntil` (Firestore **Timestamp**) to the expiry date (e.g., approval date + 30 days).
4. To **reject**, set `status` (string) to `"rejected"`.
5. `SubscriptionSync` detects the change live without an app restart, sets `hasPlus = true` until `planUntil` (re-checked on a timer and on app resume), and writes a one-time notification doc `users/{uid}/notifications/plan_{id}_{planUntilMs}`.

### Verify a Shelter

1. Open **Firestore Database → `users`**.
2. Find the shelter's public document (`users/{uid}`, where `role == "shelter"`).
3. Add/set `verified` (boolean) to `true` (clients are blocked by `firestore.rules` from setting or editing `verified`).

### Read a Report

1. Open **Firestore Database → `reports`**.
2. Inspect documents (`reports/{id}`) containing `reporterId`, `animalId`, `reason`, `details`, and `createdAt`. Client reads/updates/deletes are blocked by `firestore.rules`.

### What `AccountDataService.deleteMyData()` Deletes and Leaves Behind

Confirmed from `lib/features/profile/data/repositories/account_data_service.dart`:

- **Deletes / soft-deletes:**
  - Soft-deletes owned `animals` (`status = 'deleted'`, `updatedAt = serverTimestamp`).
  - Deletes owned `animal_photos`.
  - Marks sent and received `requests` as `status = 'cancelled'`, `updatedAt = serverTimestamp`.
  - Deletes `users/{uid}/saved/*` and `users/{uid}/notifications/*`.
  - Deletes `users/{uid}/private/account`, then `users/{uid}`.
  - Deletes local SQLite `animals` (`owner_id = uid`) and `users` (`id = uid`), then clears the 5 personal tables via `SyncController.stop(clear: true)`.
- **Leaves behind in Firestore:**
  - **`conversations/{id}` and `conversations/{id}/messages/{mid}`** (not touched; `firestore.rules` has no `delete` rule).
  - **`subscriptions/{id}`** (not touched; `firestore.rules` blocks client deletes).
  - **`reports/{id}`** (not touched; `firestore.rules` blocks client reads and deletes).
  - Soft-deleted `animals` (`status == 'deleted'`) and cancelled `requests` (`status == 'cancelled'`) remain until manually purged by an admin (plan suggests purging records older than 30 days).

---

## 8. Firestore Schema

All collection and field names come from `lib/core/constants/cloud_paths.dart`, the repository code that writes each document, and `firestore.rules`. Every rule requires `request.auth != null` (`isSignedIn()`).

| Collection / Subcollection | Doc ID | Fields (Name: Type) | Read (`firestore.rules`) | Write (`firestore.rules`) |
| :--- | :--- | :--- | :--- | :--- |
| `users` | `{uid}` | `name`: string, `role`: string (`adopter` \| `owner` \| `shelter`), `wilaya`: string, `orgName`: string (opt), `about`: string (opt), `avatar`: Blob (opt, thumb ≤ 30 KB), `contactPhone`: string (opt, non-adopter), `verified`: bool (**admin only**), `createdAt`: Timestamp | Any signed-in user | Create: owner, valid `role`, no `verified`. Update: owner, only `['name','wilaya','orgName','about','avatar','contactPhone']`. Delete: owner. |
| `users/{uid}/private` | `account` | `email`: string, `phone`: string (opt), `fcmToken`: string (opt), `createdAt`: Timestamp, `updatedAt`: Timestamp | Owner only (`uid`) | Owner only (`uid`) |
| `users/{uid}/saved` | `{animalId}` | `savedAt`: Timestamp | Owner only (`uid`) | Owner only (`uid`) |
| `users/{uid}/notifications` | `{nid}` or `plan_{subId}_{untilMs}` | `kind`: string (`request` \| `answer` \| `message` \| `listing` \| `adopted` \| `plan`), `title`: string, `body`: string, `animalId`: string \| null, `conversationId`: string \| null, `read`: bool, `createdAt`: Timestamp | Owner only (`uid`) | Create: any signed-in user. Update/Delete: owner only (`uid`). |
| `animals` | `{id}` (e.g. `posted_<ms>`, `seed_<n>`) | `name`, `species`, `breed`, `sex`, `size`, `ageLabel`, `status` (`available` \| `pending` \| `adopted` \| `deleted`), `isUrgent`: bool, `condition`: string \| null, `shelterName`, `ownerName`: string \| null, `ownerId`: string, `wilaya`: string \| null, `location`: string, `health`, `temperament`, `story`: string, `photoCount`: int, `thumb`: Blob \| null (≤ 30 KB), `createdAt`: Timestamp, `updatedAt`: Timestamp | Any signed-in user | Create: signed-in with `ownerId == uid` and allowed `status`. Update: owner only (`ownerId` unchanged, allowed `status`). Delete: **denied** (soft delete only). |
| `animal_photos` | `{animalId}_{n}` (`n` = 0..2) | `animalId`: string, `ownerId`: string, `index`: int, `data`: Blob (code cap 300 KB) | Any signed-in user | Create/Delete: `ownerId == uid`. Update: **denied**. |
| `requests` | `{id}` (auto) | `animalId`, `animalName`, `ownerId`, `ownerName`, `requesterId`, `requesterName`, `type` (`Adoption` \| `Foster`), `message`: string, `status` (`pending` \| `accepted` \| `declined` \| `cancelled`), `createdAt`: Timestamp, `updatedAt`: Timestamp | `requesterId == uid` OR `ownerId == uid` | Create: `requesterId == uid` and `status == 'pending'`. Update: `ownerId` or `requesterId`, only `['status','updatedAt']`. Delete: **denied** (soft delete). |
| `conversations` | `{uidA}_{uidB}` (sorted) | `participants`: array\<string\> (size 2), `names`: map\<uid, string\>, `lastMessage`: string, `lastAt`: Timestamp, `unread`: map\<uid, int\> | `get`: participant (or `uid` in `id.split('_')` when doc doesn't exist yet). `list`: participant. | Create: participant, size 2. Update: participant, only `['unread','lastMessage','lastAt']`. Delete: not allowed. |
| `conversations/{id}/messages` | `{mid}` (auto) | `senderId`: string, `text`: string (≤ 1000 chars), `createdAt`: Timestamp | Participant in parent conversation | Create: participant (`getAfter`) AND `senderId == uid`. Update/Delete: not allowed. |
| `subscriptions` | `{id}` (auto) | `uid`: string, `plan`: string (`community_plus`), `method`: string (`baridimob` \| `ccp` \| `cash`), `reference`: string, `receipt`: Blob (opt, ≤ 200 KB), `status`: string (`pending` \| `active` \| `rejected`), `planUntil`: Timestamp (set by admin), `createdAt`: Timestamp | Owner (`resource.data.uid == uid`) | Create: `uid == auth.uid` and `status == 'pending'`. Update/Delete: **denied** (admin only in console). |
| `reports` | `{id}` (auto) | `reporterId`: string, `animalId`: string, `reason`: string, `details`: string, `createdAt`: Timestamp | **Denied** (admin console only) | Create: `reporterId == uid`. Update/Delete: **denied**. |
| `organizations` | `{id}` | `name`: string, `type`: string (`vet` \| `pet_store`), `wilaya`: string, `phone`: string, `verified`: bool | Any signed-in user | **Denied** (admin / console only) |

---

## 9. Local SQLite Tables and Sync Listeners

Database file: `petnet.db`, schema version **`3`** (`lib/core/database/db_helper.dart`). Clean installs build v1 tables, run migrations v2 and v3, and execute `_seed(db)` (which currently inserts `kSeedUsers`, `kSeedRequests`, `kSeedConversations`, `kSeedMessages`, `kSeedNotifications`, and `kSeedSettings`; `kSeedAnimals` and `kSeedSavedAnimals` are empty).

| SQLite Table | Sync Listener / Writer | Cleared on Sign-out / Account Switch? |
| :--- | :--- | :--- |
| `users` | `ProfileSync` (`users/{uid}` + `private/account`) & `AuthRepository` | No (row deleted on `deleteMyData`) |
| `animals` | `AnimalsSync` (initial 300 newest, then incremental by `updatedAt`) & `AnimalsRepository` / `MyAnimalsRepository` / `ListingCloud` | No (kept offline) |
| `saved_animals` | `SavedSync` (`users/{uid}/saved`) & `SavedRepository` | **Yes** |
| `requests` | `RequestsSync` (2 merged listeners: `ownerId` and `requesterId`) & `RequestsRepository` | **Yes** |
| `conversations` | `MessagesSync` (`conversations` where `participants` array-contains `uid`) | **Yes** |
| `messages` | `MessagesSync` (per-conversation `messages` listener ordered by `createdAt`) | **Yes** |
| `notifications` | `NotificationsSync` (`users/{uid}/notifications`, newest 50) & `NotificationService.saveMessage` | **Yes** |
| `organizations` | `DirectorySync` (2 listeners: `users` where `role == 'shelter'` + `organizations`) | No (kept offline) |
| `sync_state` | `SyncStateStore` (stores `animals_last_sync` cursor) | No |
| `settings` | `SettingsRepository` (`language`, `push`, `previews`, `has_plus`, `current_user_id`), `SyncController` (`sync_uid`), `NotificationsSync` (`notif_last_<uid>`) | Only `sync_uid` is deleted |

*Note:* `SubscriptionSync` does **not** write to SQLite. It listens to `subscriptions` where `uid == currentUid`, computes `SubscriptionInfo` (`hasPlus`, `planUntil`, `status`) in memory, and relies on Firestore's built-in offline cache.

---

## 10. Localisation

Configuration (`l10n.yaml`): `arb-dir: lib/l10n`, `template-arb-file: app_en.arb`, `output-localization-file: app_localizations.dart`.

Three ARB files (currently **620 keys each**, Arabic renders RTL):
- `lib/l10n/app_en.arb`
- `lib/l10n/app_fr.arb`
- `lib/l10n/app_ar.arb`

### Adding a New Key

1. Add the same key (and identical `{placeholders}` / ICU plural structure) to `app_en.arb`, `app_fr.arb`, and `app_ar.arb`.
2. Regenerate the Dart localization classes:
   ```bash
   flutter gen-l10n
   ```
3. Run the parity test before merging:
   ```bash
   flutter test test/l10n_keys_test.dart
   ```

*(Translation review tracking lives in [`docs/translation_review.md`](docs/translation_review.md).)*

---

## 11. Tests

Run all automated tests with:

```bash
flutter test
```

| Test File | What It Protects |
| :--- | :--- |
| `test/age_conversion_test.dart` | Canonical age round-trip, Arabic/Persian digits, validation, localized `animalAgeText` rendering, and `SearchFilters` age matching |
| `test/age_utils_test.dart` | `parseAnimalAge` (EN/FR/AR), `formatCanonicalAge`, input validation, and locale-independent age filtering |
| `test/animals_sort_search_test.dart` | `withComputedDistance`, nearest/farthest/name sorting with unknown distances last, and `SearchFilters.matches` |
| `test/animal_cloud_map_test.dart` | `Animal.toCloudMap` / `fromCloudMap` round-trip, all `AnimalStatus` values, defaults, `Blob`/byte thumbs, and timestamps |
| `test/animal_sync_rules_test.dart` | `decideAnimalSyncAction` (ignore removed, skip pending timestamps, delete on soft-delete, upsert active statuses) |
| `test/auth_cubit_test.dart` | `AuthCubit` states for initial load, `restoreSession`, `signIn` success/fail, `signUp` verification flow, and `signOut` |
| `test/auth_validators_test.dart` | Email, password (sign-in vs sign-up min 8), name (min 3), wilaya, role validators, and fallback error messages |
| `test/conversation_id_test.dart` | `ConversationsRepository.conversationId` symmetry, sorting, and uniqueness |
| `test/distance_test.dart` | `kWilayaCoordinates` coverage for all 58 wilayas, `distanceBetweenWilayas`, and `wilayaFromLocation` |
| `test/l10n_keys_test.dart` | Parity across `app_en.arb`, `app_fr.arb`, and `app_ar.arb` (matching keys, placeholders, ICU structures) |
| `test/messages_mapping_test.dart` | `conversationRowFromCloud`, `messageRowFromCloud`, `timeLabel`, `peerUidOf`, and `previewText` |
| `test/message_ordering_test.dart` | `compareConversationThreads` (`lastAt` desc, nulls last) and `compareChatMessages` (`createdAt` asc, nulls last) |
| `test/request_form_rules_test.dart` | `requestBlockReasonForAnimal` / `canSendRequestForAnimal` (missing owner, own animal, adopted, deleted) |
| `test/saved_diff_test.dart` | `computeSavedDiff` (server adds/removes vs never removing when `fromCache` is `true`) |
| `test/verification_policy_test.dart` | `emailVerificationRequired` (already verified, exempt `@petnet.dz`, cutoff before/at/after, null creationTime) |
| `test/widget_test.dart` | Smoke tests for Splash, Sign In validation, Create Account → Home, Search/sort/nav bar, and Animal Details |

> **Check:** Member B's planned unit tests (B14: profile validation, request status transitions, owner/shelter limits, plan expiry, notification mapping) are not present in `test/` yet.

---

## 12. Release Build

1. **Generate the release keystore once** (never commit it to Git; keep **two backups** and store the passwords safely):
   ```bash
   keytool -genkey -v -keystore petnet.jks -keyalg RSA -keysize 2048 -validity 10000 -alias petnet
   ```
2. **Create `android/key.properties`** (never commit it) pointing to `petnet.jks` with `storePassword`, `keyPassword`, `keyAlias=petnet`, and `storeFile`.
   > **Check:** `android/key.properties` does not exist yet in the repository, and `android/app/build.gradle.kts` currently sets `signingConfig = signingConfigs.getByName("debug")` in `buildTypes.release`. (`android/.gitignore` already ignores `key.properties`, `**/*.keystore`, and `**/*.jks`.) Complete the release signing config before distributing the APK.
3. **Bump the version** in `pubspec.yaml`: `version: 1.0.0+N` (currently `1.0.0+1`); increment `N` on every build handed out.
4. **Keep shrinking off** unless the full end-to-end scenario passes with it on (`isMinifyEnabled = false`, `isShrinkResources = false` in `android/app/build.gradle.kts`).
5. **Build the release APK:**
   ```bash
   flutter build apk --release
   ```
   Output: `build/app/outputs/flutter-apk/app-release.apk`.

---

## 13. Known Limits

- **Simulated payment:** No payment gateway is integrated; shelters submit a transfer reference and optional receipt photo (≤ 200 KB), and an admin approves the document manually in Firestore.
- **No push when the app is fully closed (for in-app events):** `NotificationService` (`lib/core/services/notification_service.dart`) requests permission, initializes `flutter_local_notifications` with channel `petnet_default`, saves the FCM token to `users/{uid}/private/account`, subscribes to topic `petnet_all` (controlled by the `push` setting), and handles `onMessage`, `onMessageOpenedApp`, `getInitialMessage`, and `firebaseMessagingBackgroundHandler` for **FCM messages** sent to the token or topic. However, PetNet's **per-user event notifications** (`request`, `answer`, `message`, `listing`, `adopted`, `plan`) only write a document to `users/{uid}/notifications/{nid}` — no Cloud Function sends an FCM push on Spark. `NotificationsSync` listens via Firestore snapshots (newest 50) and calls `NotificationService.instance.showLocal(...)` while the app process is alive; if the app is fully closed, up to the 3 newest unread events appear at the next launch.
- **300-animal initial sync cap:** First sync without a stored cursor loads the 300 most recently updated `animals` documents (`AnimalsSync._initialLimit = 300`).
- **Straight-line distances:** `distanceBetweenWilayas` computes great-circle (haversine) distances between the capitals of Algeria's 58 wilayas (`kWilayaCoordinates`), not GPS road distances.
- **Android only:** `lib/firebase_options.dart` only configures Android (throws `UnsupportedError` on other platforms) and `flutter_launcher_icons` sets `ios: false`.
- **Client-enforced posting limits:** Firestore rules cannot count documents, so the 5-owner / 2-free-shelter limits are enforced in the app and `MyAnimalsRepository`.
- **Data left after `deleteMyData()`:** `conversations`, `messages`, `subscriptions`, `reports`, and soft-deleted `animals` / cancelled `requests` remain in Firestore (see [Section 7](#7-admin-steps-in-the-firebase-console)).
- **Placeholder contact email:** `lib/core/config/app_contact.dart` still uses `petnet.team@example.com` and must be updated to the team's real address before release.
- **Hard-coded notification & date text:** Cloud notification titles/bodies written by `PostAnimalScreen`, `ListingCloud`, `RequestsRepository`, and `SubscriptionSync` are English, and `RequestsSync` writes `'Today'` in English for today's date.
- **Help screen version label:** `HelpScreen` displays static text `'1.0 (MVP)'` rather than reading `pubspec.yaml`.
- **Fresh-install SQLite seed:** `DbHelper._onCreate` still seeds Sprint 1 sample rows for `u_demo`, `requests`, `conversations`, `messages`, and `notifications` until sign-in triggers `SyncController` session reset.
- **Release config & Firebase mismatch:** See `Check:` notes in Sections 4 and 12 (`petnet-app-dz` vs `petnet-app-29089`, missing `firestore.indexes.json`, debug signing in `buildTypes.release`, and 300 KB vs 150 KB photo limit).

---

## 14. Team and Course

- **Team:** Atek Aya (Member A / Leader) & Zaboubi Abderrahmane (Member B)
- **Course schedule (from final plan):** Final submission **8 January 2027**; final demo in **week 15 (Lecture 9)**.
- > **Check:** Confirm the official course code and university/instructor details to add here if required by the submission rubric.
