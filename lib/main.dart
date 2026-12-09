import 'package:flutter/material.dart';

import 'l10n/app_localizations.dart';
import 'models/expense_model.dart';
import 'providers/expense_provider.dart';
import 'screens/add_expense_screen.dart';
import 'screens/expense_detail_screen.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/report_settings_screen.dart';
import 'screens/splash_onboarding_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ExpenseTrackerApp());
}

/// Aplikasi Catatan Pengeluaran Mahasiswa (NIM Genap 20240801104)
class ExpenseTrackerApp extends StatefulWidget {
  final ExpenseProvider? provider;

  const ExpenseTrackerApp({super.key, this.provider});

  @override
  State<ExpenseTrackerApp> createState() => _ExpenseTrackerAppState();
}

class _ExpenseTrackerAppState extends State<ExpenseTrackerApp> {
  late final ExpenseProvider _provider;
  late final bool _ownsProvider;

  @override
  void initState() {
    super.initState();
    _ownsProvider = widget.provider == null;
    _provider = widget.provider ?? (ExpenseProvider()..initExpenses());
  }

  @override
  void dispose() {
    if (_ownsProvider) {
      _provider.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        return MaterialApp(
          title: 'Catatan Pengeluaran - 20240801104',
          debugShowCheckedModeBanner: false,
          locale: _provider.locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _provider.themeMode,
          initialRoute: '/',
          routes: {
            '/': (context) => const SplashOnboardingScreen(),
            '/home': (context) => MainNavigationScreen(provider: _provider),
            '/add': (context) => AddExpenseScreen(provider: _provider),
            '/settings': (context) => ReportSettingsScreen(provider: _provider),
          },
          onGenerateRoute: (settings) {
            if (settings.name == '/detail' && settings.arguments is Expense) {
              final expense = settings.arguments as Expense;
              return MaterialPageRoute(
                builder: (context) => ExpenseDetailScreen(
                  expense: expense,
                  provider: _provider,
                ),
              );
            }
            return null;
          },
        );
      },
    );
  }
}
