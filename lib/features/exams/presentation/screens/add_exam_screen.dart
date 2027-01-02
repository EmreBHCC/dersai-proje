import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/extensions/l10n_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../../../core/utils/turkish_date_formatter.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/form/form_section_card.dart';
import '../../../../core/widgets/form/form_submit_bar.dart';
import '../../../../core/widgets/form/picker_tile.dart';
import '../../../../core/widgets/form/selectable_chip_group.dart';
import '../../../courses/presentation/mappers/course_display_mapper.dart';
import '../../../courses/presentation/providers/add_course_providers.dart';
import '../../../courses/presentation/widgets/course_chip_selector.dart';
import '../../domain/models/exam_model.dart';
import '../providers/add_exam_providers.dart';
import '../widgets/exam_preview_card.dart';

class AddExamScreen extends ConsumerStatefulWidget {
  const AddExamScreen({super.key});

  @override
  ConsumerState<AddExamScreen> createState() => _AddExamScreenState();
}

class _AddExamScreenState extends ConsumerState<AddExamScreen> {
  static const List<ChipOption<String>> _nameOptions = [
    ChipOption('Vize', 'Vize'),
    ChipOption('Final', 'Final'),
    ChipOption('Quiz', 'Quiz'),
    ChipOption('Bütünleme', 'Bütünleme'),
    ChipOption('Proje Teslimi', 'Proje'),
  ];

  static const List<ChipOption<int>> _dateShortcuts = [
    ChipOption(1, 'Yarın'),
    ChipOption(3, '3 gün sonra'),
    ChipOption(7, '1 hafta sonra'),
    ChipOption(14, '2 hafta sonra'),
  ];

  static const List<ChipOption<int>> _durationOptions = [
    ChipOption(30, '30 dk'),
    ChipOption(45, '45 dk'),
    ChipOption(60, '60 dk'),
    ChipOption(90, '90 dk'),
    ChipOption(120, '120 dk'),
  ];

  static const List<ChipOption<int>> _reminderOptions = [
    ChipOption(15, '15 dk önce'),
    ChipOption(30, '30 dk önce'),
    ChipOption(60, '1 saat önce'),
    ChipOption(1440, '1 gün önce'),
  ];

  final _nameController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _courseId;
  DateTime? _date;
  TimeOfDay _time = const TimeOfDay(hour: 10, minute: 0);
  int? _duration;
  int? _reminder = 60;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_refresh);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  DateTime? get _dateTime {
    final date = _date;
    if (date == null) return null;
    return DateTime(date.year, date.month, date.day, _time.hour, _time.minute);
  }

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  String get _timeLabel {
    final hour = _time.hour.toString().padLeft(2, '0');
    final minute = _time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String? get _missingInfo {
    if (_courseId == null) return 'Kaydetmek için bir ders seç.';
    if (_nameController.text.trim().isEmpty) return 'Sınavın adını yaz.';
    if (_date == null) return 'Sınavın tarihini seç.';
    return null;
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? _today,
      firstDate: _today,
      lastDate: _today.add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  void _toggleOptional(int value, int? current, ValueChanged<int?> apply) {
    setState(() => apply(current == value ? null : value));
  }

  Future<void> _save() async {
    final courseId = _courseId;
    final dateTime = _dateTime;
    if (_isSaving || courseId == null || dateTime == null) return;

    setState(() => _isSaving = true);
    try {
      await ref
          .read(examRepositoryProvider)
          .addExam(
            ExamModel(
              userId: '',
              dersId: courseId,
              sinavAdi: _nameController.text.trim(),
              tarihSaat: dateTime,
              sureDakika: _duration,
              konum: _locationController.text.trim(),
              aciklama: _descriptionController.text.trim(),
              hatirlatmaDakika: _reminder,
            ),
          );
      ref.invalidate(myExamsProvider);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Sınav eklendi')));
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
    final courseId = _courseId;
    final course = courseId == null
        ? null
        : ref.watch(coursesByIdProvider)[courseId];
    final accent = courseId == null
        ? Theme.of(context).colorScheme.primary
        : courseColorFor(courseId, context.appColors);
    final date = _date;
    final missing = _missingInfo;

    final sections = <Widget>[
      ExamPreviewCard(
        title: _nameController.text.trim(),
        color: accent,
        courseName: course?.dersAdi,
        dateTime: _dateTime,
      ),
      FormSectionCard(
        title: 'Sınav',
        icon: Icons.assignment_rounded,
        children: [
          CourseChipSelector(
            label: 'Ders',
            selectedCourseId: courseId,
            onSelected: (id) => setState(() => _courseId = id),
          ),
          AppTextField(
            label: 'Sınav Adı',
            controller: _nameController,
            hintText: 'Örn. Vize Sınavı',
            icon: Icons.edit_note_rounded,
            textCapitalization: TextCapitalization.words,
            clearable: true,
          ),
          SelectableChipGroup<String>(
            options: _nameOptions,
            isSelected: (value) => _nameController.text.trim() == value,
            onTap: (value) => _nameController.text = value,
          ),
        ],
      ),
      FormSectionCard(
        title: 'Zaman',
        icon: Icons.event_rounded,
        children: [
          Row(
            children: [
              Expanded(
                child: PickerTile(
                  icon: Icons.calendar_today_rounded,
                  label: 'Tarih',
                  placeholder: 'Seç',
                  value: date == null
                      ? null
                      : '${date.day} ${TurkishDateFormatter.monthName(date)}',
                  onTap: _pickDate,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: PickerTile(
                  icon: Icons.schedule_rounded,
                  label: 'Saat',
                  placeholder: 'Seç',
                  value: _timeLabel,
                  onTap: _pickTime,
                ),
              ),
            ],
          ),
          SelectableChipGroup<int>(
            options: _dateShortcuts,
            isSelected: (days) => date == _today.add(Duration(days: days)),
            onTap: (days) =>
                setState(() => _date = _today.add(Duration(days: days))),
          ),
          SelectableChipGroup<int>(
            label: 'Süre',
            options: _durationOptions,
            isSelected: (value) => _duration == value,
            onTap: (value) =>
                _toggleOptional(value, _duration, (next) => _duration = next),
          ),
          SelectableChipGroup<int>(
            label: 'Hatırlatma',
            options: _reminderOptions,
            isSelected: (value) => _reminder == value,
            onTap: (value) =>
                _toggleOptional(value, _reminder, (next) => _reminder = next),
          ),
        ],
      ),
      FormSectionCard(
        title: 'Detaylar',
        icon: Icons.notes_rounded,
        children: [
          AppTextField(
            label: 'Konum',
            controller: _locationController,
            hintText: 'Örn. B Blok 204',
            icon: Icons.location_on_outlined,
            textCapitalization: TextCapitalization.words,
          ),
          AppTextField(
            label: 'Açıklama (isteğe bağlı)',
            controller: _descriptionController,
            hintText: 'Hangi konular dahil, yanında ne götürmelisin?',
            icon: Icons.notes_rounded,
            maxLines: 3,
          ),
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Yeni Sınav Ekle')),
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
        label: 'Sınavı Kaydet',
        loading: _isSaving,
        hint: missing,
        onPressed: missing == null ? _save : null,
      ),
    );
  }
}
