import 'package:flutter/material.dart';
import '../models/profile_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';
import '../utils/launch_helper.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.bgSecondary,
        border: Border(top: BorderSide(color: AppColors.borderSoft)),
      ),
      padding: EdgeInsets.symmetric(
        vertical: 40,
        horizontal: Responsive.pagePadding(context).horizontal / 2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment:
                isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Let's build something.",
                  style: AppText.display(size: 22, weight: FontWeight.w600)),
              if (isMobile) const SizedBox(height: 18),
              Obx(() {
                final contact = Get.find<SettingsController>().contact.value;
                return Wrap(
                  spacing: 24,
                  runSpacing: 12,
                  children: [
                    _FooterLink(
                        text: contact.email,
                        onTap: () => LaunchHelper.email(contact.email)),
                    _FooterLink(
                        text: contact.phone,
                        onTap: () => LaunchHelper.whatsapp(contact.phone)),
                    _FooterLink(
                        text: contact.linkedin,
                        onTap: () =>
                            LaunchHelper.url('https://${contact.linkedin}')),
                  ],
                );
              }),
            ],
          ),
          const SizedBox(height: 28),
          Divider(color: AppColors.borderSoft),
          const SizedBox(height: 16),
          Text(
            '© ${DateTime.now().year} Ali Ahmed · Built with Flutter',
            style: AppText.mono(size: 12, color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  const _FooterLink({required this.text, required this.onTap});

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.text,
          style: AppText.body(
            size: 14,
            color: _hover ? AppColors.accent : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}
