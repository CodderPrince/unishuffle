```markdown
# UniShuffle 🎲

**UniShuffle** is a modern, responsive, and feature-rich Flutter application designed to automate student group formation, topic allocations, and lottery draws. Built with **GetX** for reactive state management, clean architecture principles, and REST API integration, UniShuffle provides seamless group management for educators, workshop facilitators, and students.

---

## ✨ Features

- **Student Management**:
  - Add individual students or batch-generate ID ranges (e.g., `CSE-101` to `CSE-130`).
  - Import raw student lists via direct text parsing.
  - Real-time search and filtering.
  - Active/Absent toggles to exclude missing students from active shuffling.

- **Topic Library & REST API Integration**:
  - Create and manage custom local topics.
  - Fetch assignment topics dynamically from a REST API (`jsonplaceholder.typicode.com`).
  - Gracefully handles loading, empty, and offline error states with pull-to-refresh / retry options.

- **Automated Lottery & Group Shuffling**:
  - Distribute active students randomly and fairly across dynamic group counts.
  - Auto-assign topics to generated groups.
  - Interactive shuffling animation and visual feedback.

- **Session History & Local Storage**:
  - Persist generated lottery sessions locally using `shared_preferences`.
  - Revisit previous sessions with original student group configurations intact.

- **PDF Export & Printing**:
  - Generate clean, printable PDF summary reports of shuffle results using `pdf` and `printing`.
  - Share or download generated reports instantly on mobile devices.

---

## 📸 Screenshots

| Home & Student Management | Online Topic Library |
| :---: | :---: |
| <img src="https://github.com/CodderPrince/unishuffle/blob/Submit/UI/1.png?raw=true" width="280"/> | <img src="https://github.com/CodderPrince/unishuffle/blob/Submit/UI/2.png?raw=true" width="280"/> |

| Group Allocation & Lottery | Result Summary | Saved Sessions |
| :---: | :---: | :---: |
| <img src="https://github.com/CodderPrince/unishuffle/blob/Submit/UI/3.png?raw=true" width="220"/> | <img src="https://github.com/CodderPrince/unishuffle/blob/Submit/UI/4.png?raw=true" width="220"/> | <img src="https://github.com/CodderPrince/unishuffle/blob/Submit/UI/5.png?raw=true" width="220"/> |
---

## 🛠️ Tech Stack & Dependencies

- **Framework**: [Flutter](https://flutter.dev) (Managed via [FVM](https://fvm.app/))
- **Language**: [Dart](https://dart.dev)
- **State Management & Navigation**: `get`
- **Networking**: `http`, `connectivity_plus`
- **Local Persistence**: `shared_preferences`
- **PDF Generation & Printing**: `pdf`, `printing`

---

## ⚙️ Environment & Setup

This repository is configured with **FVM (Flutter Version Manager)** for consistent Flutter SDK management across environments (`Flutter 3.41.6`).

### 1. Install FVM
```bash
dart pub global activate fvm

```

### 2. Clone the Repository

```bash
git clone [https://github.com/CodderPrince/unishuffle.git](https://github.com/CodderPrince/unishuffle.git)
cd unishuffle

```

### 3. Setup Flutter Environment

```bash
fvm install
fvm use 3.41.6

```

---

## 🚀 How to Run

### 1. Get Dependencies

```bash
fvm flutter pub get

```

### 2. Run the Application

Connect a physical device or launch an emulator, then execute:

```bash
fvm flutter run

```

---

## 📁 Project Structure

```text
lib/
├── app/
│   ├── routes.dart                  # App routes configuration
│   ├── theme_controller.dart        # Theme state management
│   └── theme_data.dart              # Material 3 light/dark themes
├── core/
│   ├── services/
│   │   ├── api_service.dart         # REST API fetch service
│   │   └── pdf_service.dart         # PDF generation and export
│   └── widgets/
│       └── custom_widgets.dart      # Reusable buttons, cards, and text fields
├── features/
│   ├── groups/
│   │   ├── models/group_model.dart
│   │   ├── screens/group_config_screen.dart
│   │   └── widgets/group_tile_item.dart
│   ├── home/
│   │   ├── screens/home_screen.dart
│   │   └── widgets/home_menu_card.dart
│   ├── lottery/
│   │   ├── controllers/lottery_controller.dart
│   │   ├── screens/lottery_screen.dart
│   │   └── widgets/result_group_card.dart
│   ├── profile/
│   │   └── screens/profile_screen.dart
│   ├── sessions/
│   │   ├── controllers/session_controller.dart
│   │   ├── models/session_model.dart
│   │   └── screens/
│   │       ├── result_screen.dart
│   │       └── session_history_screen.dart
│   ├── students/
│   │   ├── controllers/student_controller.dart
│   │   ├── models/student_model.dart
│   │   ├── screens/student_screen.dart
│   │   └── widgets/
│   │       ├── student_dialogs.dart
│   │       └── student_list_item.dart
│   └── topics/
│       ├── controllers/topic_controller.dart
│       ├── models/topic_model.dart
│       └── screens/
│           ├── topic_input_screen.dart
│           └── topic_library_screen.dart
└── main.dart                        # Application entry point

```

---

## 📦 Building the Release APK

To build a split-per-abi release APK for Android:

```bash
fvm flutter build apk --release --split-per-abi

```

Output APK location:
`build/app/outputs/flutter-apk/app-arm64-v8a-release.apk`

```

```