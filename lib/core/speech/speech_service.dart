import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

/// Thin wrapper over the platform recogniser. Nothing is recorded or stored by BloomCycle.
class SpeechService {
  SpeechService._();
  static final instance = SpeechService._();

  final _stt = SpeechToText();
  bool _initTried = false;
  bool available = false;
  bool permissionDenied = false;
  List<LocaleName> locales = const [];

  Future<bool> init() async {
    if (_initTried) return available;
    _initTried = true;
    try {
      available = await _stt.initialize(
        onError: (e) {
          if (e.errorMsg.contains('permission')) permissionDenied = true;
        },
      );
      if (available) locales = await _stt.locales();
    } catch (e) {
      debugPrint('speech init failed: $e');
      available = false;
    }
    if (!available) permissionDenied = !(await _stt.hasPermission);
    return available;
  }

  /// Best matching recogniser locale for the app language.
  String? localeFor(String lang) {
    final prefs = switch (lang) {
      'zh' => ['zh_CN', 'zh-CN', 'cmn-Hans-CN', 'zh'],
      'ja' => ['ja_JP', 'ja-JP', 'ja'],
      'es' => ['es_MX', 'es-MX', 'es_US', 'es-US', 'es_ES', 'es-ES', 'es'],
      'fr' => ['fr_FR', 'fr-FR', 'fr'],
      'de' => ['de_DE', 'de-DE', 'de'],
      'pt' => ['pt_BR', 'pt-BR', 'pt'],
      'ru' => ['ru_RU', 'ru-RU', 'ru'],
      'ar' => ['ar_SA', 'ar-SA', 'ar'],
      'id' => ['id_ID', 'id-ID', 'in_ID', 'id'],
      'ko' => ['ko_KR', 'ko-KR', 'ko'],
      'ta' => ['ta_IN', 'ta-IN', 'ta'],
      'hi' => ['hi_IN', 'hi-IN', 'hi'],
      _ => ['en_IN', 'en-IN', 'en_US', 'en-US', 'en_GB', 'en'],
    };
    for (final p in prefs) {
      for (final l in locales) {
        if (l.localeId.toLowerCase() == p.toLowerCase()) return l.localeId;
      }
    }
    for (final l in locales) {
      if (l.localeId.toLowerCase().startsWith(lang)) return l.localeId;
    }
    return null;
  }

  bool get isListening => _stt.isListening;

  Future<void> listen({
    required String lang,
    required bool onDevice,
    required void Function(String text, bool isFinal) onText,
    required void Function(double level) onLevel,
  }) async {
    await _stt.listen(
      onResult: (SpeechRecognitionResult r) => onText(r.recognizedWords, r.finalResult),
      onSoundLevelChange: onLevel,
      listenOptions: SpeechListenOptions(
        localeId: localeFor(lang),
        partialResults: true,
        onDevice: onDevice,
        cancelOnError: true,
        listenMode: ListenMode.confirmation,
        listenFor: const Duration(seconds: 20),
        pauseFor: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> stop() => _stt.stop();
  Future<void> cancel() => _stt.cancel();
}
