# System Overview

This document provides a high-level overview of the TutorFinder frontend architecture, explaining how the different parts of the system work together.

## 🏗️ Architecture

The application is built using a component-based architecture typical of Flutter apps. It relies on a tree of Widgets to render the UI.

- **Entry Point**: `lib/main.dart` is the root. It sets up the `MaterialApp`, global theme, and the navigation routing table.
- **Navigation**: The app uses named routes (e.g., `/dashboard`, `/tutor/:id`) for navigation. A custom `Navigation` widget wraps main screens to provide a persistent bottom navigation bar.
- **State Management**: The app currently uses local widget state (`setState`) for UI interactivity (like form inputs and tab switching). Data is provided via static mock data files.

## 📂 Folder Breakdown

### 1. `lib/screens/`

These are the full-page views that the user navigates to.

- **`splash_screen.dart`**: The first screen users see. It performs a mock initialization and auto-redirects to Login.
- **`login_signup.dart`**: Handles user onboarding. Toggles between Login and Signup forms.
- **`dashboard.dart`**: The main hub. Displays categories and featured tutors.
- **`tutor_list.dart`**: A search page where users can filter tutors by subject and price.
- **`tutor_profile.dart`**: Displays full details for a specific tutor.
- **`booking_screen.dart`**: The flow for booking a session with a tutor.
- **`student_profile.dart`**: The user's personal area showing their session history.
- **`messages_page.dart`**: A list of conversations and a chat view.

### 2. `lib/widgets/`

These are reusable building blocks used to construct screens.

- **`navigation.dart`**: A scaffold wrapper that adds the top header and bottom navigation bar to the main screens.
- **`tutor_card.dart`**: A complex widget that displays a tutor's summary info (avatar, name, rating, price). Used in Dashboard and TutorList.
- **`button.dart`**: A standard button component with variants (primary/secondary).
- **`input.dart`**: A styled text field for forms and search bars.
- **`category_chip.dart`**: A selectable chip used for filtering subjects.

### 3. `lib/data/`

- **`mock_data.dart`**: Contains the Dart classes (`Tutor`, `Session`, `StudentProfile`) and the static lists of data used to populate the UI.

## 🔄 User Flow

1.  **Initialization**: App starts -> `SplashScreen` -> (after delay) -> `LoginSignup`.
2.  **Authentication**: User logs in -> Redirects to `/dashboard`.
3.  **Discovery**:
    - From `Dashboard`, user can view "Featured Tutors" or click a category.
    - Clicking "See All" or a category goes to `TutorList`.
4.  **Selection**:
    - Clicking a `TutorCard` navigates to `TutorProfile` (passing the `tutorId`).
5.  **Booking**:
    - From `TutorProfile`, clicking "Book Now" goes to `BookingScreen`.
    - User selects date/time -> Confirms -> Redirects to `StudentProfile` to see the new session.
6.  **Management**:
    - `StudentProfile` shows "Upcoming" and "Completed" sessions.
    - `MessagesPage` allows simulation of chatting with tutors.

## 🔌 Component Connections

- **`Navigation` Widget**: This is the "parent" layout for `Dashboard`, `TutorList`, `MessagesPage`, and `StudentProfile`. It ensures the bottom bar is always visible on these main screens.
- **`TutorCard`**: This widget is the primary link between the list views (`Dashboard`, `TutorList`) and the detail view (`TutorProfile`). It handles the "View Profile" and "Book Now" actions.
- **Data Flow**: Screens import `mock_data.dart` directly to access the global `tutors` and `sessions` lists. In a real app, this would be replaced by a Provider or Repository fetching from an API.
