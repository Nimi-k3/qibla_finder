part of '../../presentation.dart';
class PermissionPrompt extends StatelessWidget {
  final VoidCallback onGrant;

  const PermissionPrompt({super.key, required this.onGrant});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_off_rounded, size: 80, color: Colors.redAccent),
            const SizedBox(height: 24),
            const Text("Location Access Required",
                style: TextStyle(color: AppColors.textWhite, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text(
              "To find the exact direction of the Kaaba from your current position, we need your location.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textGrey, fontSize: 14),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: onGrant,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentEmerald,
                foregroundColor: AppColors.primaryNavy,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Grant Permission", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class QiblaVisualizer extends StatelessWidget {
  final Position userPosition;

  const QiblaVisualizer({super.key, required this.userPosition});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<CompassEvent>(
      stream: FlutterCompass.events,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox();
        
        double heading = snapshot.data!.heading ?? 0;
        double qibla = Qibla.qibla(Coordinates(userPosition.latitude, userPosition.longitude));
        double diff = (heading - qibla).abs();
        bool isAligned = diff < 3 || diff > 357;

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(isAligned ? "QIBLA FOUND" : "ROTATE PHONE",
                style: TextStyle(
                    color: isAligned ? AppColors.accentEmerald : AppColors.textGrey,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5)),
            const SizedBox(height: 50),
            Center(
              child: Transform.rotate(
                angle: ((qibla - heading) * (pi / 180)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                        width: 280,
                        height: 280,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: isAligned ? AppColors.accentEmerald : AppColors.slateBlue, 
                                width: 4))),
                    const Column(
                      children: [
                        Icon(Icons.location_on, size: 80, color: AppColors.accentEmerald),
                        SizedBox(height: 120),
                      ],
                    ),
                    const Icon(Icons.mosque, color: Colors.white, size: 50),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}