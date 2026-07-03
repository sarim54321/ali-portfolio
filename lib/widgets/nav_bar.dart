import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  const NavBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(76);

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bgPrimary,
        border: Border(bottom: BorderSide(color: AppColors.borderSoft)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: Responsive.pagePadding(context),
          child: SizedBox(
            height: 76,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Get.offAllNamed('/'),
                  child: Row(
                    children: [
                      Container(
                        width: 9,
                        height: 9,
                        decoration: const BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text('ali ahmed',
                          style: AppText.mono(
                              size: 15, color: AppColors.textPrimary)),
                    ],
                  ),
                ),
                if (!isMobile)
                  Row(
                    children: [
                      _NavLink(label: 'Home', route: '/'),
                      const SizedBox(width: 32),
                      // _NavLink(
                      //     label: 'Projects',
                      //     route: '/',
                      //     scrollToProjects: true),
                      //const SizedBox(width: 32),
                      _NavLink(label: 'About', route: '/about'),
                      const SizedBox(width: 32),
                      _NavLink(label: 'Admin', route: '/admin'),
                    ],
                  )
                else
                  IconButton(
                    onPressed: () => _showMobileMenu(context),
                    icon: const Icon(Icons.menu_rounded,
                        color: AppColors.textPrimary),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgSecondary,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MobileMenuItem(label: 'Home', route: '/'),
              _MobileMenuItem(label: 'About', route: '/about'),
              _MobileMenuItem(label: 'Admin', route: '/admin'),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final String route;
  final bool scrollToProjects;
  const _NavLink(
      {required this.label,
      required this.route,
      this.scrollToProjects = false});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => Get.toNamed(widget.route),
        child: Text(
          widget.label,
          style: AppText.body(
            size: 14.5,
            weight: FontWeight.w500,
            color: _hover ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _MobileMenuItem extends StatelessWidget {
  final String label;
  final String route;
  const _MobileMenuItem({required this.label, required this.route});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label,
          style: AppText.body(size: 16, color: AppColors.textPrimary)),
      onTap: () {
        Navigator.pop(context);
        Get.toNamed(route);
      },
    );
  }
}
