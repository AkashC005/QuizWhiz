# Quiz App

A cross-platform **Quiz Application** built with **Flutter**. It works on Android, iOS, Web, Windows, Linux, and macOS. The app provides an interactive quiz experience with multiple-choice questions, scoring, and Firebase integration.

## Features
- Cross-platform support (Android, iOS, Web, Desktop)
- Multiple-choice quizzes
- Tracks score and progress
- Firebase integration for data storage
- Clean UI with Flutter Material widgets
- Responsive design for different devices

## Tech Stack
- Framework: Flutter (Dart)
- Backend/Database: Firebase
- State Management: setState / Provider (depending on your implementation)
- Build Tool: Gradle / Xcode / Flutter CLI

## Project Structure
```
quiz_app/
├─ android/        # Android-specific code
├─ ios/            # iOS-specific code
├─ lib/            # Main Flutter source code
│  ├─ main.dart
│  ├─ models/
│  ├─ screens/
│  ├─ widgets/
├─ web/            # Web support
├─ macos/          # macOS support
├─ linux/          # Linux support
├─ windows/        # Windows support
├─ test/           # Unit and widget tests
├─ pubspec.yaml    # Dependencies
└─ firebase.json   # Firebase config (ignored in Git)
```

## Getting Started

### Prerequisites
- Install Flutter SDK
- Install Dart SDK
- Android Studio / VS Code with Flutter plugin
- Firebase project setup (if using Firebase)

### Setup
1. Clone this repository  
   ```bash
   git clone https://github.com/your-username/quiz-app.git
   cd quiz-app
   ```
2. Get Flutter dependencies  
   ```bash
   flutter pub get
   ```
3. Run the app  
   ```bash
   flutter run
   ```

## Firebase Setup
1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Download the `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
3. Place them in the respective platform folders
4. Add your Firebase configuration (`firebase.json`) – this file is ignored in Git

## How to Play
- Start the app
- Select a quiz category
- Answer multiple-choice questions
- View your score at the end

## Build/Release
- Android:  
  ```bash
  flutter build apk --release
  ```
- iOS:  
  ```bash
  flutter build ios --release
  ```
- Web:  
  ```bash
  flutter build web
  ```

