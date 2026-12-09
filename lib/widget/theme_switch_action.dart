import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../providers/expense_provider.dart';

class ThemeSwitchAction extends StatelessWidget {
  final ExpenseProvider provider;

  const ThemeSwitchAction({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        final isDark = provider.isDarkMode;
        return Tooltip(
          message: isDark ? l10n.lightMode : l10n.darkMode,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  size: 18,
                  color: Colors.white,
                ),
                Switch(
                  value: isDark,
                  onChanged: (_) => provider.toggleTheme(),
                  activeThumbColor: Colors.amberAccent,
                  activeTrackColor: Colors.white24,
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: Colors.white24,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
