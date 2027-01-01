import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

class ContinuousDictationService {
  ContinuousDictationService({
    required this.localeId,
    required this.onTranscriptChanged,
    required this.onSoundLevel,
    required this.onFatalError,
  });

  static const Duration _restartDelay = Duration(milliseconds: 250);
  static const Duration _busyRetryDelay = Duration(milliseconds: 900);
  static const Duration _sessionLength = Duration(minutes: 30);
  static const Duration _silenceTolerance = Duration(seconds: 30);
  static const Set<String> _fatalErrors = {
    'error_permission',
    'error_insufficient_permissions',
    'error_language_not_supported',
    'error_language_unavailable',
  };

  final String localeId;
  final ValueChanged<String> onTranscriptChanged;
  final ValueChanged<double> onSoundLevel;
  final VoidCallback onFatalError;

  final SpeechToText _speech = SpeechToText();
  Timer? _restartTimer;
  String _committed = '';
  String _pending = '';
  bool _active = false;

  bool get isActive => _active;

  Future<bool> initialize() {
    return _speech.initialize(onStatus: _onStatus, onError: _onError);
  }

  Future<void> start(String initialText) async {
    _committed = initialText.trim();
    _pending = '';
    _active = true;
    await _listen();
  }

  Future<void> stop() async {
    _active = false;
    _restartTimer?.cancel();
    await _speech.stop();
  }

  void dispose() {
    _active = false;
    _restartTimer?.cancel();
    _speech.cancel();
  }

  Future<void> _listen() async {
    if (!_active || _speech.isListening) return;
    try {
      await _speech.listen(
        onResult: _onResult,
        onSoundLevelChange: onSoundLevel,
        listenOptions: SpeechListenOptions(
          localeId: localeId,
          partialResults: true,
          cancelOnError: false,
          listenMode: ListenMode.dictation,
          listenFor: _sessionLength,
          pauseFor: _silenceTolerance,
        ),
      );
    } catch (_) {
      _scheduleRestart(_busyRetryDelay);
    }
  }

  void _onResult(SpeechRecognitionResult result) {
    final words = result.recognizedWords.trim();
    if (words.isEmpty) return;

    if (result.finalResult) {
      _committed = _join(_committed, words);
      _pending = '';
      onTranscriptChanged(_committed);
      return;
    }
    _pending = words;
    onTranscriptChanged(_join(_committed, _pending));
  }

  void _onStatus(String status) {
    if (status == SpeechToText.doneStatus) _endSession(_restartDelay);
  }

  void _onError(SpeechRecognitionError error) {
    if (_fatalErrors.contains(error.errorMsg)) {
      _active = false;
      _restartTimer?.cancel();
      _commitPending();
      onFatalError();
      return;
    }
    final delay = error.errorMsg == 'error_busy'
        ? _busyRetryDelay
        : _restartDelay;
    _endSession(delay);
  }

  void _endSession(Duration restartDelay) {
    _commitPending();
    if (_active) _scheduleRestart(restartDelay);
  }

  void _commitPending() {
    if (_pending.isEmpty) return;
    _committed = _join(_committed, _pending);
    _pending = '';
    onTranscriptChanged(_committed);
  }

  void _scheduleRestart(Duration delay) {
    if (_restartTimer?.isActive ?? false) return;
    _restartTimer = Timer(delay, _listen);
  }

  static String _join(String first, String second) {
    if (first.isEmpty) return second;
    if (second.isEmpty) return first;
    return '$first $second';
  }
}
