import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/project_controller.dart';
import '../models/project_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';
import '../widgets/footer.dart';
import '../widgets/nav_bar.dart';
import '../widgets/project_image_view.dart';
import '../widgets/status_badge.dart';
import '../widgets/tech_chip.dart';
import '../utils/launch_helper.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final id = Get.parameters['id'];
    final controller = Get.find<ProjectController>();

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: const NavBar(),
      body: Obx(() {
        final project = id == null ? null : controller.byId(id);
        if (project == null) {
          return const _NotFound();
        }
        return SingleChildScrollView(
          child: Padding(
            padding: Responsive.pagePadding(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 36),
                _BackLink(),
                const SizedBox(height: 28),
                _Header(project: project),
                const SizedBox(height: 40),
                _Gallery(project: project),
                const SizedBox(height: 48),
                _ContentLayout(project: project),
                const SizedBox(height: 90),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _NotFound extends StatelessWidget {
  const _NotFound();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('404', style: AppText.display(size: 48)),
          const SizedBox(height: 12),
          Text('Project not found.', style: AppText.body(size: 15)),
          const SizedBox(height: 20),
          TextButton(
            onPressed: () => Get.offAllNamed('/'),
            child: Text('← Back home',
                style: AppText.body(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }
}

class _BackLink extends StatelessWidget {
  const _BackLink();

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Get.back(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.arrow_back_rounded,
                size: 16, color: AppColors.textSecondary),
            const SizedBox(width: 8),
            Text('Back to projects',
                style:
                    AppText.body(size: 13.5, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final ProjectModel project;
  const _Header({required this.project});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('${project.id} · ${project.version} · ${project.year}',
            style: AppText.mono(size: 12.5, color: AppColors.textMuted)),
        const SizedBox(height: 14),
        Text(project.name,
            style: AppText.display(
                size: isMobile ? 32 : 46, weight: FontWeight.w700)),
        const SizedBox(height: 8),
        Text(project.title,
            style: AppText.body(
                size: isMobile ? 16 : 18, color: AppColors.textSecondary)),
        const SizedBox(height: 18),
        Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [StatusBadge(status: project.status)]),
      ],
    );
  }
}

class _Gallery extends StatelessWidget {
  final ProjectModel project;
  const _Gallery({required this.project});

  @override
  Widget build(BuildContext context) {
    if (project.images.isEmpty) {
      return const SizedBox.shrink();
    }
    final isMobile = Responsive.isMobile(context);
    final height = isMobile ? 320.0 : 420.0;
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: project.images.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final image = project.images[index];
          return _AutoSizedGalleryTile(
            assetPath: image.assetPath,
            label: image.label,
            height: height,
            onTap: () => _openFullScreen(context, project.images, index),
          );
        },
      ),
    );
  }

  void _openFullScreen(
      BuildContext context, List<ProjectImage> images, int initialIndex) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black,
        pageBuilder: (context, animation, secondaryAnimation) => FadeTransition(
          opacity: animation,
          child: _FullScreenGallery(images: images, initialIndex: initialIndex),
        ),
      ),
    );
  }
}

/// A gallery thumbnail whose WIDTH adapts to the image's real aspect
/// ratio, so a tall mobile screenshot renders narrow (phone-shaped) and
/// a wide desktop/PC screenshot renders wide (landscape-shaped) — instead
/// of every image being forced into one fixed mobile-shaped box.
class _AutoSizedGalleryTile extends StatefulWidget {
  final String assetPath;
  final String label;
  final double height;
  final VoidCallback onTap;
  const _AutoSizedGalleryTile({
    required this.assetPath,
    required this.label,
    required this.height,
    required this.onTap,
  });

  @override
  State<_AutoSizedGalleryTile> createState() => _AutoSizedGalleryTileState();
}

class _AutoSizedGalleryTileState extends State<_AutoSizedGalleryTile> {
  double? _aspectRatio;
  ImageStream? _stream;
  late final ImageStreamListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = ImageStreamListener(_onImageLoaded, onError: (_, __) {
      if (mounted) setState(() => _aspectRatio = 9 / 16);
    });
    _resolveImage();
  }

  void _resolveImage() {
    final isNetwork = widget.assetPath.startsWith('http://') ||
        widget.assetPath.startsWith('https://');
    final provider = isNetwork
        ? NetworkImage(widget.assetPath)
        : AssetImage(widget.assetPath) as ImageProvider;
    _stream = provider.resolve(const ImageConfiguration());
    _stream!.addListener(_listener);
  }

  void _onImageLoaded(ImageInfo info, bool _) {
    final w = info.image.width.toDouble();
    final h = info.image.height.toDouble();
    if (mounted && h > 0) {
      setState(() => _aspectRatio = w / h);
    }
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ratio = _aspectRatio ?? (9 / 16);
    final rawWidth = widget.height * ratio;
    final width = rawWidth.clamp(160.0, widget.height * 1.9);

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: widget.onTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.bgElevated,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ProjectImageView(
                        assetPath: widget.assetPath,
                        label: widget.label,
                        fit: BoxFit.contain,
                      ),
                      Positioned(
                        right: 8,
                        bottom: 8,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.45),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(Icons.zoom_out_map_rounded,
                              size: 14, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          if (widget.label.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(widget.label,
                style: AppText.mono(size: 11.5, color: AppColors.textMuted)),
          ],
        ],
      ),
    );
  }
}

