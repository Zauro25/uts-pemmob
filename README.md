# Catatanku – A Firebase Notes App

Pixel-focused personal notes application built with Flutter, Firebase Authentication, Cloud Firestore, and dynamic light/dark theme switching.

## Features
- Splash Screen (2s) with app title and icon
- Email & Password Login and Registration (Firebase Auth)
- Forgot Password flow
- Notes list (Firestore real-time stream) with cards
- Create / Edit notes (title + content)
- Dark / Light theme toggle (Provider)

## Color Palette (Hex)
- Primary: `#1E88E5`
- Secondary: `#42A5F5`
- Light Background: `#FFFFFF`
- Dark Background: `#121212`
- Card Light: `#FFFFFF`
- Card Dark: `#1E1E1E`
- Border Gray: `#D9D9D9`
- Text Muted: `#000000` (primary), `#0000008A` (54% opacity), Dark muted `#FFFFFFB3`

## Firestore Data Model
Collection: `notes`
Document Fields:
| Field | Type | Description |
|-------|------|-------------|
| `uid` | string | Owner user UID (auth.uid) |
| `title` | string | Note title |
| `content` | string | Note body text |
| `createdAt` | timestamp | Creation time |
| `updatedAt` | timestamp | Last update time |

Example document (JSON):
```json
{
	"uid": "USER_UID",
	"title": "Belanja",
	"content": "Beli telur, susu, kopi",
	"createdAt": { "__type__": "timestamp" },
	"updatedAt": { "__type__": "timestamp" }
}
```

## Firestore Security Rules (Minimum)
```bash
rules_version = '2';
service cloud.firestore {
	match /databases/{database}/documents {
		match /notes/{noteId} {
			allow create: if request.auth != null && request.auth.uid == request.resource.data.uid;
			allow read, update, delete: if request.auth != null && request.auth.uid == resource.data.uid;
		}
	}
}
```

## Manual Firebase Setup (Android & iOS)
1. Create a Firebase project in Console.
2. Enable: Authentication (Email/Password) & Firestore Database.
3. Android App:
	 - Package name: `com.example.uts` (from `android/app/build.gradle.kts`).
	 - Download `google-services.json` and place it in `android/app/`.
	 - Ensure in `android/app/build.gradle.kts` plugin list contains: `id("com.google.gms.google-services")` (already added).
	 - In `android/build.gradle` (project level) add classpath if missing:
		 ```gradle
		 dependencies {
			 classpath 'com.google.gms:google-services:4.4.2'
		 }
		 ```
4. iOS App:
	 - Register iOS bundle ID (match Xcode target, usually `com.example.uts`).
	 - Download `GoogleService-Info.plist`.
	 - Place file into `ios/Runner/` (same folder as `Info.plist`). In Xcode ensure it is added to Runner target.
5. Web (optional): Add web app, copy config if you later target web.
6. Replace placeholder values inside `lib/firebase_options.dart`:
	 ```dart
	 apiKey: 'YOUR_API_KEY',
	 appId: 'YOUR_APP_ID',
	 messagingSenderId: 'YOUR_SENDER_ID',
	 projectId: 'YOUR_PROJECT_ID',
	 authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
	 storageBucket: 'YOUR_PROJECT_ID.appspot.com',
	 ```
	 (If you prefer automated: run `dart pub global activate flutterfire_cli` then `flutterfire configure`).

## Packages (pubspec.yaml)
```
firebase_core
firebase_auth
cloud_firestore
provider
```

Run dependencies install:
```bash
flutter pub get
```

## Running the App
Android:
```bash
flutter run -d android
```
iOS (macOS with Xcode):
```bash
flutter run -d ios
```
Web (if configured):
```bash
flutter run -d chrome
```

## Authentication Notes
- Registration and login use Firebase Email/Password.
- Password reset requires a valid email entered in the email field.

## Adding / Editing Notes
- Use the "+ Tambah" FAB to create a note.
- Tap an existing card to edit.
- Save button `[ Simpan ]` commits create/update and returns to list.

## Theme Switching
- Open settings via the gear icon on notes list app bar.
- Toggle "Tema Gelap" switch; state is in-memory (extend with persistence if needed).

## Optional Enhancements (Not Implemented Yet)
- Persist theme with `shared_preferences`.
- Add search / ordering options.
- Add rich text editing.

## Troubleshooting
- If Firebase classes unresolved: run `flutter pub get`.
- If Android build fails: ensure the Google services classpath is added to root `android/build.gradle`.
- If Firestore permission errors: re-check rules and that documents contain correct `uid`.

## Minimal Root-Level Android build.gradle (Check)
Ensure inside `android/build.gradle` you have:
```gradle
buildscript {
	dependencies {
		classpath 'com.google.gms:google-services:4.4.2'
	}
}
```

## Summary
After placing config files and updating `firebase_options.dart`, the app should compile and provide all requested screens featuring splash, authentication, notes CRUD, and theme settings with pixel-aligned styling guidelines.

