part of '../../presentation.dart';

class CustomQiblaMap extends StatefulWidget {
  const CustomQiblaMap({super.key});

  @override
  State<CustomQiblaMap> createState() => _CustomQiblaMapState();
}

class _CustomQiblaMapState extends State<CustomQiblaMap> {
  late MapViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = MapViewModel();
    _viewModel.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryNavy, 
        foregroundColor: AppColors.textWhite, 
        title: const Text("Map Locator"),
        elevation: 0,
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(21.422, 39.826), 
              zoom: 2
            ),
            onMapCreated: _viewModel.onMapCreated,
            onTap: _viewModel.updateLocation,
            markers: _viewModel.markers,
            polylines: _viewModel.polylines,
            myLocationEnabled: true,
            zoomControlsEnabled: false, // Cleaner UI
            mapType: MapType.normal,
          ),
          Positioned(
            top: 10, 
            left: 15, 
            right: 15,
            child: MapSearchBar(
              controller: _viewModel.searchController,
              onSearch: () => _viewModel.searchCity(context),
            ),
          ),
        ],
      ),
    );
  }
}