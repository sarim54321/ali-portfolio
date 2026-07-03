import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/project_controller.dart';
import '../models/profile_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';
import '../utils/launch_helper.dart';
import '../widgets/footer.dart';
import '../widgets/nav_bar.dart';
import '../widgets/project_card.dart';
import '../widgets/section_header.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../controllers/settings_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProjectController controller = Get.find<ProjectController>();
  final GlobalKey _projectsKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: const NavBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _Hero(projectsKey: _projectsKey),
            const SizedBox(height: 90),
            Padding(
              key: _projectsKey,
              padding: Responsive.pagePadding(context),
              child: SectionHeader(
                eyebrow: 'Selected Work',
                heading: 'Shipped projects',
                subheading:
                    'A handful of production builds — each one shipped end '
                    'to end: UI, state management, backend, and release.',
              ),
            ),
            const SizedBox(height: 36),
            Padding(
              padding: Responsive.pagePadding(context),
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 80),
                    child: Center(
                        child:
                            CircularProgressIndicator(color: AppColors.accent)),
                  );
                }
                final columns = Responsive.projectGridColumns(context);
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.projects.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 22,
                    mainAxisSpacing: 22,
                    childAspectRatio: columns == 1 ? 0.92 : 0.82,
                  ),
                  itemBuilder: (context, index) =>
                      ProjectCard(project: controller.projects[index]),
                );
              }),
            ),
            const SizedBox(height: 100),
            Padding(
              padding: Responsive.pagePadding(context),
              child: const SectionHeader(
                eyebrow: 'Expertise',
                heading: 'Technical Skills',
                subheading: 'Tools and technologies I use every day.',
              ),
            ),
            const SizedBox(height: 36),
            Padding(
              padding: Responsive.pagePadding(context),
              child: const _SkillsGrid(),
            ),
            const SizedBox(height: 100),
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  final GlobalKey projectsKey;
  const _Hero({required this.projectsKey});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        Responsive.pagePadding(context).horizontal / 2,
        isMobile ? 56 : 96,
        Responsive.pagePadding(context).horizontal / 2,
        0,
      ),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.85, -0.6),
          radius: 1.1,
          colors: [Color(0xFF152038), AppColors.bgPrimary],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _TypewriterPrompt(),
          const SizedBox(height: 22),
          Text(
            defaultProfile.name,
            style: AppText.display(
                size: isMobile ? 42 : 68, weight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ShaderMask(
            shaderCallback: (rect) => const LinearGradient(
              colors: [AppColors.accent, AppColors.indigo],
            ).createShader(rect),
            child: Text(
              defaultProfile.title,
              style: AppText.display(
                size: isMobile ? 20 : 26,
                weight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 22),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Text(defaultProfile.bio,
                style: AppText.body(size: 16, height: 1.65)),
          ),
          const SizedBox(height: 34),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              _AnimatedButton(
                label: 'View Projects',
                filled: true,
                onTap: () {
                  final ctx = projectsKey.currentContext;
                  if (ctx != null) {
                    Scrollable.ensureVisible(
                      ctx,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
              _AnimatedButton(
                label: 'About',
                filled: false,
                onTap: () => Get.toNamed('/about'),
              ),
              Obx(() {
                final contact = Get.find<SettingsController>().contact.value;
                return _AnimatedButton(
                  label: 'Email Me',
                  filled: false,
                  onTap: () => LaunchHelper.email(contact.email),
                );
              }),
              Obx(() {
                final contact = Get.find<SettingsController>().contact.value;
                return _AnimatedButton(
                  label: 'Hire Me',
                  filled: false,
                  icon: const FaIcon(FontAwesomeIcons.whatsapp),
                  onTap: () => LaunchHelper.whatsapp(
                    contact.phone,
                    message: "Hi Ali, I'd like to talk about a project.",
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: 54),
          _StatsRow(isMobile: isMobile),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

/// Terminal-style typewriter: types "whoami" letter by letter, holds for
/// 5 seconds, deletes it, then loops. Cursor blinks continuously.
class _TypewriterPrompt extends StatefulWidget {
  const _TypewriterPrompt();

  @override
  State<_TypewriterPrompt> createState() => _TypewriterPromptState();
}

class _TypewriterPromptState extends State<_TypewriterPrompt> {
  static const String _fullText = 'WhoAmI';
  String _visibleText = '';
  bool _showCursor = true;
  Timer? _cursorTimer;
  bool _alive = true;

  @override
  void initState() {
    super.initState();
    _cursorTimer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (mounted) setState(() => _showCursor = !_showCursor);
    });
    _loop();
  }

  Future<void> _loop() async {
    while (_alive) {
      for (int i = 0; i <= _fullText.length; i++) {
        if (!_alive) return;
        setState(() => _visibleText = _fullText.substring(0, i));
        await Future.delayed(const Duration(milliseconds: 150));
      }
      await Future.delayed(const Duration(seconds: 5));
      for (int i = _fullText.length; i >= 0; i--) {
        if (!_alive) return;
        setState(() => _visibleText = _fullText.substring(0, i));
        await Future.delayed(const Duration(milliseconds: 80));
      }
      await Future.delayed(const Duration(milliseconds: 400));
    }
  }

  @override
  void dispose() {
    _alive = false;
    _cursorTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('ali@flutter',
            style: AppText.mono(size: 14, color: AppColors.accent)),
        Text(':~\$ ',
            style: AppText.mono(size: 14, color: AppColors.textMuted)),
        Text(_visibleText,
            style: AppText.mono(size: 14, color: AppColors.textMuted)),
        const SizedBox(width: 2),
        Opacity(
          opacity: _showCursor ? 1 : 0,
          child: Container(width: 8, height: 16, color: AppColors.accent),
        ),
      ],
    );
  }
}

/// Stat cards (Projects Completed, CGPA, Experience, Technologies).
/// Each card glows with the accent color on hover.
class _StatsRow extends StatelessWidget {
  final bool isMobile;
  const _StatsRow({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final stats = [
      ('🚀', '03', 'Production apps'),
      ('🎓', '3.5', 'CGPA / 4.0'),
      ('💼', '1+', 'Year experience'),
      ('🛠️', '7+', 'Technologies'),
    ];
    //final width = MediaQuery.of(context).size.width;
    final columns = isMobile ? 2 : 4;
    final ratio = isMobile ? 1.35 : 2.1;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stats.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: ratio,
      ),
      itemBuilder: (context, index) {
        final s = stats[index];
        return _HoverStatCard(emoji: s.$1, value: s.$2, label: s.$3);
      },
    );
  }
}

class _HoverStatCard extends StatefulWidget {
  final String emoji;
  final String value;
  final String label;
  const _HoverStatCard(
      {required this.emoji, required this.value, required this.label});

  @override
  State<_HoverStatCard> createState() => _HoverStatCardState();
}

class _HoverStatCardState extends State<_HoverStatCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _hover ? AppColors.bgElevated : AppColors.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                _hover ? AppColors.accent.withOpacity(0.55) : AppColors.border,
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.15),
                    blurRadius: 24,
                    spreadRadius: -4,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 220),
              scale: _hover ? 1.15 : 1.0,
              child: Text(widget.emoji, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(height: 8),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 220),
              style: AppText.display(
                size: 20,
                weight: FontWeight.w700,
                color: _hover ? AppColors.accent : AppColors.textPrimary,
              ),
              child: Text(widget.value,
                  maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
            const SizedBox(height: 3),
            Text(
              widget.label,
              style: AppText.body(size: 12, color: AppColors.textMuted),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Technical Skills grid — same hover glow treatment as stats, with a
/// subtle teal→indigo gradient wash on hover to feel related but distinct.
class _SkillsGrid extends StatelessWidget {
  const _SkillsGrid();

  @override
  Widget build(BuildContext context) {
    final skills = [
      ('📱', 'Flutter', 'Mobile & Web'),
      ('💻', 'Dart', 'Language'),
      ('🔥', 'Firebase', 'Backend'),
      ('⚙️', 'GetX', 'State Management'),
      ('🤖', 'TFLite', 'On-Device ML'),
      ('🔗', 'REST APIs', 'Integration'),
      ('📦', 'Git & GitHub', 'Version Control'),
      ('🏗️', 'Clean Arch', 'Architecture'),
    ];
    final isMobile = Responsive.isMobile(context);
    final columns = isMobile ? 2 : 4;
    final ratio = isMobile ? 1.25 : 1.8;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: skills.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: ratio,
      ),
      itemBuilder: (context, index) {
        final s = skills[index];
        return _HoverSkillCard(emoji: s.$1, name: s.$2, tag: s.$3);
      },
    );
  }
}

class _HoverSkillCard extends StatefulWidget {
  final String emoji;
  final String name;
  final String tag;
  const _HoverSkillCard(
      {required this.emoji, required this.name, required this.tag});

  @override
  State<_HoverSkillCard> createState() => _HoverSkillCardState();
}

class _HoverSkillCardState extends State<_HoverSkillCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: _hover
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.accent.withOpacity(0.10),
                    AppColors.indigo.withOpacity(0.10),
                  ],
                )
              : null,
          color: _hover ? null : AppColors.bgCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                _hover ? AppColors.accent.withOpacity(0.55) : AppColors.border,
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.15),
                    blurRadius: 22,
                    spreadRadius: -4,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 220),
              scale: _hover ? 1.15 : 1.0,
              child: Text(widget.emoji, style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(height: 12),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 220),
              style: AppText.display(
                size: 15.5,
                weight: FontWeight.w600,
                color: _hover ? AppColors.accent : AppColors.textPrimary,
              ),
              child: Text(widget.name),
            ),
            const SizedBox(height: 3),
            Text(widget.tag,
                style: AppText.body(size: 12, color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}

/// Hero action button (View Projects / About / Email Me / Hire Me).
/// Animates through 3 states:
///  - idle: filled = solid accent bg, outline = transparent w/ border
///  - hover: brightens / border turns accent + soft glow
///  - pressed (tap-down): scales down slightly + deepens color, so every
///    click gives a visible color/press response.
class _AnimatedButton extends StatefulWidget {
  final String label;
  final bool filled;
  final VoidCallback onTap;
  final Widget? icon;
  const _AnimatedButton({
    required this.label,
    required this.filled,
    required this.onTap,
    this.icon,
  });

  @override
  State<_AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<_AnimatedButton> {
  bool _hover = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    final Color borderColor;
    final List<BoxShadow> shadow;

    if (widget.filled) {
      bg = _pressed
          ? AppColors.accentDim
          : (_hover ? AppColors.accent.withOpacity(0.92) : AppColors.accent);
      fg = AppColors.bgPrimary;
      borderColor = Colors.transparent;
      shadow = (_hover || _pressed)
          ? [
              BoxShadow(
                color: AppColors.accent.withOpacity(0.35),
                blurRadius: 20,
                spreadRadius: -2,
                offset: const Offset(0, 6),
              ),
            ]
          : [];
    } else {
      bg = _pressed
          ? AppColors.accent.withOpacity(0.16)
          : (_hover ? AppColors.accent.withOpacity(0.08) : Colors.transparent);
      fg = (_hover || _pressed) ? AppColors.accent : AppColors.textPrimary;
      borderColor = (_hover || _pressed) ? AppColors.accent : AppColors.border;
      shadow = (_hover || _pressed)
          ? [
              BoxShadow(
                color: AppColors.accent.withOpacity(0.18),
                blurRadius: 18,
                spreadRadius: -4,
                offset: const Offset(0, 6),
              ),
            ]
          : [];
    }

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() {
        _hover = false;
        _pressed = false;
      }),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 120),
          scale: _pressed ? 0.96 : 1.0,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: borderColor),
              boxShadow: shadow,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.icon != null) ...[
                  IconTheme(
                    data: IconThemeData(size: 16, color: fg),
                    child: widget.icon!,
                  ),
                  const SizedBox(width: 8),
                ],
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 180),
                  style: AppText.body(
                      size: 14.5, weight: FontWeight.w600, color: fg),
                  child: Text(widget.label),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
