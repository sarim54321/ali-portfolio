import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/project_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'project_image_view.dart';
import 'status_badge.dart';
import 'tech_chip.dart';
import 'dart:async';
import '../models/project_model.dart';

class ProjectCard extends StatefulWidget {
  final ProjectModel project;
  const ProjectCard({super.key, required this.project});

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Get.toNamed('/project/${p.id}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            color: AppColors.bgCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color:
                  _hover ? AppColors.accent.withOpacity(0.5) : AppColors.border,
            ),
            boxShadow: _hover
                ? [
                    BoxShadow(
                        color: AppColors.accent.withOpacity(0.08),
                        blurRadius: 24,
                        offset: const Offset(0, 10))
                  ]
                : [],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: _CardImageCarousel(images: p.images),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${p.id} · ${p.version}',
                                style: AppText.mono(
                                    size: 11, color: AppColors.textMuted),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(p.name,
                            style: AppText.display(
                                size: 19, weight: FontWeight.w600),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 4),
                        Text(p.title,
                            style: AppText.body(
                                size: 13, color: AppColors.textSecondary),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 10),
                        Text(p.shortDescription,
                            style: AppText.body(size: 13.5),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: p.techStack
                              .take(4)
                              .map((t) => TechChip(label: t))
                              .toList(),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            StatusBadge(status: p.status),
                            AnimatedSlide(
                              duration: const Duration(milliseconds: 150),
                              offset:
                                  _hover ? const Offset(0.1, 0) : Offset.zero,
                              child: const Icon(Icons.arrow_outward_rounded,
                                  size: 18, color: AppColors.accent),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CardImageCarousel extends StatefulWidget {
  final List<ProjectImage> images;
  const _CardImageCarousel({required this.images});

  @override
  State<_CardImageCarousel> createState() => _CardImageCarouselState();
}

class _CardImageCarouselState extends State<_CardImageCarousel> {
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.images.length > 1) {
      _timer = Timer.periodic(const Duration(seconds: 2), (_) {
        if (!mounted) return;
        setState(() => _index = (_index + 1) % widget.images.length);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(color: AppColors.bgElevated);
    }
    return Container(
      color: AppColors.bgElevated,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: ProjectImageView(
          key: ValueKey(widget.images[_index].assetPath),
          assetPath: widget.images[_index].assetPath,
          label: widget.images[_index].label,
          borderRadius: 0,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
