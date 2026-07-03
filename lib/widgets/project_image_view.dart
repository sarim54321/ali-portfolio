import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// Renders a project screenshot — either a Cloudinary URL (new projects
/// added via Admin) or a local asset path (your original hardcoded
/// projects, if imported). Falls back to a labeled placeholder if the
/// image is missing or fails to load.
class ProjectImageView extends StatelessWidget {
  final String assetPath;
  final String label;
  final double borderRadius;
  final BoxFit fit;
  const ProjectImageView({
    super.key,
    required this.assetPath,
    this.label = '',
    this.borderRadius = 12,
    this.fit = BoxFit.cover,
  });

  bool get _isNetwork =>
      assetPath.startsWith('http://') || assetPath.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: _isNetwork
          ? Image.network(
              assetPath,
              fit: fit,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const Center(
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.accent),
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) =>
                  _Placeholder(label: label),
            )
          : Image.asset(
              assetPath,
              fit: fit,
              errorBuilder: (context, error, stackTrace) =>
                  _Placeholder(label: label),
            ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  final String label;
  const _Placeholder({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.bgElevated, AppColors.bgCard],
        ),
        border: Border.all(color: AppColors.border),
      ),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.phone_iphone_rounded,
              color: AppColors.textMuted, size: 28),
          const SizedBox(height: 10),
          Text(
            label.isEmpty ? 'screenshot' : label,
            textAlign: TextAlign.center,
            style: AppText.mono(size: 11, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}
