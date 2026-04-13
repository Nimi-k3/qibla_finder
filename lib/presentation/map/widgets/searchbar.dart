part of '../../presentation.dart';

class MapSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSearch;

  const MapSearchBar({
    super.key, 
    required this.controller, 
    required this.onSearch
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          fillColor: AppColors.secondaryBlue,
          filled: true,
          hintText: "Search city...",
          hintStyle: const TextStyle(color: AppColors.textGrey),
          suffixIcon: IconButton(
            icon: const Icon(Icons.search, color: AppColors.accentEmerald),
            onPressed: onSearch,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), 
            borderSide: BorderSide.none
          ),
        ),
        style: const TextStyle(color: AppColors.textWhite),
        onSubmitted: (_) => onSearch(),
      ),
    );
  }
}