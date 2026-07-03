import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';
import '../models/profile_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';
import '../utils/launch_helper.dart';
import '../widgets/footer.dart';
import '../widgets/nav_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);
    final isMobile = Responsive.isMobile(context);
    final profile = defaultProfile;

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: const NavBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: Responsive.pagePadding(context),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  const _BackToPortfolioLink(),
                  const SizedBox(height: 24),
                  const _TypewriterLabel(text: 'CURRICULUM VITAE'),
                  const SizedBox(height: 20),
                  isMobile
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const _ProfileAvatar(size: 108),
                            const SizedBox(height: 20),
                            _NameBlock(profile: profile, isDesktop: isDesktop),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const _ProfileAvatar(size: 132),
                            const SizedBox(width: 28),
                            Expanded(
                                child: _NameBlock(
                                    profile: profile, isDesktop: isDesktop)),
                          ],
                        ),
                  const SizedBox(height: 22),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 680),
                    child: Text(profile.bio,
                        style: AppText.body(size: 15.5, height: 1.7)),
                  ),
                  const SizedBox(height: 36),
                  const _ContactRow(),
                  const SizedBox(height: 56),
                  isDesktop
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                                flex: 3, child: _SkillsBlock(profile: profile)),
                            const SizedBox(width: 56),
                            Expanded(
                                flex: 2, child: _SideBlock(profile: profile)),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _SkillsBlock(profile: profile),
                            const SizedBox(height: 44),
                            _SideBlock(profile: profile),
                          ],
                        ),
                  const SizedBox(height: 90),
                ],
              ),
            ),
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}

/// Name + title, extracted so it can sit beside or below the avatar
/// depending on screen size.
class _NameBlock extends StatelessWidget {
  final ProfileModel profile;
  final bool isDesktop;
  const _NameBlock({required this.profile, required this.isDesktop});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(profile.name,
            style: AppText.display(
                size: isDesktop ? 44 : 32, weight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(profile.title,
            style: AppText.body(size: 16, color: AppColors.textSecondary)),
      ],
    );
  }
}

/// Professional circular profile photo: gradient ring border, soft glow,
/// and a small "available" status dot in the corner.
/// Professional circular profile photo: gradient ring border, soft glow,
/// and a small "available" status dot in the corner. Uses the admin's
/// Cloudinary URL if set, otherwise falls back to a local asset, then to
/// a generic person icon.
class _ProfileAvatar extends StatelessWidget {
  final double size;
  const _ProfileAvatar({required this.size});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final photoUrl = Get.find<SettingsController>().contact.value.photoUrl;

      return SizedBox(
        width: size + 14,
        height: size + 14,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: size + 14,
              height: size + 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.accent, AppColors.indigo],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.25),
                    blurRadius: 32,
                    spreadRadius: -4,
                  ),
                ],
              ),
              padding: const EdgeInsets.all(4),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.bgPrimary,
                ),
                padding: const EdgeInsets.all(3),
                child: ClipOval(
                  child: photoUrl.isNotEmpty
                      ? Image.network(
                          photoUrl,
                          width: size,
                          height: size,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return Container(
                              width: size,
                              height: size,
                              color: AppColors.bgElevated,
                              alignment: Alignment.center,
                              child: const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: AppColors.accent),
                              ),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) =>
                              _fallback(size),
                        )
                      : _fallbackAsset(size),
                ),
              ),
            ),
            Positioned(
              right: 4,
              bottom: 4,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: AppColors.live,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.bgPrimary, width: 3),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _fallbackAsset(double size) {
    return Image.asset(
      'assets/images/profile/ali-ahmed.jpg',
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _fallback(size),
    );
  }

  Widget _fallback(double size) {
    return Container(
      width: size,
      height: size,
      color: AppColors.bgElevated,
      alignment: Alignment.center,
      child: Icon(Icons.person_rounded,
          size: size * 0.5, color: AppColors.textMuted),
    );
  }
}

/// Top-of-page "← Back to portfolio" link.
class _BackToPortfolioLink extends StatefulWidget {
  const _BackToPortfolioLink();

  @override
  State<_BackToPortfolioLink> createState() => _BackToPortfolioLinkState();
}

