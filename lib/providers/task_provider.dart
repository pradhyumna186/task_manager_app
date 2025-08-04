import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/task.dart';
import '../core/constants/app_constants.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  TaskProvider() {
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    try {
      final taskBox = Hive.box<Task>('tasks');
      _tasks.clear();
      _tasks.addAll(taskBox.values.toList());
      notifyListeners();
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      notifyListeners();
    }
  }

  List<Task> getTasksByUserId(String userId) {
    return _tasks.where((task) => task.userId == userId).toList();
  }

  List<Task> getTasksByStatus(String userId, TaskStatus status) {
    return _tasks.where((task) => 
      task.userId == userId && task.status == status
    ).toList();
  }

  List<Task> getTasksByCategory(String userId, String categoryId) {
    return _tasks.where((task) => 
      task.userId == userId && task.categoryId == categoryId
    ).toList();
  }

  List<Task> getOverdueTasks(String userId) {
    final now = DateTime.now();
    return _tasks.where((task) => 
      task.userId == userId && 
      task.dueDate.isBefore(now) && 
      task.status != TaskStatus.completed
    ).toList();
  }

  List<Task> getTodayTasks(String userId) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    
    return _tasks.where((task) => 
      task.userId == userId && 
      task.dueDate.isAfter(today) && 
      task.dueDate.isBefore(tomorrow)
    ).toList();
  }

  Future<bool> addTask(Task task) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final taskBox = Hive.box<Task>('tasks');
      await taskBox.put(task.id, task);
      
      _tasks.add(task);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTask(Task task) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final taskBox = Hive.box<Task>('tasks');
      await taskBox.put(task.id, task);
      
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task;
      }
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteTask(String taskId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final taskBox = Hive.box<Task>('tasks');
      await taskBox.delete(taskId);
      
      _tasks.removeWhere((task) => task.id == taskId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTaskStatus(String taskId, TaskStatus status) async {
    final task = _tasks.firstWhere((t) => t.id == taskId);
    final updatedTask = task.copyWith(
      status: status,
      completedAt: status == TaskStatus.completed ? DateTime.now() : null,
    );
    
    return await updateTask(updatedTask);
  }

  Future<bool> updateTaskProgress(String taskId, int progress) async {
    final task = _tasks.firstWhere((t) => t.id == taskId);
    final updatedTask = task.copyWith(progress: progress);
    
    return await updateTask(updatedTask);
  }

  Task createTask({
    required String title,
    required String description,
    required String categoryId,
    required Priority priority,
    required DateTime dueDate,
    required String userId,
  }) {
    return Task(
      id: const Uuid().v4(),
      title: title,
      description: description,
      categoryId: categoryId,
      priority: priority,
      status: TaskStatus.notStarted,
      dueDate: dueDate,
      createdAt: DateTime.now(),
      subtasks: [],
      progress: 0,
      userId: userId,
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
} 