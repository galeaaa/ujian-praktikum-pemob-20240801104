import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  /// Default Fallback Campus Coordinates (Universitas Esa Unggul)
  static const double defaultLat = -6.1754;
  static const double defaultLng = 106.8272;

  /// Retrieves current position via Geolocator.
  /// Uses default campus coordinates as fallback if permission denied or error occurs.
  static Future<PositionLocationResult> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return PositionLocationResult(
          latitude: defaultLat,
          longitude: defaultLng,
          isFallback: true,
          message: 'Layanan lokasi tidak aktif, menggunakan koordinat kampus.',
        );
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return PositionLocationResult(
            latitude: defaultLat,
            longitude: defaultLng,
            isFallback: true,
            message: 'Izin lokasi ditolak, menggunakan koordinat kampus.',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return PositionLocationResult(
          latitude: defaultLat,
          longitude: defaultLng,
          isFallback: true,
          message: 'Izin lokasi ditolak permanen, menggunakan koordinat kampus.',
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 5),
        ),
      );

      return PositionLocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
        isFallback: false,
        message: 'Lokasi berhasil didapatkan.',
      );
    } catch (e) {
      debugPrint('Error getting location: $e');
      return PositionLocationResult(
        latitude: defaultLat,
        longitude: defaultLng,
        isFallback: true,
        message: 'Gagal mengambil lokasi, menggunakan koordinat kampus.',
      );
    }
  }
}

class PositionLocationResult {
  final double latitude;
  final double longitude;
  final bool isFallback;
  final String message;

  PositionLocationResult({
    required this.latitude,
    required this.longitude,
    required this.isFallback,
    required this.message,
  });
}
