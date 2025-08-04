# 📱 Task Manager App

A comprehensive Flutter-based task management application with modern UI/UX design, local data persistence, and cross-platform compatibility.

## ✨ Features

### 🔐 Authentication

- **User Registration & Login** - Secure authentication system
- **Session Management** - Persistent login sessions
- **Profile Management** - User profile customization

### 📋 Task Management

- **Create Tasks** - Add new tasks with title, description, and due dates
- **Edit Tasks** - Modify existing tasks with real-time updates
- **Delete Tasks** - Remove tasks with confirmation dialogs
- **Task Categories** - Color-coded organization system
- **Priority Levels** - Low, Medium, High, and Urgent priorities
- **Progress Tracking** - Visual progress bars and completion status
- **Due Date Management** - Set and track task deadlines

### 🎨 User Experience

- **Material Design 3** - Modern, intuitive interface
- **Dark/Light Theme** - Customizable appearance
- **Responsive Design** - Works on all screen sizes
- **Smooth Animations** - Fluid transitions and interactions
- **Intuitive Navigation** - Easy-to-use tab-based interface

### 💾 Data Management

- **Local Storage** - Offline-first with Hive database
- **Data Persistence** - Tasks survive app restarts
- **Category Management** - Create and manage custom categories
- **Settings Persistence** - Remember user preferences

## 🛠 Tech Stack

### **Frontend Framework**

- **Flutter 3.32.8** - Cross-platform UI framework
- **Dart 3.8.1** - Programming language

### **State Management**

- **Provider 6.1.5** - State management solution
- **ChangeNotifier** - Reactive state updates

### **Database & Storage**

- **Hive 2.2.3** - Lightweight NoSQL database
- **Hive Flutter 1.1.0** - Flutter integration
- **Shared Preferences 2.5.3** - Key-value storage

### **Navigation**

- **GoRouter 10.2.0** - Declarative routing
- **Navigation 2.0** - Modern navigation patterns

### **UI Components**

- **Material Design 3** - Google's design system
- **Cupertino Icons 1.0.8** - iOS-style icons
- **Table Calendar 3.0.9** - Calendar widget
- **Intl 0.18.1** - Internationalization

### **Utilities**

- **UUID 3.0.7** - Unique identifier generation
- **Path Provider 2.1.5** - File system access
- **Permission Handler 10.4.5** - Device permissions
- **Flutter Local Notifications 15.1.3** - Push notifications

## 📱 Screenshots

### Login Screen

![Login Screen](screenshots/login.png)

### Dashboard

![Dashboard](screenshots/dashboard.png)

### Task Creation

![Add Task](screenshots/add_task.png)

### Task Details

![Task Details](screenshots/task_detail.png)

### Settings

![Settings](screenshots/settings.png)

## 🚀 Getting Started

### Prerequisites

- **Flutter SDK** (3.32.8 or higher)
- **Dart SDK** (3.8.1 or higher)
- **Android Studio** or **VS Code**
- **Git**

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/task_manager_app.git
   cd task_manager_app
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Run the app**

   ```bash
   # For web (Chrome)
   flutter run -d chrome

   # For Android
   flutter run -d android

   # For iOS
   flutter run -d ios
   ```

### Build for Production

```bash
# Web build
flutter build web --release

# Android build
flutter build apk --release

# iOS build
flutter build ios --release
```

## 📖 Usage Guide

### First Time Setup

1. **Launch the app** - Open the application
2. **Create account** - Register with email and password
3. **Set up categories** - Default categories are created automatically
4. **Start organizing** - Begin creating and managing tasks

### Managing Tasks

1. **Create Task** - Tap the + button in the Tasks tab
2. **Fill details** - Enter title, description, category, priority, and due date
3. **Save task** - Tap "Create Task" to save
4. **Edit task** - Tap any task to view and edit details
5. **Update progress** - Use the slider to track completion
6. **Mark complete** - Toggle completion status

### Organizing with Categories

- **Default categories** - Work, Personal, Shopping, Health
- **Color coding** - Each category has a unique color
- **Filter tasks** - View tasks by category
- **Custom categories** - Create your own categories

### Theme Customization

1. **Open Settings** - Go to the Profile tab
2. **Select Theme** - Choose Light, Dark, or System
3. **Apply changes** - Theme updates immediately

## 🏗 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── theme/
│       └── app_theme.dart
├── models/
│   ├── task.dart
│   ├── user.dart
│   └── category.dart
├── providers/
│   ├── auth_provider.dart
│   ├── task_provider.dart
│   ├── category_provider.dart
│   └── theme_provider.dart
├── screens/
│   ├── auth/
│   │   └── login_screen.dart
│   ├── home/
│   │   └── dashboard_screen.dart
│   ├── tasks/
│   │   ├── add_task_screen.dart
│   │   └── task_detail_screen.dart
│   └── settings/
│       └── settings_screen.dart
├── widgets/
│   └── tasks/
│       └── task_card.dart
└── main.dart
```

## 🔧 Configuration

### Environment Setup

The app uses default configurations for development. For production:

1. **Update app constants** in `lib/core/constants/app_constants.dart`
2. **Modify theme** in `lib/core/theme/app_theme.dart`
3. **Configure database** in `lib/main.dart`

### Database Schema

- **Tasks Box** - Stores all task data
- **Users Box** - Stores user profiles
- **Categories Box** - Stores category information
- **Settings Box** - Stores app preferences

## 🧪 Testing

```bash
# Run unit tests
flutter test

# Run widget tests
flutter test test/widget_test.dart

# Run integration tests
flutter test integration_test/
```

## 📦 Dependencies

### Core Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.5
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  shared_preferences: ^2.5.3
  go_router: ^10.2.0
  intl: ^0.18.1
  table_calendar: ^3.0.9
  uuid: ^3.0.7
  path_provider: ^2.1.5
  flutter_local_notifications: ^15.1.3
  permission_handler: ^10.4.3
```

### Development Dependencies

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  hive_generator: ^2.0.1
  build_runner: ^2.4.6
```

## 🤝 Contributing

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/AmazingFeature`)
3. **Commit your changes** (`git commit -m 'Add some AmazingFeature'`)
4. **Push to the branch** (`git push origin feature/AmazingFeature`)
5. **Open a Pull Request**

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Flutter Team** - For the amazing framework
- **Material Design** - For the design system
- **Hive Team** - For the lightweight database
- **Provider Team** - For state management solution

## 📞 Support

If you have any questions or need help:

- **Create an issue** on GitHub
- **Email** - your.email@example.com
- **Documentation** - Check the code comments

## 🚀 Roadmap

### Version 2.0 (Planned)

- [ ] **Cloud Sync** - Google Drive integration
- [ ] **Team Collaboration** - Shared task lists
- [ ] **Advanced Analytics** - Task completion insights
- [ ] **Reminders** - Push notifications for due dates
- [ ] **Export/Import** - Data backup and restore

### Version 3.0 (Future)

- [ ] **AI Integration** - Smart task suggestions
- [ ] **Voice Commands** - Speech-to-text task creation
- [ ] **Calendar Integration** - Sync with Google Calendar
- [ ] **Offline Mode** - Enhanced offline capabilities

---

**Built with ❤️ using Flutter**
