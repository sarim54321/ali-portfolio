import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/project_model.dart';
import '../services/cloudinary_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'project_image_view.dart';

Future<ProjectModel?> showProjectForm(
  BuildContext context, {
  ProjectModel? existing,
}) {
  return showModalBottomSheet<ProjectModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    isDismissible: false,
    enableDrag: false,
    builder: (context) => _ProjectFormSheet(existing: existing),
  );
}

class _ProjectFormSheet extends StatefulWidget {
  final ProjectModel? existing;
  const _ProjectFormSheet({this.existing});

  @override
  State<_ProjectFormSheet> createState() => _ProjectFormSheetState();
}

class _ProjectFormSheetState extends State<_ProjectFormSheet> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _title;
  late final TextEditingController _shortDesc;
  late final TextEditingController _fullDesc;
  late final TextEditingController _techStack;
  late final TextEditingController _backend;
  late final TextEditingController _workType;
  late final TextEditingController _category;
  late final TextEditingController _completionTime;
  late final TextEditingController _year;
  late final TextEditingController _futurePlans;
  late final TextEditingController _keyFeatures;
  late final TextEditingController _liveUrl;
  late final TextEditingController _sourceUrl;
  late final TextEditingController _version;

  late ProjectStatus _status;
  List<ProjectImage> _existingImages = [];
  final List<XFile> _newImages = [];
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _name = TextEditingController(text: e?.name ?? '');
    _title = TextEditingController(text: e?.title ?? '');
    _shortDesc = TextEditingController(text: e?.shortDescription ?? '');
    _fullDesc = TextEditingController(text: e?.fullDescription ?? '');
    _techStack = TextEditingController(text: e?.techStack.join(', ') ?? '');
    _backend = TextEditingController(text: e?.backend ?? '');
    _workType = TextEditingController(text: e?.workType ?? '');
    _category = TextEditingController(text: e?.category ?? '');
    _completionTime = TextEditingController(text: e?.completionTime ?? '');
    _year =
        TextEditingController(text: e?.year ?? DateTime.now().year.toString());
    _futurePlans = TextEditingController(text: e?.futurePlans ?? '');
    _keyFeatures = TextEditingController(text: e?.keyFeatures.join('\n') ?? '');
    _liveUrl = TextEditingController(text: e?.liveUrl ?? '');
    _sourceUrl = TextEditingController(text: e?.sourceUrl ?? '');
    _version = TextEditingController(text: e?.version ?? 'v1.0.0');
    _status = e?.status ?? ProjectStatus.inProgress;
    _existingImages = List.from(e?.images ?? []);
  }

  @override
  void dispose() {
    for (final c in [
      _name,
      _title,
      _shortDesc,
      _fullDesc,
      _techStack,
      _backend,
      _workType,
      _category,
      _completionTime,
      _year,
      _futurePlans,
      _keyFeatures,
      _liveUrl,
      _sourceUrl,
      _version,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final picked = await picker.pickMultiImage(imageQuality: 80);
    if (picked.isNotEmpty) {
      setState(() => _newImages.addAll(picked));
    }
  }

  void _removeExisting(int index) {
    setState(() => _existingImages.removeAt(index));
  }

  void _removeNew(int index) {
    setState(() => _newImages.removeAt(index));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final uploaded = <ProjectImage>[];
    for (final file in _newImages) {
      final bytes = await file.readAsBytes();
      final url = await CloudinaryService.uploadImage(bytes, file.name);
      if (url != null) {
        uploaded.add(ProjectImage(assetPath: url, label: file.name));
      }
    }

    final allImages = [..._existingImages, ...uploaded];

    final project = ProjectModel(
      id: widget.existing?.id ?? '',
      name: _name.text.trim(),
      title: _title.text.trim(),
      shortDescription: _shortDesc.text.trim(),
      fullDescription: _fullDesc.text.trim(),
      techStack: _techStack.text
          .split(',')
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .toList(),
      backend: _backend.text.trim(),
      workType: _workType.text.trim(),
      category: _category.text.trim(),
      completionTime: _completionTime.text.trim(),
      year: _year.text.trim(),
      status: _status,
      futurePlans: _futurePlans.text.trim(),
      keyFeatures: _keyFeatures.text
          .split('\n')
          .map((f) => f.trim())
          .where((f) => f.isNotEmpty)
          .toList(),
      images: allImages,
      liveUrl: _liveUrl.text.trim(),
      sourceUrl: _sourceUrl.text.trim(),
      version: _version.text.trim().isEmpty ? 'v1.0.0' : _version.text.trim(),
    );

    if (mounted) Navigator.of(context).pop(project);
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: FractionallySizedBox(
        heightFactor: 0.94,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.bgSecondary,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 14),
              Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(4))),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        isEdit ? 'Edit Project' : 'Add New Project',
                        style:
                            AppText.display(size: 22, weight: FontWeight.w600),
                      ),
                    ),
                    IconButton(
                      onPressed: _saving ? null : () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded,
                          color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              const Divider(color: AppColors.borderSoft, height: 28),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _field(_name, 'Project name', required: true),
                        _field(_title, 'Title / subtitle', required: true),
                        _field(_shortDesc, 'Short description (for the card)',
                            maxLines: 2, required: true),
                        _field(
                            _fullDesc, 'Full description (for the detail page)',
                            maxLines: 5, required: true),
                        Row(children: [
                          Expanded(child: _field(_category, 'Category')),
                          const SizedBox(width: 14),
                          Expanded(
                              child: _field(_workType, 'Type of work / role')),
                        ]),
                        Row(children: [
                          Expanded(child: _field(_backend, 'Backend')),
                          const SizedBox(width: 14),
                          Expanded(
                              child:
                                  _field(_completionTime, 'Time to complete')),
                        ]),
                        Row(children: [
                          Expanded(child: _field(_year, 'Year')),
                          const SizedBox(width: 14),
                          Expanded(
                              child: _field(
                                  _version, 'Version label (e.g. v1.0.0)')),
                        ]),
                        _statusDropdown(),
                        _field(_techStack, 'Tech stack (comma separated)'),
                        _field(_keyFeatures, 'Key features (one per line)',
                            maxLines: 5),
                        _field(_futurePlans, 'Future plans', maxLines: 3),
                        Row(children: [
                          Expanded(
                              child: _field(_liveUrl, 'Live URL (optional)')),
                          const SizedBox(width: 14),
                          Expanded(
                              child:
                                  _field(_sourceUrl, 'Source URL (optional)')),
                        ]),
                        const SizedBox(height: 8),
                        _imagesSection(),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _saving ? null : _save,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.accent,
                              foregroundColor: AppColors.bgPrimary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            child: _saving
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                        strokeWidth: 2.4,
                                        color: AppColors.bgPrimary),
                                  )
                                : Text(
                                    isEdit ? 'Save Changes' : 'Add Project',
                                    style: AppText.body(
                                        size: 15,
                                        weight: FontWeight.w700,
                                        color: AppColors.bgPrimary),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imagesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('SCREENSHOTS',
            style: AppText.mono(
                size: 11, color: AppColors.textMuted, letterSpacing: 1.5)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (int i = 0; i < _existingImages.length; i++)
              _Thumb(
                child: ProjectImageView(
                    assetPath: _existingImages[i].assetPath, borderRadius: 8),
                onRemove: _saving ? null : () => _removeExisting(i),
              ),
            for (int i = 0; i < _newImages.length; i++)
              _Thumb(
                child: FutureBuilder(
                  future: _newImages[i].readAsBytes(),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData)
                      return const Center(
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: AppColors.accent));
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.memory(snapshot.data!, fit: BoxFit.cover),
                    );
                  },
                ),
                onRemove: _saving ? null : () => _removeNew(i),
              ),
            GestureDetector(
              onTap: _saving ? null : _pickImages,
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: AppColors.bgCard,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: AppColors.border, style: BorderStyle.solid),
                ),
                child: const Icon(Icons.add_photo_alternate_outlined,
                    color: AppColors.accent, size: 26),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text('Tap the + tile to pick images from your device.',
            style: AppText.body(size: 12, color: AppColors.textMuted)),
      ],
    );
  }

  Widget _field(TextEditingController c, String label,
      {int maxLines = 1, bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: c,
        maxLines: maxLines,
        style: AppText.body(size: 14.5, color: AppColors.textPrimary),
        validator: required
            ? (v) => (v == null || v.trim().isEmpty) ? 'Required' : null
            : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppText.body(size: 13.5, color: AppColors.textMuted),
          filled: true,
          fillColor: AppColors.bgCard,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.border)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.border)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: AppColors.accent)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.redAccent)),
        ),
      ),
    );
  }

  Widget _statusDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: DropdownButtonFormField<ProjectStatus>(
        value: _status,
        dropdownColor: AppColors.bgCard,
        style: AppText.body(size: 14.5, color: AppColors.textPrimary),
        decoration: InputDecoration(
          labelText: 'Status',
          labelStyle: AppText.body(size: 13.5, color: AppColors.textMuted),
          filled: true,
          fillColor: AppColors.bgCard,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.border)),
        ),
        items: ProjectStatus.values
            .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
            .toList(),
        onChanged: (v) => setState(() => _status = v ?? _status),
      ),
    );
  }
}

class _Thumb extends StatelessWidget {
  final Widget child;
  final VoidCallback? onRemove;
  const _Thumb({required this.child, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: Stack(
        children: [
          Positioned.fill(child: child),
          if (onRemove != null)
            Positioned(
              top: -6,
              right: -6,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                      color: Colors.redAccent, shape: BoxShape.circle),
                  child: const Icon(Icons.close_rounded,
                      size: 14, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
