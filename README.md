# Cyberino — Smart Campus App

**Cyberino** is a cross-platform Smart Campus application built with **Flutter** for the **Mobile Computing (Fall 2026)** final project at the **Faculty of Computers & Data Science, Alexandria University**. It brings together live campus announcements, offline-first class schedule management, real-time campus weather, and secure cloud-backed student profiles in one accessible portal.

---

## Key Features

### 1. Responsive UI & Multi-Screen Navigation
- **6 Screens:** Login, Register, Home (Announcements), Schedule, Campus Info, and Profile.
- **Navigation:** Bottom Navigation Bar for core workspace tabs and Named Routes (`/login`, `/register`, `/main`) for clean authentication transitions.
- **Accessibility & Theming:** Full **Light** and **Dark** theme support with high-contrast typography and flexible layouts (`SingleChildScrollView`, `Flexible`, `Wrap`) verified under **Very Large** device/browser font sizes with zero overflow.

### 2. Firebase Authentication
- Email and password registration, login, and logout.
- **Persistent Sessions:** Automatically restores the active user session across app restarts via `FirebaseAuth.instance.authStateChanges().first`.
- **Error Handling:** Maps Firebase Auth exceptions (`invalid-credential`, `email-already-in-use`, `weak-password`, `network-request-failed`) into clear in-app error banners.

### 3. Cloud Firestore (User Profile)
- Automatically creates a `users/{uid}` document upon registration storing `name`, `email`, `photoUrl`, and `createdAt`.
- Profile screen allows viewing and updating the student's display name and profile image URL (with URL format validation).
- **Automatic Fallback:** Renders the user's uppercase initials inside the avatar whenever `photoUrl` is empty or fails to load.

### 4. Firebase Realtime Database (Live Announcements)
- Streams campus announcements (`title`, `body`, `timestamp`) in real time using `StreamBuilder` and `onValue` listeners without manual refreshing.
- Supports creating, editing, and deleting announcements directly inside the app.
- Secured with Firebase Realtime Database rules requiring an authenticated session (`auth != null`).

### 5. Offline Schedule & Persistent Settings (Hive & SharedPreferences)
- **Hive Local Database:** Stores class entries (`course`, `day`, `time`, `room`) locally per user (`uid`), supporting full offline CRUD operations and day-based filtering (`All`, `Sat`–`Thu`) in Airplane Mode.
- **SharedPreferences:** Persists the user's `darkMode` preference locally and restores it before the first frame on app launch.

### 6. External REST API (Live Campus Weather)
- Fetches real-time weather data for Alexandria Campus from the **Open-Meteo REST API** using the `http` package.
- Parses JSON responses into a typed `WeatherInfo` Dart model class.
- Displays a loading spinner while fetching and a clear offline error card with a **Retry** button when disconnected.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Framework** | Flutter (Dart SDK `^3.13.5`) |
| **Authentication** | Firebase Authentication |
| **Cloud Profile Storage** | Cloud Firestore |
| **Live Announcements** | Firebase Realtime Database |
| **Offline Schedule Storage** | Hive & `hive_flutter` |
| **App Preferences** | `shared_preferences` |
| **Networking & Weather API** | `http` + Open-Meteo Public REST API |

---

## Project Structure

```text
cyberino/
├── lib/
│   ├── models/
│   │   ├── announcement.dart          # Data model for campus announcements
│   │   └── weather_info.dart          # JSON model for Open-Meteo API
│   ├── screens/
│   │   ├── campus_info_screen.dart    # Live weather & university info
│   │   ├── home_screen.dart           # Real-time announcements feed + CRUD
│   │   ├── login_screen.dart          # Email/password login screen
│   │   ├── main_screen.dart           # Bottom navigation shell
│   │   ├── profile_screen.dart        # Firestore profile, theme toggle & logout
│   │   ├── register_screen.dart       # Account registration & Firestore setup
│   │   └── schedule_screen.dart       # Offline Hive class schedule manager
│   ├── services/
│   │   └── announcement_service.dart  # Realtime Database CRUD & streams
│   ├── theme/
│   │   └── app_theme.dart             # Light & Dark Material themes
│   ├── firebase_options.dart          # Firebase platform configuration
│   └── main.dart                      # App entry point (Firebase, Hive, Prefs)
├── database.rules.json                # Realtime Database security rules
├── pubspec.yaml                       # Project dependencies
└── README.md                          # Project documentation
```

---

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`^3.13.5`)
- Dart SDK
- Chrome (for Web) or Android Studio / Emulator (for Android)

### Installation & Running
1. **Clone the repository:**
   ```bash
   git clone https://github.com/ahmedsaad1362005/cyberino-smart-campus.git
   cd cyberino
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run on Web (Chrome):**
   ```bash
   flutter run -d chrome
   ```
4. **Run on Android (Optional):**
   Configure Firebase for Android first, then run:
   ```bash
   flutterfire configure --project=mobile-project-733a4
   flutter run
   ```

---

## Team Members

| # | Student Name | Student ID |
| :-: | :--- | :--- |
| 1 | Ahmed Saad Mahmoud | `23010029` |
| 2 | Mohamed Ahmed Hassan | `23011676` |
| 3 | Abdelrahman Hesham Omar | `23010043` |
| 4 | Ali Saeed Ali | `23011675` |
| 5 | Ali Ahmed Ali | `23012055` |
| 6 | Abdelrahman Mohamed Youssef | `23010041` |

---

*Faculty of Computers & Data Science — Alexandria University • Fall 2026*