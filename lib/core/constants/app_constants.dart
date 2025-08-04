import 'package:flutter/material.dart';

class AppConstants {
  // App Colors
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color secondaryColor = Color(0xFF1976D2);
  static const Color accentColor = Color(0xFF64B5F6);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color surfaceColor = Colors.white;
  static const Color errorColor = Color(0xFFD32F2F);
  static const Color successColor = Color(0xFF388E3C);
  static const Color warningColor = Color(0xFFFFA000);

  // Priority Colors
  static const Color lowPriorityColor = Color(0xFF4CAF50);
  static const Color mediumPriorityColor = Color(0xFFFF9800);
  static const Color highPriorityColor = Color(0xFFFF5722);
  static const Color urgentPriorityColor = Color(0xFFD32F2F);

  // Category Colors
  static const List<String> categoryColors = [
    '#2196F3', // Blue
    '#4CAF50', // Green
    '#FF9800', // Orange
    '#9C27B0', // Purple
    '#F44336', // Red
    '#00BCD4', // Cyan
    '#FF5722', // Deep Orange
    '#795548', // Brown
    '#607D8B', // Blue Grey
    '#E91E63', // Pink
  ];

  // Default Categories
  static const List<Map<String, String>> defaultCategories = [
    {'name': 'Work', 'color': '#2196F3'},
    {'name': 'Personal', 'color': '#4CAF50'},
    {'name': 'Health', 'color': '#FF9800'},
    {'name': 'Finance', 'color': '#9C27B0'},
    {'name': 'Learning', 'color': '#F44336'},
  ];

  // App Strings
  static const String appName = 'Task Manager';
  static const String appVersion = '1.0.0';
  
  // Auth Strings
  static const String loginTitle = 'Welcome Back';
  static const String registerTitle = 'Create Account';
  static const String emailHint = 'Enter your email';
  static const String passwordHint = 'Enter your password';
  static const String nameHint = 'Enter your name';
  static const String loginButton = 'Login';
  static const String registerButton = 'Register';
  static const String forgotPassword = 'Forgot Password?';
  static const String noAccount = "Don't have an account? ";
  static const String hasAccount = 'Already have an account? ';

  // Task Strings
  static const String addTask = 'Add Task';
  static const String editTask = 'Edit Task';
  static const String taskTitle = 'Task Title';
  static const String taskDescription = 'Task Description';
  static const String dueDate = 'Due Date';
  static const String priority = 'Priority';
  static const String category = 'Category';
  static const String status = 'Status';
  static const String save = 'Save';
  static const String cancel = 'Cancel';
  static const String delete = 'Delete';

  // Priority Labels
  static const String lowPriority = 'Low';
  static const String mediumPriority = 'Medium';
  static const String highPriority = 'High';
  static const String urgentPriority = 'Urgent';

  // Status Labels
  static const String notStarted = 'Not Started';
  static const String inProgress = 'In Progress';
  static const String completed = 'Completed';
  static const String overdue = 'Overdue';

  // Navigation Labels
  static const String home = 'Home';
  static const String tasks = 'Tasks';
  static const String calendar = 'Calendar';
  static const String profile = 'Profile';
  static const String settings = 'Settings';

  // Error Messages
  static const String emailRequired = 'Email is required';
  static const String passwordRequired = 'Password is required';
  static const String nameRequired = 'Name is required';
  static const String titleRequired = 'Task title is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String passwordTooShort = 'Password must be at least 6 characters';
  static const String somethingWentWrong = 'Something went wrong. Please try again.';

  // Success Messages
  static const String taskCreated = 'Task created successfully';
  static const String taskUpdated = 'Task updated successfully';
  static const String taskDeleted = 'Task deleted successfully';
  static const String loginSuccess = 'Login successful';
  static const String registerSuccess = 'Account created successfully';

  // Dimensions
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double borderRadius = 12.0;
  static const double buttonHeight = 48.0;
  static const double cardElevation = 2.0;

  // Animation Durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration shortAnimationDuration = Duration(milliseconds: 150);
} 