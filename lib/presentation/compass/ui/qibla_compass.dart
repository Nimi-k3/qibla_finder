part of '../../presentation.dart';
class QiblaCompassScreen extends StatefulWidget {
  const QiblaCompassScreen({super.key});

  @override
  State<QiblaCompassScreen> createState() => _QiblaCompassScreenState();
}

class _QiblaCompassScreenState extends State<QiblaCompassScreen> {
  late QiblaViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = QiblaViewModel();
    // Listen to changes in the ViewModel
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
      backgroundColor: AppColors.primaryNavy,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.textWhite,
        elevation: 0,
        title: const Text("Qibla Finder"),
      ),
      body: _viewModel.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.accentEmerald))
          : !_viewModel.permissionGranted
              ? PermissionPrompt(onGrant: () => _viewModel.handlePermissionRequest(context))
              : QiblaVisualizer(userPosition: _viewModel.pos!),
    );
  }
}