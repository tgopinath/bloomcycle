import 'package:audioplayers/audioplayers.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/theme/tokens.dart';

/// Preview sounds before choosing one. Nothing plays automatically.
class SoundPickerScreen extends StatefulWidget {
  const SoundPickerScreen({super.key, this.selected});
  final String? selected;
  @override
  State<SoundPickerScreen> createState() => _SoundPickerScreenState();
}

class _SoundPickerScreenState extends State<SoundPickerScreen> {
  final _player = AudioPlayer();
  late String? _selected = widget.selected;
  String? _playing;

  @override
  void initState() {
    super.initState();
    _player.onPlayerComplete.listen((_) {
      if (mounted) setState(() => _playing = null);
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _play(String key) async {
    await _player.stop();
    if (_playing == key) {
      setState(() => _playing = null);
      return;
    }
    setState(() => _playing = key);
    await _player.play(AssetSource('sounds/$key.wav'));
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final picking = widget.selected != null;
    return Scaffold(
      appBar: AppBar(title: Text(l.soundsTitle)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        for (final s in soundKeys)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: _selected == s ? c.accentSoft : c.surface,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: c.highContrast ? BorderSide(color: c.outline, width: 2) : BorderSide.none),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                leading: IconButton.filledTonal(
                  tooltip: '${l.preview} ${soundName(l, s)}',
                  onPressed: () => _play(s),
                  icon: Icon(_playing == s ? Icons.stop_rounded : Icons.play_arrow_rounded),
                ),
                title: Text(soundName(l, s), style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                trailing: picking ? Icon(_selected == s ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, color: _selected == s ? c.accent : c.inkSoft) : null,
                selected: _selected == s,
                onTap: picking ? () => setState(() => _selected = s) : () => _play(s),
              ),
            ),
          ),
        if (picking) ...[
          const SizedBox(height: 12),
          FilledButton(onPressed: () => context.pop(_selected), child: Text(l.done)),
        ],
      ]),
    );
  }
}
