import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../../core/utils/error_messages.dart';
import '../../domain/models/note_model.dart';
import '../providers/note_providers.dart';
import '../../../courses/presentation/widgets/course_chip_selector.dart';
import '../widgets/voice/voice_level_bars.dart';
import '../widgets/voice/voice_record_button.dart';
import '../widgets/voice/voice_status_label.dart';
import '../widgets/voice/voice_transcript_card.dart';

class VoiceNoteScreen extends ConsumerStatefulWidget {
  const VoiceNoteScreen({super.key, this.courseId});

  final String? courseId;

  @override
  ConsumerState<VoiceNoteScreen> createState() => _VoiceNoteScreenState();
}

class _VoiceNoteScreenState extends ConsumerState<VoiceNoteScreen> {
  static const int _levelHistory = 28;
  static const String _localeId = 'tr_TR';

  final stt.SpeechToText _speech = stt.SpeechToText();
  final TextEditingController _transcript = TextEditingController();
  final ValueNotifier<List<double>> _levels = ValueNotifier(const []);
  final ValueNotifier<Duration> _elapsed = ValueNotifier(Duration.zero);
  final Stopwatch _stopwatch = Stopwatch();

  Timer? _ticker;
  String _baseText = '';
  bool _speechEnabled = false;
  bool _initializing = true;
  bool _isListening = false;
  bool _isSaving = false;
  String? _selectedCourseId;

  VoiceRecordingState get _recordingState {
    if (!_initializing && !_speechEnabled) {
      return VoiceRecordingState.unavailable;
    }
    if (_isListening) return VoiceRecordingState.listening;
    if (_stopwatch.elapsed > Duration.zero) return VoiceRecordingState.paused;
    return VoiceRecordingState.idle;
  }

  @override
  void initState() {
    super.initState();
    _selectedCourseId = widget.courseId;
    _initSpeech();
  }

  @override
  void dispose() {
    _speech.stop();
    _ticker?.cancel();
    _transcript.dispose();
    _levels.dispose();
    _elapsed.dispose();
    super.dispose();
  }

  Future<void> _initSpeech() async {
    final enabled = await _speech.initialize(
      onError: (_) => _onStopped(),
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') _onStopped();
      },
    );
    if (!mounted) return;
    setState(() {
      _speechEnabled = enabled;
      _initializing = false;
    });
  }

  Future<void> _toggleListening() {
    return _isListening ? _stopListening() : _startListening();
  }

  Future<void> _startListening() async {
    if (!_speechEnabled) return;
    HapticFeedback.mediumImpact();
    FocusScope.of(context).unfocus();
    _baseText = _transcript.text.trim();
    _stopwatch.start();
    _ticker = Timer.periodic(
      const Duration(milliseconds: 500),
      (_) => _elapsed.value = _stopwatch.elapsed,
    );
    setState(() => _isListening = true);

    await _speech.listen(
      onResult: _onResult,
      onSoundLevelChange: _onSoundLevel,
      listenOptions: stt.SpeechListenOptions(
        localeId: _localeId,
        partialResults: true,
        listenMode: stt.ListenMode.dictation,
        listenFor: const Duration(minutes: 5),
        pauseFor: const Duration(seconds: 6),
      ),
    );
  }

  Future<void> _stopListening() async {
    HapticFeedback.lightImpact();
    await _speech.stop();
    _onStopped();
  }

  void _onStopped() {
    if (!mounted || !_isListening) return;
    _stopwatch.stop();
    _ticker?.cancel();
    _elapsed.value = _stopwatch.elapsed;
    _levels.value = const [];
    setState(() => _isListening = false);
  }

  void _onResult(SpeechRecognitionResult result) {
    final words = result.recognizedWords.trim();
    final text = [_baseText, words].where((part) => part.isNotEmpty).join(' ');
    _transcript.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _onSoundLevel(double level) {
    final normalized = ((level + 2) / 12).clamp(0.05, 1.0);
    final next = [..._levels.value, normalized];
    _levels.value = next.length > _levelHistory
        ? next.sublist(next.length - _levelHistory)
        : next;
  }

  void _clear() {
    _transcript.clear();
    _stopwatch.reset();
    _elapsed.value = Duration.zero;
    setState(() {});
  }

  Future<void> _save() async {
    final courseId = _selectedCourseId;
    final content = _transcript.text.trim();
    if (courseId == null || content.isEmpty) return;

    setState(() => _isSaving = true);
    try {
      await ref
          .read(noteRepositoryProvider)
          .saveNote(
            NoteModel(
              content: content,
              type: 'voice_note',
              subjectId: courseId,
            ),
          );
      refreshNoteData(ref, courseId);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Not kaydedildi.')));
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Kaydedilemedi. ${describeError(error)}')),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sesli Not')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(AppSpacing.screenPadding),
                children: [
                  if (widget.courseId == null) ...[
                    CourseChipSelector(
                      selectedCourseId: _selectedCourseId,
                      onSelected: (id) =>
                          setState(() => _selectedCourseId = id),
                    ),
                    SizedBox(height: AppSpacing.lg),
                  ],
                  VoiceStatusLabel(state: _recordingState, elapsed: _elapsed),
                  SizedBox(height: AppSpacing.md),
                  VoiceLevelBars(
                    levels: _levels,
                    active: _isListening,
                    barCount: _levelHistory,
                  ),
                  Center(
                    child: VoiceRecordButton(
                      isListening: _isListening,
                      enabled: _speechEnabled,
                      onTap: _toggleListening,
                    ),
                  ),
                  VoiceTranscriptCard(
                    controller: _transcript,
                    isListening: _isListening,
                    onClear: _clear,
                  ),
                ],
              ),
            ),
            _SaveBar(
              transcript: _transcript,
              hasCourse: _selectedCourseId != null,
              isListening: _isListening,
              isSaving: _isSaving,
              onSave: _save,
            ),
          ],
        ),
      ),
    );
  }
}

class _SaveBar extends StatelessWidget {
  const _SaveBar({
    required this.transcript,
    required this.hasCourse,
    required this.isListening,
    required this.isSaving,
    required this.onSave,
  });

  final TextEditingController transcript;
  final bool hasCourse;
  final bool isListening;
  final bool isSaving;
  final VoidCallback onSave;

  String? _blockingReason(bool hasText) {
    if (!hasCourse) return 'Kaydetmek için bir ders seç.';
    if (!hasText) return 'Kaydetmek için önce bir şeyler söyle.';
    if (isListening) return 'Kaydetmeden önce kaydı durdur.';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenPadding,
        AppSpacing.sm,
        AppSpacing.screenPadding,
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(top: BorderSide(color: appColors.border)),
      ),
      child: ListenableBuilder(
        listenable: transcript,
        builder: (context, _) {
          final reason = _blockingReason(transcript.text.trim().isNotEmpty);

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                child: reason == null
                    ? const SizedBox(width: double.infinity)
                    : Padding(
                        padding: EdgeInsets.only(bottom: AppSpacing.sm),
                        child: Text(
                          reason,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.metadata(
                            appColors.textSecondary,
                          ),
                        ),
                      ),
              ),
              SizedBox(
                width: double.infinity,
                height: 52.h,
                child: FilledButton.icon(
                  onPressed: reason == null && !isSaving ? onSave : null,
                  icon: isSaving
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: theme.colorScheme.onPrimary,
                          ),
                        )
                      : const Icon(Icons.check_rounded),
                  label: const Text('Notu Kaydet'),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
