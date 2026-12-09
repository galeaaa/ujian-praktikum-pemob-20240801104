import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import '../models/expense_model.dart';

class StorageService {
  static const String _fileName = 'expenses.json';

  Future<File?> _getLocalFile() async {
    if (kIsWeb) return null;
    try {
      final directory = await getApplicationDocumentsDirectory();
      return File('${directory.path}/$_fileName');
    } catch (_) {
      return null;
    }
  }

  /// Loads saved expenses from local JSON file.
  /// Returns empty list if file doesn't exist or error occurs.
  Future<List<Expense>> loadExpenses() async {
    try {
      final file = await _getLocalFile();
      if (file != null && await file.exists()) {
        final String contents = await file.readAsString();
        if (contents.trim().isNotEmpty) {
          final List<dynamic> jsonList = jsonDecode(contents);
          return jsonList
              .map((json) => Expense.fromJson(Map<String, dynamic>.from(json as Map)))
              .toList();
        }
      }
    } catch (e) {
      debugPrint('Error loading expenses from local file: $e');
    }
    return [];
  }

  /// Persists list of expenses to local JSON file.
  Future<void> saveExpenses(List<Expense> expenses) async {
    try {
      final file = await _getLocalFile();
      if (file != null) {
        final List<Map<String, dynamic>> jsonList =
            expenses.map((e) => e.toJson()).toList();
        await file.writeAsString(jsonEncode(jsonList));
      }
    } catch (e) {
      debugPrint('Error saving expenses to local file: $e');
    }
  }
}
