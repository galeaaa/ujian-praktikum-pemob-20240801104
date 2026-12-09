class Expense {
  final int id;
  final String title;
  final int amount;
  final double latitude;
  final double longitude;
  final bool isSimulated;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.latitude,
    required this.longitude,
    this.isSimulated = false,
  });

  /// Factory constructor to parse JSON.
  /// If amount is not provided in JSON (e.g. from JSONPlaceholder),
  /// simulated amount = id * 10000 is applied as per requirements.
  factory Expense.fromJson(Map<String, dynamic> json) {
    final int parsedId = json['id'] is int ? json['id'] as int : int.parse(json['id'].toString());
    final bool hasAmount = json.containsKey('amount') && json['amount'] != null;
    final int parsedAmount = hasAmount
        ? (json['amount'] as num).toInt()
        : parsedId * 10000;

    final double parsedLat = json.containsKey('latitude') && json['latitude'] != null
    ? (json['latitude'] as num).toDouble()
        : -6.1754;

    final double parsedLng = json.containsKey('longitude') && json['longitude'] != null
    ? (json['longitude'] as num).toDouble()
        : 106.8272;

    return Expense(
    id: parsedId,
    title: json['title'] as String? ?? 'Pengeluaran #$parsedId',
    amount: parsedAmount,
    latitude: parsedLat,
    longitude: parsedLng,
    isSimulated: json['isSimulated'] as bool? ?? (!hasAmount),
    );
  }

  /// Converts Expense instance to JSON Map format.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'latitude': latitude,
      'longitude': longitude,
      'isSimulated': isSimulated,
    };
  }

  Expense copyWith({
    int? id,
    String? title,
    int? amount,
    double? latitude,
    double? longitude,
    bool? isSimulated,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isSimulated: isSimulated ?? this.isSimulated,
    );
  }
}