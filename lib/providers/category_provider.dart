import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/category.dart';
import '../core/constants/app_constants.dart';

class CategoryProvider extends ChangeNotifier {
  final List<Category> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  CategoryProvider() {
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final categoryBox = Hive.box<Category>('categories');
      _categories.clear();
      _categories.addAll(categoryBox.values.toList());
      notifyListeners();
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      notifyListeners();
    }
  }

  List<Category> getCategoriesByUserId(String userId) {
    return _categories.where((category) => category.userId == userId).toList();
  }

  Category? getCategoryById(String categoryId) {
    try {
      return _categories.firstWhere((category) => category.id == categoryId);
    } catch (e) {
      return null;
    }
  }

  Future<void> createDefaultCategories(String userId) async {
    try {
      final categoryBox = Hive.box<Category>('categories');
      
      for (final defaultCategory in AppConstants.defaultCategories) {
        final category = Category(
          id: const Uuid().v4(),
          name: defaultCategory['name']!,
          color: defaultCategory['color']!,
          userId: userId,
          isDefault: true,
        );
        
        await categoryBox.put(category.id, category);
        _categories.add(category);
      }
      
      notifyListeners();
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      notifyListeners();
    }
  }

  Future<bool> addCategory(Category category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final categoryBox = Hive.box<Category>('categories');
      await categoryBox.put(category.id, category);
      
      _categories.add(category);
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

  Future<bool> updateCategory(Category category) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final categoryBox = Hive.box<Category>('categories');
      await categoryBox.put(category.id, category);
      
      final index = _categories.indexWhere((c) => c.id == category.id);
      if (index != -1) {
        _categories[index] = category;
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

  Future<bool> deleteCategory(String categoryId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final categoryBox = Hive.box<Category>('categories');
      await categoryBox.delete(categoryId);
      
      _categories.removeWhere((category) => category.id == categoryId);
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

  Category createCategory({
    required String name,
    required String color,
    required String userId,
  }) {
    return Category(
      id: const Uuid().v4(),
      name: name,
      color: color,
      userId: userId,
      isDefault: false,
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
} 