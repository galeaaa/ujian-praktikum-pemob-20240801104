import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ujian_praktek/main.dart';
import 'package:ujian_praktek/models/expense_model.dart';
import 'package:ujian_praktek/providers/expense_provider.dart';
import 'package:ujian_praktek/screens/report_settings_screen.dart';

void main() {
  testWidgets('App navigates across all 5 core pages and toggles theme/language',
      (WidgetTester tester) async {
    final provider = ExpenseProvider()
      ..setExpensesForTesting([
        Expense(
          id: 1,
          title: 'Sarapan Pagi (Simulasi API)',
          amount: 10000,
          latitude: -6.1754,
          longitude: 106.8272,
          isSimulated: true,
        ),
        Expense(
          id: 2,
          title: 'Buku Catatan (Simulasi API)',
          amount: 20000,
          latitude: -6.1754,
          longitude: 106.8272,
          isSimulated: true,
        ),
      ]);

    await tester.pumpWidget(ExpenseTrackerApp(provider: provider));
    await tester.pumpAndSettle();

    // 1. Halaman Splash / Onboarding
    expect(find.textContaining('20240801104'), findsOneWidget);
    expect(find.text('Mulai Pencatatan'), findsOneWidget);

    await tester.tap(find.text('Mulai Pencatatan'));
    await tester.pumpAndSettle();

    // 2. Halaman Utama Daftar Pengeluaran (2-column GridView)
    expect(find.byType(GridView), findsOneWidget);
    expect(find.textContaining('20240801104'), findsOneWidget);
    expect(find.text('Sarapan Pagi (Simulasi API)'), findsOneWidget);

    // 4. Halaman Detail Pengeluaran
    await tester.tap(find.text('Sarapan Pagi (Simulasi API)'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Pengeluaran'), findsOneWidget);
    expect(find.textContaining('-6.175400'), findsOneWidget);
    expect(find.textContaining('106.827200'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    // 3. Halaman Tambah Pengeluaran Baru + validation
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Ambil Koordinat'), findsOneWidget);

    // Empty validation check
    await tester.tap(find.widgetWithText(ElevatedButton, 'Tambah Pengeluaran'));
    await tester.pumpAndSettle();
    expect(find.text('Masukkan nama pengeluaran'), findsNWidgets(2));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    // 5. Halaman Laporan & Pengaturan via BottomNavigationBar
    await tester.tap(find.text('Laporan'));
    await tester.pumpAndSettle();
    expect(find.text('Rekapitulasi Pengeluaran'), findsOneWidget);

    final reportScrollable = find.descendant(
      of: find.byType(ReportSettingsScreen),
      matching: find.byType(Scrollable),
    ).first;

    // Switch language to EN
    await tester.scrollUntilVisible(
      find.text('EN'),
      200,
      scrollable: reportScrollable,
    );
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    // Scroll down to Student Profile
    await tester.scrollUntilVisible(
      find.text('Student Profile'),
      200,
      scrollable: reportScrollable,
    );
    expect(find.text('Student Profile'), findsOneWidget);
    expect(find.text('Mahasiswa 20240801104'), findsOneWidget);

    // Scroll back up to verify Expense Recapitulation in EN
    await tester.scrollUntilVisible(
      find.text('Expense Recapitulation'),
      -200,
      scrollable: reportScrollable,
    );
    expect(find.text('Expense Recapitulation'), findsOneWidget);

    // Toggle Dark Mode switch on AppBar
    await tester.tap(
      find.descendant(
        of: find.descendant(
          of: find.byType(ReportSettingsScreen),
          matching: find.byType(AppBar),
        ),
        matching: find.byType(Switch),
      ),
    );
    await tester.pumpAndSettle();
    final MaterialApp app = tester.widget(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });
}
