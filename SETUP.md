# MUST StarTrack - Setup Guide

## Overview

MUST StarTrack is an offline-first Flutter application for student opportunity matching, built with:
- **Flutter** (cross-platform: iOS, Android, Web)
- **Firebase** (Auth, Firestore, Cloud Functions, FCM)
- **Hive** (local storage)
- **Clean Architecture** with Repository Pattern

## Prerequisites

1. Flutter SDK 3.0+
2. Node.js 18+ (for Cloud Functions)
3. Firebase CLI
4. Android Studio / Xcode (for mobile builds)

## Project Structure

```
app/
├── lib/
│   ├── core/                    # Core utilities
│   │   ├── constants/           # App constants
│   │   ├── errors/              # Failures & exceptions
│   │   ├── network/             # Network connectivity
│   │   ├── theme/               # App theme
│   │   └── utils/               # Utilities
│   ├── data/                    # Data layer
│   │   ├── datasources/         # Local & remote data sources
│   │   ├── models/              # Hive models
│   │   └── repositories/        # Repository implementations
│   ├── domain/                  # Domain layer
│   │   ├── entities/            # Business entities
│   │   └── repositories/        # Repository interfaces
│   ├── presentation/             # Presentation layer
│   │   ├── bloc/               # BLoC state management
│   │   ├── screens/            # UI screens
│   │   └── widgets/            # Reusable widgets
│   ├── injection.dart           # Dependency injection
│   └── main.dart               # App entry point
└── functions/                   # Firebase Cloud Functions
```

## Step 1: Clone and Install Dependencies

```bash
cd app
flutter pub get
```

## Step 2: Firebase Configuration

### Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project
3. Enable Authentication (Email/Password)
4. Enable Cloud Firestore
5. Enable Cloud Messaging

### Configure Firebase Files

Create `android/app/google-services.json` and `ios/Runner/GoogleService-Info.plist` from Firebase Console.

### Update firebase_service.dart

Edit `lib/core/firebase_service.dart` with your Firebase config:

```dart
Map<String, dynamic> _parseFirebaseConfig(String configJson) {
  return {
    'apiKey': 'YOUR_API_KEY',
    'appId': 'YOUR_APP_ID',
    'messagingSenderId': 'YOUR_SENDER_ID',
    'projectId': 'YOUR_PROJECT_ID',
    'authDomain': 'YOUR_PROJECT.firebaseapp.com',
    'storageBucket': 'YOUR_PROJECT.appspot.com',
    'databaseURL': 'https://YOUR_PROJECT.firebaseio.com',
  };
}
```

## Step 3: Firestore Security Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /profiles/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /skills/{skillId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == resource.data.userId;
    }
    
    match /opportunities/{opportunityId} {
      allow read: if request.auth != null && resource.data.status == 'open';
      allow write: if request.auth != null && request.auth.token.role == 'employer' || request.auth.token.role == 'admin';
    }
    
    match /applications/{applicationId} {
      allow read: if request.auth != null && (request.auth.uid == resource.data.studentId || request.auth.uid == resource.data.employerId);
      allow create: if request.auth != null;
      allow update: if request.auth != null;
    }
  }
}
```

## Step 4: Deploy Cloud Functions

```bash
cd functions
npm install
firebase deploy --only functions
```

## Step 5: Gemini API Setup

1. Go to Google Cloud Console
2. Enable Vertex AI API
3. Create service account with Vertex AI User role
4. Download JSON key file
5. Set environment variable or use in Cloud Functions

## Running the App

### Development
```bash
flutter run
```

### Build APK
```bash
flutter build apk --release
```

### Build Web
```bash
flutter build web
```

## Offline-First Architecture

The app uses Hive for local storage and a sync queue:

1. **When Online**: Data syncs directly to Firestore
2. **When Offline**: Data is stored in Hive and queued for sync
3. **On Reconnect**: SyncService automatically processes the queue

### Sync Flow
1. User performs action (create/update/delete)
2. Data is saved to Hive immediately (optimistic)
3. Action is queued in sync_queue box
4. If online, SyncService processes immediately
5. If offline, waits for connectivity
6. On success, removes from queue
7. On failure, increments retry count (max 3)

## Key Features

### Authentication
- Email/password signup and login
- Role-based access (student, employer, admin)
- Password reset functionality

### Student Profile & Skills
- Create/edit profile with education info
- Add skills with proficiency levels
- Track certifications and interests

### Opportunity Matching
- AI-powered matching via Gemini API
- Filter by type (internship, job, remote)
- Application tracking

### Admin Features
- User management
- Opportunity moderation
- Analytics dashboard (future)

## Environment Variables

Create `.env` file in `app/`:
```
GEMINI_API_KEY=your_gemini_api_key
```

## Troubleshooting

### Common Issues

1. **Firebase initialization fails**: Check google-services.json is in correct location
2. **Build errors**: Run `flutter clean` then `flutter pub get`
3. **Cloud Functions deploy fails**: Ensure Node.js 18+ and firebase-tools installed

### Logs

```bash
# View Firebase logs
firebase functions:log

# View app logs
flutter logs
```

## Deployment

### Android
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
firebase hosting:channel:deploy staging
```

## License

MIT License - See LICENSE file for details