class _BackToPortfolioLinkState extends State<_BackToPortfolioLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          if (Navigator.of(context).canPop()) {
            Get.back();
          } else {
            Get.offAllNamed('/');
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.arrow_back_rounded,
              size: 16,
              color: _hover ? AppColors.accent : AppColors.textSecondary,
            ),
            const SizedBox(width: 8),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 180),
              style: AppText.body(
                size: 13.5,
                weight: FontWeight.w600,
                color: _hover ? AppColors.accent : AppColors.textSecondary,
              ),
              child: const Text('Back to portfolio'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Typewriter label — types the given text, holds 5s, deletes, loops.
class _TypewriterLabel extends StatefulWidget {
  final String text;
  const _TypewriterLabel({required this.text});

  @override
  State<_TypewriterLabel> createState() => _TypewriterLabelState();
}

class _TypewriterLabelState extends State<_TypewriterLabel> {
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
      for (int i = 0; i <= widget.text.length; i++) {
        if (!_alive) return;
        setState(() => _visibleText = widget.text.substring(0, i));
        await Future.delayed(const Duration(milliseconds: 70));
      }
      await Future.delayed(const Duration(seconds: 5));
      for (int i = widget.text.length; i >= 0; i--) {
        if (!_alive) return;
        setState(() => _visibleText = widget.text.substring(0, i));
        await Future.delayed(const Duration(milliseconds: 45));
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
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(_visibleText,
            style: AppText.mono(
                size: 12, color: AppColors.accent, letterSpacing: 2)),
        const SizedBox(width: 3),
        Opacity(
          opacity: _showCursor ? 1 : 0,
          child: Container(width: 7, height: 14, color: AppColors.accent),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final contact = Get.find<SettingsController>().contact.value;
      final chips = <Widget>[
        _HoverContactChip(
            faIcon: FontAwesomeIcons.whatsapp,
            text: contact.phone,
            onTap: () => LaunchHelper.whatsapp(contact.phone)),
        _HoverContactChip(
            icon: Icons.mail_outline_rounded,
            text: contact.email,
            onTap: () => LaunchHelper.email(contact.email)),
        _HoverContactChip(
            faIcon: FontAwesomeIcons.linkedin,
            text: contact.linkedin,
            onTap: () => LaunchHelper.url('https://${contact.linkedin}')),
      ];
      if (contact.githubUrl.trim().isNotEmpty) {
        chips.add(
          _HoverContactChip(
            faIcon: FontAwesomeIcons.github,
            text: 'GitHub',
            onTap: () => LaunchHelper.url(contact.githubUrl.trim()),
          ),
        );
      }
      chips.add(_HoverContactChip(
          icon: Icons.place_outlined,
          text: defaultProfile.location,
          onTap: null));

      return Wrap(spacing: 14, runSpacing: 12, children: chips);
    });
  }
}

class _HoverContactChip extends StatefulWidget {
  final IconData? icon;
  final FaIconData? faIcon;
  final String text;
  final VoidCallback? onTap;
  const _HoverContactChip(
      {this.icon, this.faIcon, required this.text, required this.onTap});

  @override
  State<_HoverContactChip> createState() => _HoverContactChipState();
}

class _HoverContactChipState extends State<_HoverContactChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final active = widget.onTap != null;
    final iconColor =
        _hover ? AppColors.accent : AppColors.accent.withOpacity(0.85);

    return MouseRegion(
      onEnter: active ? (_) => setState(() => _hover = true) : null,
      onExit: active ? (_) => setState(() => _hover = false) : null,
      cursor: active ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: _hover ? AppColors.bgElevated : AppColors.bgCard,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _hover
                  ? AppColors.accent.withOpacity(0.55)
                  : AppColors.border,
            ),
            boxShadow: _hover
                ? [
                    BoxShadow(
                      color: AppColors.accent.withOpacity(0.15),
                      blurRadius: 16,
                      spreadRadius: -2,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.faIcon != null)
                FaIcon(widget.faIcon, size: 14, color: iconColor)
              else
                Icon(widget.icon, size: 15, color: iconColor),
              const SizedBox(width: 8),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 200),
                style: AppText.body(
                    size: 13,
                    color: _hover
                        ? AppColors.textPrimary
                        : AppColors.textSecondary),
                child: Text(widget.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillsBlock extends StatelessWidget {
  final ProfileModel profile;
  const _SkillsBlock({required this.profile});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Technical Skills',
            style: AppText.display(size: 22, weight: FontWeight.w600)),
        const SizedBox(height: 24),
        ...profile.skillGroups.entries.map(
          (entry) => Padding(
            padding: const EdgeInsets.only(bottom: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.key.toUpperCase(),
                    style: AppText.mono(
                        size: 11.5,
                        color: AppColors.textMuted,
                        letterSpacing: 1.4)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: entry.value
                      .map((s) => _HoverSkillChip(label: s))
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _HoverSkillChip extends StatefulWidget {
  final String label;
  const _HoverSkillChip({required this.label});

  @override
  State<_HoverSkillChip> createState() => _HoverSkillChipState();
}

class _HoverSkillChipState extends State<_HoverSkillChip> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: _hover ? AppColors.bgElevated : Colors.transparent,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color:
                _hover ? AppColors.accent.withOpacity(0.55) : AppColors.border,
          ),
          boxShadow: _hover
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.12),
                    blurRadius: 12,
                    spreadRadius: -2,
                  ),
                ]
              : [],
        ),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: AppText.mono(
              size: 12,
              color: _hover ? AppColors.accent : AppColors.textSecondary),
          child: Text(widget.label),
        ),
      ),
    );
  }
}

class _SideBlock extends StatelessWidget {
  final ProfileModel profile;
  const _SideBlock({required this.profile});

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
          Text('CURRENT ROLE',
              style: AppText.mono(
                  size: 11, color: AppColors.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 8),
          Text(profile.currentRole,
              style: AppText.body(
                  size: 15,
                  color: AppColors.textPrimary,
                  weight: FontWeight.w600)),
          const SizedBox(height: 3),
          Text(profile.currentCompany,
              style: AppText.body(size: 13.5, color: AppColors.textSecondary)),
          const SizedBox(height: 26),
          Divider(color: AppColors.borderSoft),
          const SizedBox(height: 22),
          Text('Vision Tech Solutions',
              style: AppText.mono(
                  size: 11, color: AppColors.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 8),
          Text('CEO & Senior FLutter Developer at Vision Tech Solutions',
              style: AppText.body(size: 14, height: 1.6)),
          const SizedBox(height: 22),
          Text('EDUCATION',
              style: AppText.mono(
                  size: 11, color: AppColors.textMuted, letterSpacing: 1.5)),
          const SizedBox(height: 8),
          Text(profile.education, style: AppText.body(size: 14, height: 1.6)),
        ],
      ),
    );
  }
}