/// Full-screen image viewer with pinch/scroll-to-zoom, swipe between all
/// of the project's images, a close button, and an image counter.
class _FullScreenGallery extends StatefulWidget {
  final List<ProjectImage> images;
  final int initialIndex;
  const _FullScreenGallery({required this.images, required this.initialIndex});

  @override
  State<_FullScreenGallery> createState() => _FullScreenGalleryState();
}

class _FullScreenGalleryState extends State<_FullScreenGallery> {
  late final PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: widget.images.length,
              onPageChanged: (i) => setState(() => _currentIndex = i),
              itemBuilder: (context, index) {
                final image = widget.images[index];
                return Center(
                  child: InteractiveViewer(
                    minScale: 1,
                    maxScale: 5,
                    child: ProjectImageView(
                      assetPath: image.assetPath,
                      label: image.label,
                      fit: BoxFit.contain,
                      borderRadius: 0,
                    ),
                  ),
                );
              },
            ),
            Positioned(
              top: 12,
              right: 12,
              child: _CircleIconButton(
                icon: Icons.close_rounded,
                onTap: () => Navigator.of(context).pop(),
              ),
            ),
            if (widget.images.length > 1)
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${_currentIndex + 1} / ${widget.images.length}',
                      style: AppText.mono(size: 12.5, color: Colors.white),
                    ),
                  ),
                ),
              ),
            if (widget.images[_currentIndex].label.isNotEmpty)
              Positioned(
                bottom: widget.images.length > 1 ? 56 : 20,
                left: 0,
                right: 0,
                child: Center(
                  child: Text(
                    widget.images[_currentIndex].label,
                    style: AppText.body(size: 13, color: Colors.white70),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.55),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
      ),
    );
  }
}

class _ContentLayout extends StatelessWidget {
  final ProjectModel project;
  const _ContentLayout({required this.project});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final left = _LeftColumn(project: project);
    final right = _RightColumn(project: project);

    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [left, const SizedBox(height: 44), right],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: left),
        const SizedBox(width: 56),
        Expanded(flex: 2, child: right),
      ],
    );
  }
}

class _LeftColumn extends StatelessWidget {
  final ProjectModel project;
  const _LeftColumn({required this.project});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _BlockTitle('Overview'),
        const SizedBox(height: 14),
        Text(project.fullDescription,
            style: AppText.body(size: 15.5, height: 1.7)),
        const SizedBox(height: 40),
        _BlockTitle('Key Features'),
        const SizedBox(height: 14),
        ...project.keyFeatures.map((f) => _FeatureRow(text: f)),
        const SizedBox(height: 40),
        _BlockTitle("What's Next"),
        const SizedBox(height: 14),
        Text(project.futurePlans, style: AppText.body(size: 15, height: 1.7)),
      ],
    );
  }
}

class _RightColumn extends StatelessWidget {
  final ProjectModel project;
  const _RightColumn({required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _MetaRow(label: 'Category', value: project.category),
          _MetaRow(label: 'Role', value: project.workType),
          _MetaRow(label: 'Backend', value: project.backend),
          _MetaRow(label: 'Build Time', value: project.completionTime),
          _MetaRow(label: 'Year', value: project.year),
          const SizedBox(height: 8),
          Divider(color: AppColors.borderSoft),
          const SizedBox(height: 16),
          Text('TECH STACK',
              style: AppText.mono(
                  size: 11, color: AppColors.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 12),
          Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  project.techStack.map((t) => TechChip(label: t)).toList()),
          const SizedBox(height: 22),
          Divider(color: AppColors.borderSoft),
          const SizedBox(height: 18),
          if (project.liveUrl.trim().isNotEmpty)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => LaunchHelper.url(project.liveUrl.trim()),
                icon: const Icon(Icons.open_in_new_rounded, size: 18),
                label: Text(
                  'Visit Site',
                  style: AppText.body(
                      size: 14,
                      weight: FontWeight.w700,
                      color: AppColors.bgPrimary),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: AppColors.bgPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            )
          else
            Row(
              children: [
                const Icon(Icons.visibility_outlined,
                    size: 16, color: AppColors.textMuted),
                const SizedBox(width: 8),
                Text('View Only',
                    style: AppText.body(size: 13, color: AppColors.textMuted)),
              ],
            ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  const _MetaRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    if (value.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(),
              style: AppText.mono(
                  size: 10.5, color: AppColors.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 5),
          Text(value,
              style: AppText.body(size: 14.5, color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}

class _BlockTitle extends StatelessWidget {
  final String text;
  const _BlockTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: AppText.display(size: 20, weight: FontWeight.w600));
  }
}

class _FeatureRow extends StatelessWidget {
  final String text;
  const _FeatureRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 4),
            child: Icon(Icons.check_rounded, size: 16, color: AppColors.accent),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: AppText.body(size: 14.5))),
        ],
      ),
    );
  }
}
