import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/admin_auth_controller.dart';
import '../controllers/project_controller.dart';
import '../controllers/settings_controller.dart';
import '../models/contact_settings_model.dart';
import '../models/project_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../theme/app_theme.dart';
import '../widgets/nav_bar.dart';
import '../widgets/project_form_sheet.dart';
import '../widgets/status_badge.dart';
import '../widgets/tech_chip.dart';
import 'admin_login_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AdminAuthController>();

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      appBar: const NavBar(),
      body: Obx(() {
        if (!auth.isLoggedIn) {
          return const AdminLoginScreen();
        }
        return const _AdminDashboard();
      }),
    );
  }
}

class _AdminDashboard extends StatelessWidget {
  const _AdminDashboard();

  @override
  Widget build(BuildContext context) {
    final projectController = Get.find<ProjectController>();
    final auth = Get.find<AdminAuthController>();

    return Scaffold(
      backgroundColor: AppColors.bgPrimary,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.accent,
        foregroundColor: AppColors.bgPrimary,
        icon: const Icon(Icons.add_rounded),
        label: Text('Add Project',
            style: AppText.body(
                size: 14, weight: FontWeight.w700, color: AppColors.bgPrimary)),
        onPressed: () async {
          final result = await showProjectForm(context);
          if (result != null) await projectController.addProject(result);
        },
      ),
      body: SingleChildScrollView(
        padding: Responsive.pagePadding(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Manage Portfolio',
                          style: AppText.display(
                              size: 30, weight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(
                          'Add, edit, or remove projects. Changes go live instantly.',
                          style: AppText.body(size: 14.5)),
                    ],
                  ),
                ),
                TextButton.icon(
                  onPressed: () => auth.logout(),
                  icon: const Icon(Icons.logout_rounded,
                      size: 18, color: AppColors.textMuted),
                  label: Text('Sign Out',
                      style:
                          AppText.body(size: 13, color: AppColors.textMuted)),
                ),
              ],
            ),
            const SizedBox(height: 32),
            const _ContactSettingsCard(),
            const SizedBox(height: 40),
            Row(
              children: [
                Text('Projects',
                    style: AppText.display(size: 20, weight: FontWeight.w600)),
                const Spacer(),
                Obx(() => projectController.projects.isEmpty
                    ? TextButton.icon(
                        onPressed: () =>
                            _confirmImport(context, projectController),
                        icon: const Icon(Icons.file_download_outlined,
                            size: 17, color: AppColors.accent),
                        label: Text('Import Default Projects',
                            style: AppText.body(
                                size: 13, color: AppColors.accent)),
                      )
                    : const SizedBox.shrink()),
              ],
            ),
            const SizedBox(height: 16),
            Obx(() {
              if (projectController.isLoading.value) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 60),
                  child: Center(
                      child:
                          CircularProgressIndicator(color: AppColors.accent)),
                );
              }
              if (projectController.projects.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Text(
                      'No projects yet. Tap "Add Project" or import your defaults above.',
                      style: AppText.body(size: 14)),
                );
              }
              return Column(
                children: projectController.projects
                    .map((p) =>
                        _AdminRow(project: p, controller: projectController))
                    .toList(),
              );
            }),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  void _confirmImport(BuildContext context, ProjectController controller) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.bgCard,
        title: Text('Import default projects?',
            style: AppText.display(size: 18, weight: FontWeight.w600)),
        content: Text(
            'Adds your original 3 portfolio projects to Firestore. Safe to do once.',
            style: AppText.body(size: 14)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel',
                  style: AppText.body(color: AppColors.textSecondary))),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await controller.importSeedProjects();
            },
            child: Text('Import', style: AppText.body(color: AppColors.accent)),
          ),
        ],
      ),
    );
  }
}

class _ContactSettingsCard extends StatefulWidget {
  const _ContactSettingsCard();

  @override
  State<_ContactSettingsCard> createState() => _ContactSettingsCardState();
}

