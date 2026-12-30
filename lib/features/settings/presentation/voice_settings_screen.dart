import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/speech/voice_output.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';

final _voicesProvider = FutureProvider.family<List<Map<String, String>>, String>((ref, lang) => VoiceOutput.instance.voices(lang));

class VoiceSettingsScreen extends ConsumerWidget {
  const VoiceSettingsScreen({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final p = ref.watch(prefsProvider);
    final lang = ref.watch(langProvider);
    final set = ref.read(prefsProvider.notifier).set;
    final voices = ref.watch(_voicesProvider(lang)).value ?? const [];
    void test() => VoiceOutput.instance.speak(l.voiceTest, lang: lang, rate: ref.read(prefsProvider).voiceRate, voiceName: ref.read(prefsProvider).voiceName);
    return Scaffold(
      appBar: AppBar(title: Text(l.voiceSettings)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            BloomSwitchTile(title: l.voiceFeedback, value: p.voiceFeedback, onChanged: (v) => set({'voice.feedback': v})),
            const Divider(),
            Text(l.voiceSpeed, style: context.tt.titleMedium),
            Row(children: [
              Text(l.voiceSlow, style: context.tt.bodyMedium),
              Expanded(
                child: Slider(
                  value: p.voiceRate,
                  min: .25,
                  max: .75,
                  divisions: 10,
                  label: p.voiceRate.toStringAsFixed(2),
                  onChanged: (v) => set({'voice.rate': v}),
                  onChangeEnd: (_) => test(),
                ),
              ),
              Text(l.voiceFast, style: context.tt.bodyMedium),
            ]),
            const Divider(),
            Text(l.voicePick, style: context.tt.titleMedium),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: voices.any((v) => v['name'] == p.voiceName) ? p.voiceName : '',
              isExpanded: true,
              items: [
                DropdownMenuItem(value: '', child: Text(l.voiceDefault)),
                for (final v in voices) DropdownMenuItem(value: v['name'], child: Text('${v['name']} (${v['locale']})', overflow: TextOverflow.ellipsis)),
              ],
              onChanged: (v) async {
                await set({'voice.name': v ?? ''});
                test();
              },
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(onPressed: test, icon: const Icon(Icons.play_arrow_rounded), label: Text(l.preview)),
          ]),
        ),
        const SizedBox(height: 14),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            BloomSwitchTile(title: l.voiceOnDeviceOnly, subtitle: l.voiceOnDeviceOnlyHint, value: p.onDeviceOnly, onChanged: (v) => set({'voice.onDeviceOnly': v})),
            const SizedBox(height: 6),
            Text(p.onDeviceOnly ? l.voiceOnDevice : l.voiceProvider, style: TextStyle(color: c.inkSoft, fontSize: 13.5)),
          ]),
        ),
        const SizedBox(height: 14),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            BloomSwitchTile(title: l.speakSensitive, subtitle: l.speakSensitiveHint, value: p.speakSensitive, onChanged: (v) async {
              if (v) {
                final ok = await confirmDialog(context, title: l.speakConsentTitle, body: l.speakConsentBody, confirm: l.allow);
                if (!ok) return;
              }
              await set({'privacy.speakSensitive': v});
              await ref.read(dbProvider).recordConsent('spoken_health_info', v);
            }),
          ]),
        ),
        const SizedBox(height: 10),
        Text(l.voiceLangNote, textAlign: TextAlign.center, style: context.tt.bodyMedium?.copyWith(fontSize: 13)),
      ]),
    );
  }
}
