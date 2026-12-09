/// Konstanta NIM dan ID pengujian terpusat untuk Portal Kampus Flutter.
class NimConstants {
  NimConstants._();

  static const String nim = '20240801104';
  static const int lastThreeDigits = 104;
  static const int userId = 1000 + lastThreeDigits; // 1104
  static const int adminId = 2000 + lastThreeDigits; // 2104
  static const String flutterDeveloperSuffix = ' - Flutter Developer';

  static const String defaultUserName = 'Mahasiswa $nim';
  static const String defaultUserEmail = 'mahasiswa.$nim@esaunggul.ac.id';
  static const String defaultUserCity = 'Jakarta';

  static const String defaultAdminName = 'Admin NIM $nim';
  static const String defaultAdminEmail = 'admin.$adminId@esaunggul.ac.id';
  static const String defaultAdminDepartment = 'Teknik Informatika';
}