class _ContactSettingsCardState extends State<_ContactSettingsCard> {
  late final TextEditingController _phone;
  late final TextEditingController _email;
  late final TextEditingController _linkedin;
  late final TextEditingController _photoUrl;
  late final TextEditingController _githubUrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final c = Get.find<SettingsController>().contact.value;
    _phone = TextEditingController(text: c.phone);
    _email = TextEditingController(text: c.email);
    _linkedin = TextEditingController(text: c.linkedin);
    _photoUrl = TextEditingController(text: c.photoUrl);
    _githubUrl = TextEditingController(text: c.githubUrl);
  }

  @override
  void dispose() {
    _phone.dispose();
    _email.dispose();
    _linkedin.dispose();
    _photoUrl.dispose();
    _githubUrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await Get.find<SettingsController>().updateContact(
      ContactSettingsModel(
        phone: _phone.text.trim(),
        email: _email.text.trim(),
        linkedin: _linkedin.text.trim(),
        photoUrl: _photoUrl.text.trim(),
        githubUrl: _githubUrl.text.trim(),
      ),
    );
    setState(() => _saving = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Contact info updated.',
                style: AppText.body(size: 13, color: AppColors.bgPrimary)),
            backgroundColor: AppColors.accent),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Contact Settings',
              style: AppText.display(size: 18, weight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(
              'Updates your phone (WhatsApp), email, and LinkedIn across the site.',
              style: AppText.body(size: 13)),
          const SizedBox(height: 18),
          Flex(
            direction: isMobile ? Axis.vertical : Axis.horizontal,
            children: [
              Expanded(
                  child: Padding(
                      padding: EdgeInsets.only(
                          right: isMobile ? 0 : 12, bottom: isMobile ? 12 : 0),
                      child: _field(_phone, 'Phone / WhatsApp'))),
              Expanded(
                  child: Padding(
                      padding: EdgeInsets.only(
                          right: isMobile ? 0 : 12, bottom: isMobile ? 12 : 0),
                      child: _field(_email, 'Email'))),
              Expanded(child: _field(_linkedin, 'LinkedIn')),
            ],
          ),
          const SizedBox(height: 14),
          _field(
              _githubUrl, 'GitHub URL (e.g. https://github.com/yourusername)'),
          const SizedBox(height: 14),
          _field(_photoUrl, 'Profile Photo URL (paste Cloudinary link here)'),
          const SizedBox(height: 14),
          _field(_photoUrl, 'Profile Photo URL (paste Cloudinary link here)'),
          if (_photoUrl.text.trim().isNotEmpty) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                ClipOval(
                  child: Image.network(
                    _photoUrl.text.trim(),
                    width: 56,
                    height: 56,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 56,
                      height: 56,
                      color: AppColors.bgElevated,
                      alignment: Alignment.center,
                      child: const Icon(Icons.broken_image_outlined,
                          size: 20, color: AppColors.textMuted),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text('Preview',
                    style:
                        AppText.body(size: 12.5, color: AppColors.textMuted)),
              ],
            ),
          ],
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: _saving ? null : _save,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                padding:
                    const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              child: _saving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.bgPrimary))
                  : Text('Save',
                      style: AppText.body(
                          size: 13.5,
                          weight: FontWeight.w700,
                          color: AppColors.bgPrimary)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(TextEditingController c, String label) {
    return TextField(
      controller: c,
      style: AppText.body(size: 14, color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppText.body(size: 13, color: AppColors.textMuted),
        filled: true,
        fillColor: AppColors.bgElevated,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.accent)),
      ),
    );
  }
}

class _AdminRow extends StatelessWidget {
  final ProjectModel project;
  final ProjectController controller;
  const _AdminRow({required this.project, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(project.name,
                          style: AppText.display(
                              size: 17, weight: FontWeight.w600),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ),
                    const SizedBox(width: 10),
                    StatusBadge(status: project.status),
                  ],
                ),
                const SizedBox(height: 4),
                Text('${project.category} · ${project.images.length} image(s)',
                    style:
                        AppText.mono(size: 11.5, color: AppColors.textMuted)),
                const SizedBox(height: 10),
                Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: project.techStack
                        .take(5)
                        .map((t) => TechChip(label: t))
                        .toList()),
              ],
            ),
          ),
          SizedBox(width: isMobile ? 0 : 16, height: isMobile ? 16 : 0),
          Row(
            children: [
              OutlinedButton(
                onPressed: () async {
                  final result =
                      await showProjectForm(context, existing: project);
                  if (result != null) await controller.updateProject(result);
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Text('Edit',
                    style: AppText.body(size: 13, weight: FontWeight.w600)),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: () => _confirmDelete(context),
                icon: const Icon(Icons.delete_outline_rounded,
                    color: Colors.redAccent, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.bgCard,
        title: Text('Delete "${project.name}"?',
            style: AppText.display(size: 17, weight: FontWeight.w600)),
        content:
            Text('This removes it permanently.', style: AppText.body(size: 14)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel',
                  style: AppText.body(color: AppColors.textSecondary))),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await controller.deleteProject(project.id);
            },
            child: Text('Delete', style: AppText.body(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }
}
