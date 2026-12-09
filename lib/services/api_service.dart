import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/expense_model.dart';
import '../constans/nim_constans.dart';

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  /// Fetches initial 5 expenses from REST API
  /// Applies simulation rule: amount = id * 10000
  Future<List<Expense>> fetchInitialExpenses() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl?_limit=5'))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) {
          final item = Map<String, dynamic>.from(json as Map);
          return Expense.fromJson(item);
        }).toList();
      } else {
        throw Exception('Gagal memuat data API (Status: ${response.statusCode})');
      }
    } catch (e) {
      // Fallback local list if network is unavailable
      return [
        Expense(id: 1, title: 'Sarapan Pagi (Simulasi API)', amount: 10000, latitude: -6.1754, longitude: 106.8272, isSimulated: true),
        Expense(id: 2, title: 'Buku Catatan (Simulasi API)', amount: 20000, latitude: -6.1754, longitude: 106.8272, isSimulated: true),
        Expense(id: 3, title: 'Transportasi (Simulasi API)', amount: 30000, latitude: -6.1754, longitude: 106.8272, isSimulated: true),
        Expense(id: 4, title: 'Foto Kopi (Simulasi API)', amount: 40000, latitude: -6.1754, longitude: 106.8272, isSimulated: true),
        Expense(id: 5, title: 'Makan Siang (Simulasi API)', amount: 50000, latitude: -6.1754, longitude: 106.8272, isSimulated: true),
      ];
    }
  }

  /// Sends HTTP POST request for a new expense item.
  /// NIM Genap rule: includes NIM in title of POST data.
  Future<Expense> createExpense({
    required String title,
    required int amount,
    required double latitude,
    required double longitude,
  }) async {
    // Append NIM to title if not already present, as mandated for NIM Genap
    final String fullTitle = title.contains(NimConstants.nim)
        ? title
        : '$title (NIM ${NimConstants.nim})';

    final Map<String, dynamic> body = {
      'title': fullTitle,
      'amount': amount,
      'latitude': latitude,
      'longitude': longitude,
      'userId': 1,
    };

    try {
      final response = await http
          .post(
            Uri.parse(baseUrl),
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 6));

      if (response.statusCode == 201 || response.statusCode == 200) {
        final Map<String, dynamic> resData = jsonDecode(response.body);
        final int generatedId = resData['id'] is int
            ? resData['id']
            : DateTime.now().millisecondsSinceEpoch;

        return Expense(
          id: generatedId,
          title: fullTitle,
          amount: amount,
          latitude: latitude,
          longitude: longitude,
          isSimulated: false,
        );
      }
    } catch (_) {}

    // Fallback if network offline / jsonplaceholder echo
    return Expense(
      id: DateTime.now().millisecondsSinceEpoch,
      title: fullTitle,
      amount: amount,
      latitude: latitude,
      longitude: longitude,
      isSimulated: false,
    );
  }

  /// Sends HTTP DELETE request by item ID.
  Future<bool> deleteExpense(int id) async {
    try {
      final response = await http
          .delete(Uri.parse('$baseUrl/$id'))
          .timeout(const Duration(seconds: 6));
      return response.statusCode == 200 || response.statusCode == 204;
    } catch (_) {
      return true; // Local delete handles fallback gracefully
    }
  }
}
