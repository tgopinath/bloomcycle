import 'package:flutter_tts/flutter_tts.dart';

/// Native text-to-speech with a calm default pace.
class VoiceOutput {
  VoiceOutput._();
  static final instance = VoiceOutput._();
  final _tts = FlutterTts();
  bool _init = false;
  String? lastSpoken;
  bool speaking = false;

  Future<void> _ensure() async {
    if (_init) return;
    _init = true;
    await _tts.awaitSpeakCompletion(false);
    _tts.setStartHandler(() => speaking = true);
    _tts.setCompletionHandler(() => speaking = false);
    _tts.setCancelHandler(() => speaking = false);
  }

  Future<List<Map<String, String>>> voices(String lang) async {
    await _ensure();
    final raw = await _tts.getVoices;
    if (raw is! List) return const [];
    return [
      for (final v in raw)
        if (v is Map && (v['locale']?.toString().toLowerCase().startsWith(lang) ?? false))
          {'name': v['name'].toString(), 'locale': v['locale'].toString()}
    ];
  }

  Future<bool> supports(String lang) async {
    await _ensure();
    final langs = await _tts.getLanguages;
    if (langs is! List) return lang == 'en';
    return langs.any((x) => x.toString().toLowerCase().startsWith(lang));
  }

  Future<void> speak(String text, {required String lang, double rate = 0.5, String voiceName = ''}) async {
    await _ensure();
    lastSpoken = text;
    await _tts.stop();
    final locale = switch (lang) { 'ta' => 'ta-IN', 'hi' => 'hi-IN', 'zh' => 'zh-CN', 'ja' => 'ja-JP', 'es' => 'es-MX', 'fr' => 'fr-FR', 'de' => 'de-DE', 'pt' => 'pt-BR', 'ru' => 'ru-RU', 'ar' => 'ar-SA', 'id' => 'id-ID', 'ko' => 'ko-KR', _ => 'en-IN' };
    final ok = await _tts.isLanguageAvailable(locale);
    await _tts.setLanguage(ok == true ? locale : (lang == 'en' ? 'en-US' : locale));
    if (voiceName.isNotEmpty) {
      final vs = await voices(lang);
      final v = vs.where((x) => x['name'] == voiceName).firstOrNull;
      if (v != null) await _tts.setVoice(v);
    }
    await _tts.setSpeechRate(rate.clamp(0.2, 0.8));
    await _tts.setPitch(1.0);
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _ensure();
    await _tts.stop();
    speaking = false;
  }
}
