part of '../../presentation.dart';

class QiblaViewModel extends ChangeNotifier {
  Position? _pos;
  bool _permissionGranted = false;
  bool _isLoading = true;

  Position? get pos => _pos;
  bool get permissionGranted => _permissionGranted;
  bool get isLoading => _isLoading;

  QiblaViewModel() {
    checkPermissionSilently();
  }

  Future<void> checkPermissionSilently() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
      await fetchLocation();
    } else {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> handlePermissionRequest(BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.always || permission == LocationPermission.whileInUse) {
      await fetchLocation();
    } else {
      _isLoading = false;
      notifyListeners();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Location is required for Qibla accuracy.")),
      );
    }
  }

  Future<void> fetchLocation() async {
    try {
      _pos = await Geolocator.getCurrentPosition();
      _permissionGranted = true;
      _isLoading = false;
    } catch (e) {
      _isLoading = false;
    }
    notifyListeners();
  }
}