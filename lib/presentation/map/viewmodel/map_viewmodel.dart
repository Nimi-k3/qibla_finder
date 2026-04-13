part of '../../presentation.dart';
class MapViewModel extends ChangeNotifier {
  GoogleMapController? controller;
  LatLng? selectedLocation;
  Set<Polyline> polylines = {};
  Set<Marker> markers = {};
  final TextEditingController searchController = TextEditingController();

  void onMapCreated(GoogleMapController mapController) {
    controller = mapController;
    notifyListeners();
  }

  Future<void> searchCity(BuildContext context) async {
    if (searchController.text.isEmpty) return;
    
    try {
      List<Location> locations = await locationFromAddress(searchController.text);
      if (locations.isNotEmpty) {
        updateLocation(LatLng(locations.first.latitude, locations.first.longitude));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("City not found")),
      );
    }
  }

  void updateLocation(LatLng target) {
    selectedLocation = target;
    
    markers = {
      Marker(markerId: const MarkerId("user"), position: target),
      Marker(
        markerId: const MarkerId("kaaba"), 
        position: const LatLng(QiblaEngine.kaabaLat, QiblaEngine.kaabaLng),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
      ),
    };

    polylines = {
      Polyline(
        polylineId: const PolylineId("path"),
        points: [target, const LatLng(QiblaEngine.kaabaLat, QiblaEngine.kaabaLng)],
        color: AppColors.accentEmerald,
        width: 3,
        geodesic: true,
      ),
    };

    controller?.animateCamera(CameraUpdate.newLatLngZoom(target, 12));
    notifyListeners();
  }
}