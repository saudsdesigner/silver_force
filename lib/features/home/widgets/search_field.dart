import 'package:material_ui/material_ui.dart';
import 'package:silver_force/core/constants/app_colors.dart';
import 'package:silver_force/core/constants/app_strings.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      textInputAction: TextInputAction.search,
      onChanged: onChanged,
      decoration: const InputDecoration(
        hintText: AppStrings.searchProducts,
        prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
        isDense: true,
      ),
    );
  }
}
