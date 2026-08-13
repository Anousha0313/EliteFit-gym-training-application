 🏋️ EliteFit — AI-Assisted Gym Management Platform

A full-stack gym management ecosystem built with **Flutter**, **Firebase**, and **AI pose estimation**. The platform consists of a cross-platform mobile application with 3 user roles and a companion web-based admin panel — both powered by a shared Firebase Cloud Firestore backend.

> Built independently as a final-year Computer Science project at Riphah International University, Lahore.

---

 📱 What It Does

EliteFit solves a real problem: gym owners struggle to manage trainers and trainees efficiently, and members have no guided way to follow workout plans or verify their exercise form. This platform handles everything in one place.

---

👥 User Roles

| Role | Access |
|---|---|
| **Admin** | Full control — manage trainers, trainees, requests, and all app data |
| **Trainer** | View assigned trainees, manage workout plans, respond to inquiries |
| **Trainee** | Browse trainers, follow workout plans, track progress, chat with trainer |

---

## ✨ Key Features

### 🔐 Authentication & Security
- Firebase Authentication with role-based access control
- Separate login flows for Admin, Trainer, and Trainee
- Secure auth gate routing (`AuthGate.dart`) on app launch

### 🖥️ Admin Dashboard
- View, add, edit, and delete all trainer and trainee accounts
- Approve or reject trainer join requests and membership inquiries
- Real-time data sync via Cloud Firestore

### 🤖 AI Pose Estimation
- Integrated pose estimation using keypoint detection
- Joint-angle reference dataset to classify exercise posture
- Real-time feedback: tells users if their form is **correct or incorrect** during workouts

### 💬 Trainer–Trainee Chat
- In-app messaging between trainees and their assigned trainers (`ChatWithTrainerPage.dart`)
- Trainer inquiry system for new trainees (`TrainerInquiryPage.dart`)

### 🎥 Workout Video Player
- Embedded YouTube video player for guided workout sessions (`YoutubePlayerPage.dart`)
- Video-based exercise demonstrations (`VideoPlayerPage.dart`)

### 📊 Progress Tracking
- Workout session logging (`WorkoutSessionPage.dart`)
- Local progress history (`view_local_progress_page.dart`)
- Goal-setting and tracking (`TrackProgressPage.dart`)

### ⚙️ User Management
- Edit trainer profiles (`EditTrainerPage.dart`)
- Edit trainee/user profiles (`EditUserPage.dart`)
- View all trainers (`ViewTrainersPage.dart`) and all users (`ViewUsersPage.dart`)
- User role selection on signup (`UserSelectionPage.dart`)

---

## 🛠️ Tech Stack

| Layer | Technology |
|---|---|
| Mobile Frontend | Flutter, Dart |
| Authentication | Firebase Authentication |
| Database | Firebase Cloud Firestore |
| Local Storage | SQLite via `database_helper.dart` |
| AI / ML | Pose Estimation — Keypoint Detection & Angle Classification |
| Video | YouTube Player Flutter |
| AI Chatbot | Third-party chatbot API integration |

---

## 📁 Project Structure

```
├── main.dart                    # App entry point
├── AuthGate.dart                # Auth state routing
├── AdminLoginPage.dart          # Admin login screen
├── AdminDashboardPage.dart      # Admin control panel
├── LoginPage.dart               # User login
├── SignupPage.dart              # New user registration
├── UserSelectionPage.dart       # Role selection (Trainer / Trainee)
├── TrainerPage.dart             # Trainer home
├── TrainerDetailPage.dart       # Individual trainer profile
├── TrainerInquiryPage.dart      # Trainee inquiry to trainer
├── EditTrainerPage.dart         # Edit trainer profile (Admin)
├── EditUserPage.dart            # Edit user profile (Admin)
├── ViewTrainersPage.dart        # All trainers list (Admin)
├── ViewUsersPage.dart           # All users list (Admin)
├── ChatWithTrainerPage.dart     # Trainee–Trainer messaging
├── WorkoutSessionPage.dart      # Live workout session
├── YoutubePlayerPage.dart       # YouTube workout videos
├── VideoPlayerPage.dart         # In-app video player
├── TrackProgressPage.dart       # Progress tracking dashboard
├── view_local_progress_page.dart# Local workout history
├── SettingsPage.dart            # App settings
├── InfoPage.dart                # Info / onboarding
├── AboutUsPage.dart             # About the app
├── SupportPage.dart             # Help & support
├── SignOutPage.dart             # Sign out screen
└── database_helper.dart         # SQLite local database helper
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.0 or above)
- Dart SDK
- Android Studio / VS Code
- A Firebase project with Firestore and Authentication enabled

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/Anousha0313/GYM-TRAINER-MOBILE-APPLICATION.git

# 2. Navigate to the project
cd GYM-TRAINER-MOBILE-APPLICATION

# 3. Install dependencies
flutter pub get

# 4. Add your Firebase config
# Download google-services.json from Firebase Console
# Place it in android/app/

# 5. Run the app
flutter run
```

---

## 🔧 Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project
3. Enable **Authentication** (Email/Password)
4. Enable **Cloud Firestore**
5. Download `google-services.json` and place in `android/app/`
6. Update Firestore security rules as needed

---

## 📸 Screenshots

> *Screenshots coming soon — run the app locally to see the full UI*

---

## 🌐 Related Projects

- **EliteFit Admin Panel** (Web) — React.js + Firebase admin dashboard *(uploading soon)*

---

## 👩‍💻 Author

**Anousha Ijaz**
Final-Year CS Student | Full-Stack & Mobile Developer
- GitHub: [@Anousha0313](https://github.com/Anousha0313)
- LinkedIn: [anoushaa-ijaz](https://linkedin.com/in/anoushaa-ijaz-a018612b3)
- Email: anoushaasheikh@gmail.com

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
