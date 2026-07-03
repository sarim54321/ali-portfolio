import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class TechChip extends StatelessWidget {
  final String label;
  final bool subtle;
  const TechChip({super.key, required this.label, this.subtle = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: subtle ? Colors.transparent : AppColors.bgElevated,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(label, style: AppText.mono(size: 12, color: AppColors.textSecondary)),
    );
  }
}
