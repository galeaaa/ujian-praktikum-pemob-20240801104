import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../providers/expense_provider.dart';
import 'expense_list_screen.dart';
import 'report_settings_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  final ExpenseProvider provider;

  const MainNavigationScreen({
    super.key,
    required this.provider,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          ExpenseListScreen(provider: widget.provider),
          ReportSettingsScreen(provider: widget.provider),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.list_alt_rounded),
            label: l10n.expensesTab,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.assessment_rounded),
            label: l10n.reportsTab,
          ),
        ],
      ),
    );
  }
}
