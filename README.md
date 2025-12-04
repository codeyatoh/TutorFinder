# TutorFinder App

TutorFinder is a mobile application built with Flutter that connects students with qualified tutors. It allows users to browse tutors by subject, view detailed profiles, book sessions, and manage their learning schedule.

## 🚀 Tech Stack

- **Framework**: Flutter
- **Language**: Dart
- **Icons**: Lucide Icons
- **Fonts**: Google Fonts (Poppins, Caveat)
- **Date Formatting**: Intl

## 📂 Project Structure

The project follows a standard Flutter directory structure:

```
lib/
├── data/           # Data models and mock data
├── screens/        # Application screens (pages)
├── widgets/        # Reusable UI components
└── main.dart       # App entry point and routing config
```

### Key Directories

- **`lib/screens/`**: Contains all the pages of the application (e.g., Dashboard, Login, TutorProfile).
- **`lib/widgets/`**: Contains shared widgets used across multiple screens (e.g., Button, Input, TutorCard).
- **`lib/data/`**: Contains data classes (`Tutor`, `Session`) and mock data for development.

## 🛠️ Installation & Setup

1.  **Prerequisites**: Ensure you have Flutter installed on your machine.

    - [Flutter Installation Guide](https://docs.flutter.dev/get-started/install)

2.  **Clone the Repository**:

    ```bash
    git clone <repository-url>
    cd tutorfinder
    ```

3.  **Install Dependencies**:

    ```bash
    flutter pub get
    ```

4.  **Run the App**:
    - Connect a device or start an emulator.
    - Run the following command:
    ```bash
    flutter run
    ```

## 📱 Features

- **User Authentication**: Login and Sign Up screens.
- **Dashboard**: Featured tutors and browse by category.
- **Search & Filter**: Find tutors by subject and price range.
- **Tutor Profiles**: Detailed info, ratings, and reviews.
- **Booking System**: Schedule sessions with date and time pickers.
- **Messaging**: Chat interface for communicating with tutors.
- **Student Profile**: Track upcoming and completed sessions.
