# Assignment 2 — Styling, Input and Forms

- **Course:** Mobile Application Development
- **Student Name:** Saeed abdullh Al-Sleam
- **Student ID:** 445100116
- **Framework:** Flutter (Material 3) & Dart (Null Safety)

---

## Overview

This project builds directly on the Assignment 1 screens (`ProfileScreen` and `CatalogScreen`) by introducing a complete Material 3 Light/Dark theming system with a custom font, and adding an interactive `RegistrationScreen` with form validation, dialogs, snackbars, and gesture interactions.

### Key Features Implemented

#### Part 1: Theming & Restyling A1 Screens
- **Material 3 Light & Dark Themes:** Defined in `lib/theme/app_theme.dart` using `ColorScheme.fromSeed` with `ThemeMode.system` as the default mode.
- **Manual Theme Toggle:** A reusable `ThemeToggleButton` in every screen's `AppBar` allows instant switching between Light and Dark modes.
- **Custom Font (`Poppins`):** Declared locally in `pubspec.yaml` (`assets/fonts/`) and applied globally through `ThemeData.textTheme` without repeating `fontFamily` on individual `Text` widgets.
- **Zero Hard-Coded Screen Colors:** Both A1 screens (`ProfileScreen` and `CatalogScreen`) and the new `RegistrationScreen` use exclusively `Theme.of(context).colorScheme` and `Theme.of(context).textTheme`.

#### Part 2: Registration Form & Gestures
- **Validated Form (`GlobalKey<FormState>`):**
  - **Full Name:** Required, minimum 3 characters.
  - **Email Address:** Uses `TextInputType.emailAddress` and RegExp pattern validation.
  - **Password:** Obscured by default (`obscureText`), minimum 8 characters, with a show/hide visibility toggle.
  - **Phone Number:** Digits-only input enforced via `FilteringTextInputFormatter.digitsOnly`.
  - **Academic Major:** Required `DropdownButtonFormField`.
  - **Flutter Experience Level:** `Slider` with 4 divisions (`1 - Beginner` to `5 - Expert`) and live labels.
  - **Terms & Conditions:** `CheckboxListTile` wrapped inside a `FormField<bool>` requiring acceptance.
- **Form Lifecycle & Feedback:**
  - Validates on `Submit` and activates `AutovalidateMode.onUserInteraction` after the first failed attempt.
  - Calls `save()` on success, displays a `SnackBar` via `ScaffoldMessenger`, and opens an `AlertDialog` summarizing all submitted values.
  - `Reset` button clears all controllers, selections, slider, checkbox, and validation states.
- **Modern Material 3 Buttons:** Uses `FilledButton`, `OutlinedButton`, and `TextButton` styled via `styleFrom` and theme definitions (no deprecated properties).
- **Gesture Interactions:**
  - `Dismissible` for swipe-to-delete on submitted registration cards (with `Undo` support).
  - `GestureDetector` (`onLongPress`) on submitted cards to reopen the full summary dialog.

---

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── catalog_item.dart
│   └── registration_entry.dart
├── screens/
│   ├── catalog_screen.dart
│   ├── profile_screen.dart
│   └── registration_screen.dart
├── theme/
│   └── app_theme.dart
└── widgets/
    └── theme_toggle_button.dart
```

---

## How to Run & Verify

```bash
flutter pub get
dart analyze
flutter analyze
flutter test
flutter run -d chrome
```

---

## Screenshots

### 1. Light Theme (Themed A1 Profile Screen)
![Light Theme Profile](screenshots/light_theme_profile.png)

### 2. Dark Theme (Themed A1 Profile & Catalog Screens)
![Dark Theme Profile](screenshots/dark_theme_profile.png)
![Dark Theme Catalog](screenshots/dark_theme_catalog.png)

### 3. Registration Form — Validation Errors
![Registration Validation Errors](screenshots/registration_validation_errors.png)

### 4. Registration Form — Submission Summary Dialog
![Registration Summary Dialog](screenshots/registration_success_dialog.png)