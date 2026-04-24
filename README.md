# Flutter Tasks CRUD App

A beautiful, production-ready Flutter task management application built with a modern dark-mode glassmorphism UI. This project demonstrates best practices in Flutter app development, including MVVM architecture, robust state management, and real-time backend integration.

## Features

- **MVVM Architecture**: Clean separation of concerns using Models, Views, and ViewModels.
- **State Management**: Powered by Riverpod (`flutter_riverpod`) for reactive and predictable state updates.
- **Real-time Backend**: Integrated with Firebase Cloud Firestore for real-time task synchronization.
- **Modern UI/UX**:
  - Stunning 3-stop gradient backgrounds (navy/purple/gunmetal).
  - Glassmorphic task cards with translucent fills and subtle glows.
  - Smooth micro-animations (e.g., AnimatedSwitcher for checkmarks).
  - Fully responsive and intuitive bottom sheet forms for creating and editing tasks.
- **CRUD Operations**: Complete Create, Read, Update, and Delete functionality for tasks.

## Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: Riverpod 3.x
- **Backend / Database**: Firebase Core & Cloud Firestore
- **Architecture**: MVVM (Model-View-ViewModel)

## Project Structure

```
lib/
├── models/
│   └── task_model.dart         # Data classes
├── services/
│   └── task_service.dart       # Firebase database interaction layer
├── view_models/
│   └── task_view_model.dart    # Business logic and Riverpod providers
├── views/
│   └── task_list_view.dart     # UI and presentation layer
├── firebase_options.dart       # Generated Firebase configuration
└── main.dart                   # Application entry point
```

## Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (version ^3.11.0)
- [Dart SDK](https://dart.dev/get-dart)
- A Firebase project with Cloud Firestore enabled

### Setup Instructions

1. **Clone the repository:**
   ```bash
   git clone <your-repo-url>
   cd crud_ops
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase:**
   Ensure your `google-services.json` (Android) or `GoogleService-Info.plist` (iOS) files are placed in their respective directories if you haven't used FlutterFire CLI.
   Alternatively, you can run the FlutterFire CLI to re-configure:
   ```bash
   flutterfire configure
   ```

4. **Run the app:**
   ```bash
   flutter run
   ```

## Design System

This app follows a strictly defined "Dark-Mode Glassmorphism" UI Style Guide:
- **Primary Accent**: Medium Slate Blue (`#7B68EE`)
- **Background Gradient**: `#0F0C29` -> `#302B63` -> `#24243E`
- **Cards**: Translucent white (`alpha: 0.07`) with custom blur and shadows.
- **Success Color**: Green (`#4ADE80`)
- **Error Color**: Salmon (`#FCA5A5`)

## License

This project is licensed under the MIT License.
