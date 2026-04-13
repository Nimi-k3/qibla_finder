part of '../../presentation.dart';
Widget buildCard(BuildContext context, String route, String title, String subtitle, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.secondaryBlue,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(20),
        onTap: () => context.pushNamed(route),
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryNavy,
          child: Icon(icon, color: AppColors.accentEmerald),
        ),
        title: Text(title, style: const TextStyle(color: AppColors.textWhite, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textGrey)),
        trailing: const Icon(Icons.arrow_forward_ios, color: AppColors.textGrey, size: 14),
      ),
    );
  }
