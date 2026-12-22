



<div align="center">
  <img src="assets/images/logo.png" alt="NutriMind AI Logo" width="110" />
  <h1>NutriMind AI</h1>
  <p>
    <strong>An AI-powered nutrition &amp; wellness companion built with Flutter, Clean Architecture, BLoC/Cubit, Firebase, and Google Gemini.</strong>
  </p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white" alt="Flutter" />
    <img src="https://img.shields.io/badge/Dart-3.12+-0175C2?logo=dart&logoColor=white" alt="Dart" />
    <img src="https://img.shields.io/badge/Architecture-Clean%20Architecture-10B981" alt="Clean Architecture" />
    <img src="https://img.shields.io/badge/State-BLoC%20%2F%20Cubit-4EDEA3" alt="BLoC / Cubit" />
    <img src="https://img.shields.io/badge/Backend-Firebase%20%26%20Firestore-FFCA28?logo=firebase&logoColor=black" alt="Firebase" />
    <img src="https://img.shields.io/badge/AI-Gemini%203.5%20Flash%20Lite-8E75B2?logo=googlegemini&logoColor=white" alt="Gemini AI" />
  </p>
</div>

---

## Overview

**NutriMind AI** helps users track daily calories and macronutrients effortlessly, scan meals with their camera for instant AI-powered nutritional estimates, get personalized guidance from an AI nutrition coach, and stay motivated through real-time multi-user community challenges and weekly streaks.

Designed with a **glassmorphic Wellness-First UI** supporting both **Dark Mode** and **Light Mode**, the codebase follows **Clean Architecture** (`data` / `domain` / `presentation`) with dependency injection (`get_it`), functional error handling (`dartz`), and centralized localization-ready strings.

---

## Key Features

### 1. AI Food Scanner & Structured Meal Logging
- Capture meals directly from the custom camera overlay (`camera`) or pick photos from the gallery (`image_picker`).
- Powered by **Google Gemini (`gemini-3.5-flash-lite`)** with structured JSON `responseSchema` to extract meal name, calories, protein, carbs, fat, and a concise nutritional breakdown.
- **One-Tap Confirm & Log:** Review the AI estimate in-chat and tap **Confirm & Log Meal** to atomically persist it to Cloud Firestore and update daily progress + XP.

### 2. Real-Time Daily Nutrition Tracker
- Live **Today's Progress** ring and macro progress bars (**Protein**, **Carbs**, **Fat**) synced via Cloud Firestore transactions (`users/{uid}/dailyLogs/{YYYY-MM-DD}`).
- **Manual Meal Entry & Deletion:** Add or remove meals anytime with automatic daily total recalculation.
- **Dynamic Macro Insights:** Deterministic **Insight of the Day** card that adapts to your remaining daily calories and macro balance.
- **Global Search & Notifications:** Search across logged meals and community challenges, or view live daily nutrition & challenge reminders from the top bar.

### 3. AI Nutrition Coach & Voice Input
- Conversational AI chat powered by `gemini-3.5-flash-lite` with tailored nutrition coaching instructions and Markdown rendering (`flutter_markdown_plus`).
- **Voice Dictation:** Built-in speech-to-text microphone input (`speech_to_text`) plus quick suggestion chips.

### 4. Multi-User Community Challenges & Gamification
- **My Challenges** & **Community** tabs backed by Cloud Firestore (`challenges/{challengeId}` and `participants/{uid}`).
- Join or leave challenges, track progress bars, and earn **XP & Level-ups** automatically upon completion.
- **Dynamic Weekly Streak:** 7-day tracker (`M`–`S`) reflecting the real current day and days with logged meals.

### 5. Authentication, Profile & Settings
- **Firebase Authentication:** Email/Password, Google Sign-In, Facebook Login, and Microsoft OAuth, plus **Forgot Password** reset dialog and **Change Password** (with re-authentication) in Settings.
- **Editable Profile & Preferences:** Update display name, upload a profile photo, customize daily calorie/macro goals, log body measurements, and set dietary preferences/allergies.
- **Dark & Light Mode:** Persistent `ThemeMode` saved via `SharedPreferences`.

---

## Screenshots & Demo

> **[App Demo]**

https://github.com/user-attachments/assets/a66fce93-80e9-4a06-b782-549a18b0f7e2

| Home (Dark) — Overview | Home (Dark) — Meals & XP | Home (Light Mode) | Community Challenges |
| :---: | :---: | :---: | :---: |
| ![Home Dark 1](docs/screenshots/home_dark_1.png) | ![Home Dark 2](docs/screenshots/home_dark_2.png) | ![Home Light](docs/screenshots/home_light.png) | ![Challenges](docs/screenshots/challenges.png) |

