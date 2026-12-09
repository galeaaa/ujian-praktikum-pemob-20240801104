import 'package:flutter/material.dart';
import '../models/expense_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

/// Helper function to calculate total amount from a list of Expenses
int calculateTotalExpense(List<Expense> list) {
  return list.fold(0, (sum, item) => sum + item.amount);
}

class ExpenseProvider extends ChangeNotifier {
  final ApiService _apiService;
  final StorageService _storageService;

  List<Expense> _expenses = [];
  bool _isLoading = false;
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('id'); // Bahasa default Indonesia for NIM Genap

  ExpenseProvider({
    ApiService? apiService,
    StorageService? storageService,
  })  : _apiService = apiService ?? ApiService(),
        _storageService = storageService ?? StorageService();

  List<Expense> get expenses => List.unmodifiable(_expenses);
  bool get isLoading => _isLoading;
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  Locale get locale => _locale;

  int get totalExpense => calculateTotalExpense(_expenses);

  /// Initializes expenses by loading from local storage expenses.json.
  /// If local storage is empty, fetches initial 5 items from GET API and saves them.
  Future<void> initExpenses() async {
    _isLoading = true;
    notifyListeners();

    try {
      List<Expense> loaded = await _storageService.loadExpenses();
      if (loaded.isEmpty) {
        loaded = await _apiService.fetchInitialExpenses();
        await _storageService.saveExpenses(loaded);
      }
      _expenses = loaded;
    } catch (e) {
      debugPrint('Error initializing expenses: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Adds a new expense item, synced via POST API and saved to local JSON.
  Future<Expense?> addExpense({
    required String title,
    required int amount,
    required double latitude,
    required double longitude,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final newExpense = await _apiService.createExpense(
        title: title,
        amount: amount,
        latitude: latitude,
        longitude: longitude,
      );

      _expenses.insert(0, newExpense);
      await _storageService.saveExpenses(_expenses);
      return newExpense;
    } catch (e) {
      debugPrint('Error adding expense: $e');
      return null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Deletes an expense item by ID, synced via DELETE API and saved to local JSON.
  Future<bool> deleteExpense(int id) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _apiService.deleteExpense(id);
      _expenses.removeWhere((item) => item.id == id);
      await _storageService.saveExpenses(_expenses);
      return true;
    } catch (e) {
      debugPrint('Error deleting expense: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Toggles Light/Dark theme mode.
  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  /// Sets active locale (ID/EN).
  void setLocale(Locale newLocale) {
    _locale = newLocale;
    notifyListeners();
  }

  /// For unit testing setup directly
  void setExpensesForTesting(List<Expense> list) {
    _expenses = List.from(list);
    notifyListeners();
  }
}
