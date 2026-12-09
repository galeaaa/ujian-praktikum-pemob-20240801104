import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constans/nim_constans.dart';
import '../l10n/app_localizations.dart';
import '../providers/expense_provider.dart';
import '../widget/theme_switch_action.dart';

class ReportSettingsScreen extends StatelessWidget {
  final ExpenseProvider provider;

  const ReportSettingsScreen({
    super.key,
    required this.provider,
  });

  String _formatCurrency(int amount) {
    final formatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        final expenses = provider.expenses;
        final total = provider.totalExpense;
        final count = expenses.length;
        final average = count > 0 ? (total / count).round() : 0;
        final highest = expenses.isEmpty
            ? 0
            : expenses.map((e) => e.amount).reduce((a, b) => a > b ? a : b);
        final simulatedCount = expenses.where((e) => e.isSimulated).length;
        final manualCount = count - simulatedCount;

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.reportSettingsTitle),
            actions: [
              ThemeSwitchAction(provider: provider),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              // 1. Rekapitulasi Pengeluaran
              Text(
                l10n.expenseSummary,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.55,
                children: [
                  _StatCard(
                    icon: Icons.account_balance_wallet,
                    label: l10n.totalExpense,
                    value: _formatCurrency(total),
                    color: colorScheme.primary,
                  ),
                  _StatCard(
                    icon: Icons.receipt_long,
                    label: l10n.totalItems,
                    value: '$count',
                    color: colorScheme.secondary,
                  ),
                  _StatCard(
                    icon: Icons.analytics_outlined,
                    label: l10n.averageExpense,
                    value: _formatCurrency(average),
                    color: Colors.teal,
                  ),
                  _StatCard(
                    icon: Icons.trending_up,
                    label: l10n.highestExpense,
                    value: _formatCurrency(highest),
                    color: Colors.deepOrange,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            '$simulatedCount',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade800,
                            ),
                          ),
                          Text(
                            l10n.simulatedData,
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                      Container(
                        height: 36,
                        width: 1,
                        color: theme.dividerColor,
                      ),
                      Column(
                        children: [
                          Text(
                            '$manualCount',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: colorScheme.primary,
                            ),
                          ),
                          const Text(
                            'Input Lokal / POST',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // 2. Pengaturan Bahasa (ID/EN) & Tema
              Text(
                l10n.languageSettings,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          Icon(Icons.language, color: colorScheme.primary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              l10n.languageSettings,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ),
                          SegmentedButton<String>(
                            segments: const [
                              ButtonSegment<String>(
                                value: 'id',
                                label: Text('ID'),
                              ),
                              ButtonSegment<String>(
                                value: 'en',
                                label: Text('EN'),
                              ),
                            ],
                            selected: {provider.locale.languageCode},
                            onSelectionChanged: (Set<String> newSelection) {
                              final code = newSelection.first;
                              provider.setLocale(Locale(code));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    code == 'id'
                                        ? 'Bahasa diubah ke Bahasa Indonesia'
                                        : 'Language switched to English',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: Icon(
                        provider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                        color: colorScheme.primary,
                      ),
                      title: Text(l10n.darkMode),
                      subtitle: Text(
                        provider.isDarkMode ? l10n.darkMode : l10n.lightMode,
                      ),
                      value: provider.isDarkMode,
                      onChanged: (_) => provider.toggleTheme(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // 3. Profil Mahasiswa
              Text(
                l10n.studentProfile,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          radius: 28,
                          backgroundColor: colorScheme.primary.withValues(alpha: 0.15),
                          child: Icon(
                            Icons.school_rounded,
                            size: 30,
                            color: colorScheme.primary,
                          ),
                        ),
                        title: const Text(
                          NimConstants.defaultUserName,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: const Text(
                          'NIM: ${NimConstants.nim} (Genap)',
                        ),
                      ),
                      const Divider(),
                      const _ProfileRow(
                        icon: Icons.badge_outlined,
                        label: 'Program Studi',
                        value: NimConstants.defaultAdminDepartment,
                      ),
                      const SizedBox(height: 8),
                      const _ProfileRow(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: NimConstants.defaultUserEmail,
                      ),
                      const SizedBox(height: 8),
                      const _ProfileRow(
                        icon: Icons.location_city_outlined,
                        label: 'Kota',
                        value: NimConstants.defaultUserCity,
                      ),
                      const SizedBox(height: 8),
                      const _ProfileRow(
                        icon: Icons.palette_outlined,
                        label: 'Tema & Layout',
                        value: 'Indigo & GridView 2 Kolom (Genap)',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 10),
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
