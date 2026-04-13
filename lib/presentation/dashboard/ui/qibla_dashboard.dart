part of '../../presentation.dart';
class QiblaDashboard extends StatelessWidget 
{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryNavy,
      appBar: AppBar(
        title: const Text("QIBLA FINDER", 
          style: TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold, letterSpacing: 2)),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            buildCard(context, "map", "Map Locator", "Visual path to Kaaba", Icons.map_rounded),
            const SizedBox(height: 20),
            buildCard(context, "compass", "Smart Compass", "Sensor-based Qibla finder", Icons.explore_rounded),
          ],
        ),
      ),
    );
  }

}