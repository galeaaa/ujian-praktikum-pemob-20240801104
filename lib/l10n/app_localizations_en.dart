// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Student Expense Tracker';

  @override
  String get personalExpenseTracker => 'Expense Tracker';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get reportSettingsTitle => 'Reports & Settings';

  @override
  String get totalExpense => 'Total Expense';

  @override
  String get totalItems => 'Total Transactions';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get delete => 'Delete';

  @override
  String get expenseDeleted => 'Expense deleted successfully';

  @override
  String get simulatedData => 'Simulated API';

  @override
  String get expenseName => 'Expense Name';

  @override
  String get enterExpenseName => 'Enter expense name';

  @override
  String get amount => 'Amount';

  @override
  String get enterAmount => 'Enter amount';

  @override
  String get location => 'Location (LBS)';

  @override
  String get getCoordinates => 'Get Coordinates';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get fillAllFields => 'Please fill all fields correctly';

  @override
  String get expenseAdded => 'Expense added successfully';

  @override
  String get expenseDetail => 'Expense Detail';

  @override
  String get transactionInfo => 'Transaction Information';

  @override
  String get locationCoordinates => 'Location Coordinates';

  @override
  String get expenseSummary => 'Expense Recapitulation';

  @override
  String get averageExpense => 'Average Expense';

  @override
  String get highestExpense => 'Highest Expense';

  @override
  String get languageSettings => 'Language Settings';

  @override
  String get indonesian => 'Indonesian';

  @override
  String get english => 'English';

  @override
  String get studentProfile => 'Student Profile';

  @override
  String get themeSettings => 'Theme Settings';

  @override
  String get noExpensesYet => 'No expenses recorded yet.';

  @override
  String get deleteConfirmation =>
      'Are you sure you want to delete this transaction?';

  @override
  String get cancel => 'Cancel';

  @override
  String get expensesTab => 'Expenses';

  @override
  String get reportsTab => 'Reports';

  @override
  String get startRecording => 'Start Recording';
}