| AI Chat — Nutrition Coach | AI Chat — Meal Scan & Log | Profile — Header & Streak | Profile — Bento & Badges |
| :---: | :---: | :---: | :---: |
| ![AI Chat 1](docs/screenshots/chat_1.png) | ![AI Chat 2](docs/screenshots/chat_2.png) | ![Profile 1](docs/screenshots/profile_1.png) | ![Profile 2](docs/screenshots/profile_2.png) |

---

## Architecture & Project Structure

The project is organized around **Clean Architecture** per feature, decoupling UI (`presentation`), business logic (`domain`), and Firebase/API integrations (`data`):

```text
lib/
├── core/
│   ├── di/                  # get_it service locator (injection_container.dart)
│   ├── error/               # Failure classes (AuthFailure, ServerFailure, CacheFailure)
│   ├── helpers/theme/       # AppColors, AppTheme (Light & Dark), ThemeCubit, Glass widgets
│   ├── localization/        # Centralized AppStrings for future l10n / ARB migration
│   ├── routing/             # GoRouter configuration & AuthSessionCubit redirects
│   └── usecases/            # Base UseCase<Type, Params> & NoParams
├── features/
│   ├── auth/                # Clean Architecture auth (session vs. form cubits)
│   ├── nutrition/           # Daily logs, meal transactions, goals, measurements & preferences
│   ├── challenges/          # Multi-user Firestore community challenges & XP rewards
│   ├── home_nav/            # Shell navigation, Home, AI Chat, Challenges, and Profile UI
│   ├── scanner/             # Camera overlay & meal capture
│   ├── settings/            # Theme toggle, Edit Profile, Change Password & Log Out
│   └── splash/              # Animated splash & session check
├── models/                  # ChatMessage & ScannedMealEstimate JSON parser
├── firebase_options.dart
└── main.dart
```

### Firestore Data Model
- `users/{uid}` — Display name, email, photo, daily targets, body measurements, dietary preferences, `xp`, `level`, and `loggedDates`.
- `users/{uid}/dailyLogs/{YYYY-MM-DD}` — Daily target snapshot and aggregated `totals` (updated atomically via Firestore transactions).
- `users/{uid}/dailyLogs/{YYYY-MM-DD}/meals/{mealId}` — Individual logged meals (`name`, `calories`, `proteinG`, `carbsG`, `fatG`, `source`, `createdAt`).
- `challenges/{challengeId}` & `challenges/{challengeId}/participants/{uid}` — Community challenges, participant counts, and per-user completion progress.

Security rules are defined in [`firestore.rules`](firestore.rules) to ensure users can only read/write their own nutrition records and challenge participation.

---

## Tech Stack

| Category | Packages / Services |
| :--- | :--- |
| **Framework** | Flutter (Material 3), Dart |
| **State Management** | `flutter_bloc` (Cubit), `equatable` |
| **Dependency Injection** | `get_it` |
| **Functional Error Handling** | `dartz` (`Either<Failure, T>`) |
| **Navigation** | `go_router` (`StatefulShellRoute.indexedStack`) |
| **Backend & Auth** | `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in`, `flutter_facebook_auth` |
| **AI & Media** | `google_generative_ai` (`gemini-3.5-flash-lite`), `camera`, `image_picker`, `speech_to_text`, `flutter_markdown_plus` |
| **UI & Persistence** | `google_fonts`, `flutter_animate`, `flutter_svg`, `shared_preferences`, `flutter_dotenv` |

---

## Getting Started

### Prerequisites
- Flutter SDK (`^3.12.2` Dart constraint)
- A Firebase project with **Authentication** (Email/Password + desired OAuth providers) and **Cloud Firestore** enabled
- A Google Gemini API key from [Google AI Studio](https://aistudio.google.com/)

### Setup
1. **Clone the repository:**
   ```bash
   git clone https://github.com/M-Twakl/nutri_mind_ai.git
   cd nutri_mind_ai
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Configure environment variables:**
   Create a `.env` file in the project root:
   ```env
   GEMINI_API_KEY=your_gemini_api_key_here
   ```
   *(Note: `.env` is used for local development; for production releases, route Gemini requests through a backend proxy such as Firebase Cloud Functions.)*
4. **Configure Firebase:**
   Ensure `lib/firebase_options.dart` and `android/app/google-services.json` match your Firebase project, and deploy Firestore rules:
   ```bash
   firebase deploy --only firestore:rules
   ```
5. **Run the app:**
   ```bash
   flutter run
   ```

---

## Testing

Unit and widget tests cover `ThemeCubit`, `AuthSessionCubit`, `AuthFormCubit`, `NutritionCubit`, `ChallengesCubit`, `ScannedMealEstimate` JSON parsing, `LoginFormField`, and `ProgressCard`:

```bash
flutter analyze
flutter test
```

---

## License

This project is open for portfolio and educational review.
