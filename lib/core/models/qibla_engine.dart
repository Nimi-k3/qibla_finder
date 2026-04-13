part of '../core.dart';
class QiblaEngine {
  static const double kaabaLat = 21.422487;
  static const double kaabaLng = 39.826206;

  // Calculates the bearing (angle) from North to the Kaaba
  static double calculateBearing(double userLat, double userLng) {
    double userLatRad = userLat * pi / 180;
    double userLngRad = userLng * pi / 180;
    double kaabaLatRad = kaabaLat * pi / 180;
    double kaabaLngRad = kaabaLng * pi / 180;

    double deltaLng = kaabaLngRad - userLngRad;

    double y = sin(deltaLng);
    double x = cos(userLatRad) * tan(kaabaLatRad) - sin(userLatRad) * cos(deltaLng);

    double bearing = atan2(y, x);
    return (bearing * 180 / pi + 360) % 360;
  }
}
