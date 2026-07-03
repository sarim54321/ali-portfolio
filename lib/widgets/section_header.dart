import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

class SectionHeader extends StatelessWidget {
  final String eyebrow;
  final String heading;
  final String? subheading;
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.heading,
    this.subheading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(width: 18, height: 1, color: AppColors.accent),
            const SizedBox(width: 10),
            Text(eyebrow.toUpperCase(),
                style: AppText.mono(size: 12, color: AppColors.accent, letterSpacing: 2)),
          ],
        ),
        const SizedBox(height: 14),
        Text(heading, style: AppText.display(size: 32, weight: FontWeight.w600)),
        if (subheading != null) ...[
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(subheading!, style: AppText.body(size: 16)),
          ),
        ],
      ],
    );
  }
}
