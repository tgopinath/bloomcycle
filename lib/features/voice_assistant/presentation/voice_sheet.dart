import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/speech/voice_output.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import '../../../shared/components/cycle_widgets.dart';
import '../application/voice_controller.dart';

Future<void> showVoiceSheet(BuildContext context, {bool listenNow = false}) => showBloomSheet(context, VoiceSheet(listenNow: listenNow));

class VoiceSheet extends ConsumerStatefulWidget {
  const VoiceSheet({super.key, this.listenNow = false});
  final bool listenNow;
  @override
  ConsumerState<VoiceSheet> createState() => _VoiceSheetState();
}

class _VoiceSheetState extends ConsumerState<VoiceSheet> {
  final _text = TextEditingController();
  bool _typing = false;

  @override
  void initState() {
    super.initState();
    if (widget.listenNow) {
      WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(voiceProvider.notifier).startListening());
    }
  }

  @override
  void dispose() {
    ref.read(voiceProvider.notifier).cancelListening();
    _text.dispose();
    super.dispose();
  }

  void _applyEffect(VoiceEffect e) {
    final router = GoRouter.of(context);
    void go(String p) {
      Navigator.of(context).pop();
      router.go(p);
    }

    void push(String p) {
      Navigator.of(context).pop();
      router.push(p);
    }

    switch (e) {
      case VoiceEffect.none:
        return;
      case VoiceEffect.close:
        Navigator.of(context).maybePop();
      case VoiceEffect.goToday:
        go('/today');
      case VoiceEffect.goCalendar:
        go('/calendar');
      case VoiceEffect.goInsights:
        go('/insights');
      case VoiceEffect.goSettings:
        go('/settings');
      case VoiceEffect.goReminders:
        push('/reminders');
      case VoiceEffect.goVoiceSettings:
        push('/settings/voice');
      case VoiceEffect.goPrivacy:
        push('/settings/privacy');
      case VoiceEffect.goSounds:
        push('/sounds');
      case VoiceEffect.back:
        Navigator.of(context).pop();
        if (router.canPop()) router.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final s = ref.watch(voiceProvider);
    final ctl = ref.read(voiceProvider.notifier);
    ref.listen(voiceProvider.select((v) => v.effect), (_, e) {
      if (e != VoiceEffect.none) {
        ctl.consumeEffect();
        _applyEffect(e);
      }
    });
    final listening = s.status == VoiceStatus.listening;
    final onDevice = ref.watch(prefsProvider).onDeviceOnly;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(children: [
          Semantics(header: true, child: Text(l.voiceTitle, style: context.tt.titleLarge)),
          const SizedBox(height: 8),
          ListeningFlower(level: s.level, active: listening, size: 110),
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(
              listening ? l.voiceListening : (s.status == VoiceStatus.thinking ? l.voiceThinking : l.voiceTapToSpeak),
              style: context.tt.titleMedium?.copyWith(color: c.accent),
            ),
          ),
          const SizedBox(height: 14),
          if (s.transcript.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: c.surfaceAlt, borderRadius: BorderRadius.circular(18)),
              child: Text('“${s.transcript}”', style: TextStyle(fontSize: 17, color: c.ink, fontStyle: FontStyle.italic)),
            ),
          if (s.reply.isNotEmpty) ...[
            const SizedBox(height: 10),
            Semantics(
              liveRegion: true,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: c.accentSoft, borderRadius: BorderRadius.circular(18)),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const BloomMark(size: 26),
                  const SizedBox(width: 10),
                  Expanded(child: Text(s.reply, style: TextStyle(fontSize: 17, color: c.ink, fontWeight: FontWeight.w600, height: 1.35))),
                ]),
              ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              TextButton.icon(onPressed: () => ctl.handle('repeat'), icon: const Icon(Icons.replay_rounded), label: Text(l.voiceRepeat)),
              TextButton.icon(onPressed: () => VoiceOutput.instance.stop(), icon: const Icon(Icons.volume_off_rounded), label: Text(l.voiceStopSpeaking)),
            ]),
          ],
          if (s.error != null) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: c.peach, borderRadius: BorderRadius.circular(16)),
              child: Text(s.error!, style: TextStyle(color: c.ink)),
            ),
          ],
          const SizedBox(height: 14),
          VoiceButton(
            label: listening ? l.voiceStop : l.voiceButtonLabel,
            listening: listening,
            onPressed: () => listening ? ctl.stopListening() : ctl.startListening(),
            size: 72,
          ),
          const SizedBox(height: 10),
          if (_typing)
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _text,
                  autofocus: true,
                  textInputAction: TextInputAction.send,
                  decoration: InputDecoration(hintText: l.voiceTypeHint),
                  onSubmitted: (v) {
                    if (v.trim().isEmpty) return;
                    ctl.handle(v);
                    _text.clear();
                  },
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                tooltip: l.continueLabel,
                onPressed: () {
                  if (_text.text.trim().isEmpty) return;
                  ctl.handle(_text.text);
                  _text.clear();
                },
                icon: const Icon(Icons.send_rounded),
              ),
            ])
          else
            TextButton.icon(onPressed: () => setState(() => _typing = true), icon: const Icon(Icons.keyboard_rounded), label: Text(l.voiceTypeInstead)),
          if (s.reply.isEmpty && s.transcript.isEmpty) ...[
            const SizedBox(height: 14),
            Align(alignment: Alignment.centerLeft, child: Text(l.voiceExamples, style: context.tt.titleMedium)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final ex in [l.voiceEx1, l.voiceEx2, l.voiceEx3, l.voiceEx4]) BloomChip(label: ex, selected: false, onTap: () => ctl.handle(ex)),
            ]),
          ],
          const SizedBox(height: 14),
          Text(
            onDevice ? l.voiceOnDevice : l.voiceProvider,
            textAlign: TextAlign.center,
            style: context.tt.bodyMedium?.copyWith(fontSize: 12.5),
          ),
        ]),
      ),
    );
  }
}
