import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/form/form_section_card.dart';
import '../../../../core/widgets/form/form_submit_bar.dart';
import '../../../../core/widgets/form/number_stepper.dart';
import '../../../../core/widgets/form/selectable_chip_group.dart';
import '../../domain/models/course_model.dart';
import '../providers/add_course_providers.dart';
import '../widgets/course_preview_card.dart';

class AddCourseScreen extends ConsumerStatefulWidget {
  const AddCourseScreen({super.key});

  @override
  ConsumerState<AddCourseScreen> createState() => _AddCourseScreenState();
}

class _AddCourseScreenState extends ConsumerState<AddCourseScreen> {
  static final List<ChipOption<String>> _dayOptions = [
    for (var i = 0; i < TurkishDateFormatter.weekdays.length; i++)
      ChipOption(
        TurkishDateFormatter.weekdays[i],
        TurkishDateFormatter.weekdaysShort[i],
      ),
  ];

  final _nameController = TextEditingController();
  final _instructorController = TextEditingController();
  final _roomController = TextEditingController();
  final Set<String> _days = {};
  int _credit = 0;
  int _weeklyHours = 0;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_refreshPreview);
    _instructorController.addListener(_refreshPreview);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _instructorController.dispose();
    _roomController.dispose();
    super.dispose();
  }

  void _refreshPreview() => setState(() {});

  List<String> get _orderedDays => [
    for (final day in TurkishDateFormatter.weekdays)
      if (_days.contains(day)) day,
  ];

  void _toggleDay(String day) {
    setState(() => _days.contains(day) ? _days.remove(day) : _days.add(day));
  }

  Future<void> _save() async {
    final name = _nameController.text.trim();
    if (_isSaving || name.isEmpty) return;

    setState(() => _isSaving = true);
    try {
      await ref
          .read(courseRepositoryProvider)
          .addCourse(
            CourseModel(
              userId: '',
              dersAdi: name,
              dersHocasi: _instructorController.text.trim(),
              kredi: _credit == 0 ? null : _credit,
              haftalikSaat: _weeklyHours == 0 ? null : _weeklyHours,
              gun: _orderedDays.join(', '),
              derslik: _roomController.text.trim(),
            ),
          );
      ref.invalidate(myCoursesProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ders eklendi')));
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(describeError(error, context.l10n))),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasName = _nameController.text.trim().isNotEmpty;
    final sections = <Widget>[
      CoursePreviewCard(
        name: _nameController.text.trim(),
        instructor: _instructorController.text.trim(),
        days: _orderedDays,
        credit: _credit,
        weeklyHours: _weeklyHours,
      ),
      FormSectionCard(
        title: 'Ders Bilgileri',
        icon: Icons.menu_book_rounded,
        children: [
          AppTextField(
            label: 'Ders Adı',
            controller: _nameController,
            hintText: 'Örn. Veri Yapıları',
            icon: Icons.edit_rounded,
            textCapitalization: TextCapitalization.words,
            clearable: true,
          ),
          AppTextField(
            label: 'Ders Hocası',
            controller: _instructorController,
            hintText: 'Örn. Prof. Dr. Ayşe Yılmaz',
            icon: Icons.person_outline_rounded,
            textCapitalization: TextCapitalization.words,
          ),
        ],
      ),
      FormSectionCard(
        title: 'Haftalık Program',
        icon: Icons.calendar_month_rounded,
        children: [
          SelectableChipGroup<String>(
            label: 'Hangi günler?',
            options: _dayOptions,
            isSelected: _days.contains,
            onTap: _toggleDay,
          ),
          Row(
            children: [
              Expanded(
                child: NumberStepper(
                  label: 'Haftalık saat',
                  value: _weeklyHours,
                  max: 20,
                  onChanged: (value) => setState(() => _weeklyHours = value),
                ),
              ),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: NumberStepper(
                  label: 'Kredi',
                  value: _credit,
                  max: 15,
                  onChanged: (value) => setState(() => _credit = value),
                ),
              ),
            ],
          ),
          AppTextField(
            label: 'Derslik',
            controller: _roomController,
            hintText: 'Örn. B Blok 204',
            icon: Icons.location_on_outlined,
            textCapitalization: TextCapitalization.words,
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Ders Ekle')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            for (var i = 0; i < sections.length; i++) ...[
              if (i > 0) SizedBox(height: AppSpacing.md),
              FadeSlideIn(delay: FadeSlideIn.staggered(i), child: sections[i]),
            ],
          ],
        ),
      ),
      bottomNavigationBar: FormSubmitBar(
        label: 'Dersi Kaydet',
        loading: _isSaving,
        hint: hasName ? null : 'Kaydetmek için ders adını yaz.',
        onPressed: hasName ? _save : null,
      ),
    );
  }
}
