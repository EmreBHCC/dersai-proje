import 'package:dersai/app/theme/app_theme.dart';
import 'package:dersai/features/courses/domain/models/course_model.dart';
import 'package:dersai/features/courses/presentation/providers/add_course_providers.dart';
import 'package:dersai/features/courses/presentation/widgets/course_chip_selector.dart';
import 'package:dersai/features/notes/presentation/widgets/voice/voice_level_bars.dart';
import 'package:dersai/features/notes/presentation/widgets/voice/voice_record_button.dart';
import 'package:dersai/features/notes/presentation/widgets/voice/voice_status_label.dart';
import 'package:dersai/features/notes/presentation/widgets/voice/voice_transcript_card.dart';
import 'package:dersai/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

const List<CourseModel> _courses = [
  CourseModel(id: 'c1', userId: 'u', dersAdi: 'Matematik'),
  CourseModel(id: 'c2', userId: 'u', dersAdi: 'Fizik'),
];

class _VoiceHarness extends StatefulWidget {
  const _VoiceHarness({required this.state});

  final VoiceRecordingState state;

  @override
  State<_VoiceHarness> createState() => _VoiceHarnessState();
}

class _VoiceHarnessState extends State<_VoiceHarness> {
  final _controller = TextEditingController(text: 'bugün türev işledik');
  final _levels = ValueNotifier<List<double>>([0.2, 0.8, 0.5]);
  final _elapsed = ValueNotifier(const Duration(seconds: 75));
  String? _selected;

  @override
  void dispose() {
    _controller.dispose();
    _levels.dispose();
    _elapsed.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final listening = widget.state == VoiceRecordingState.listening;
    return Scaffold(
      body: ListView(
        children: [
          CourseChipSelector(
            selectedCourseId: _selected,
            onSelected: (id) => setState(() => _selected = id),
          ),
          VoiceStatusLabel(state: widget.state, elapsed: _elapsed),
          VoiceLevelBars(levels: _levels, active: listening),
          VoiceRecordButton(
            isListening: listening,
            enabled: true,
            onTap: () {},
          ),
          VoiceTranscriptCard(
            controller: _controller,
            isListening: listening,
            onClear: _controller.clear,
          ),
        ],
      ),
    );
  }
}

Future<void> _pump(
  WidgetTester tester,
  Brightness brightness,
  VoiceRecordingState state,
) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [myCoursesProvider.overrideWith((ref) async => _courses)],
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        builder: (_, _) => MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,

          theme: brightness == Brightness.light
              ? AppTheme.light(Colors.blue)
              : AppTheme.dark(Colors.blue),
          home: _VoiceHarness(state: state),
        ),
      ),
    ),
  );
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  for (final brightness in Brightness.values) {
    for (final state in VoiceRecordingState.values) {
      testWidgets('voice widgets render ${state.name} in ${brightness.name}', (
        tester,
      ) async {
        await _pump(tester, brightness, state);

        expect(find.text('01:15'), findsOneWidget);
        expect(find.text('3 kelime'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('selecting a course chip marks it as selected', (tester) async {
    await _pump(tester, Brightness.light, VoiceRecordingState.idle);

    expect(find.byIcon(Icons.check_rounded), findsNothing);
    await tester.tap(find.text('Fizik'));
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
  });
}
