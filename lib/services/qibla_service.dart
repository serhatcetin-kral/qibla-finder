import 'dart:math';

class QiblaService {
  // Kaaba coordinates
  static const double kaabaLat = 21.4225;
  static const double kaabaLng = 39.8262;

  static double calculateQiblaDirection(double userLat, double userLng) {
    final lat1 = _degToRad(userLat);
    final lon1 = _degToRad(userLng);
    final lat2 = _degToRad(kaabaLat);
    final lon2 = _degToRad(kaabaLng);

    final dLon = lon2 - lon1;

    final y = sin(dLon);
    final x = cos(lat1) * tan(lat2) - sin(lat1) * cos(dLon);

    final qiblaRadians = atan2(y, x);
    final qiblaDegrees = (_radToDeg(qiblaRadians) + 360) % 360;

    return qiblaDegrees;
  }

  static double _degToRad(double deg) => deg * pi / 180.0;
  static double _radToDeg(double rad) => rad * 180.0 / pi;
}