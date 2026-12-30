import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/database/database.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/security/app_lock.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';

final _consentsProvider = StreamProvider<List<ConsentRecord>>((ref) => ref.watch(dbProvider).watchConsents());

class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final c = context.bc;
    final p = ref.watch(prefsProvider);
    final set = ref.read(prefsProvider.notifier).set;
    final db = ref.read(dbProvider);
    final consents = ref.watch(_consentsProvider).value ?? const <ConsentRecord>[];

    Future<void> explicit(bool on) async {
      if (on) {
        final ok = await confirmDialog(context, title: l.explicitConsentTitle, body: l.explicitConsentBody, confirm: l.allow);
        if (!ok) return;
      }
      await set({'privacy.explicit': on});
      await db.recordConsent('explicit_notifications', on);
      await ref.read(actionsProvider).reschedule();
    }

    Future<void> speak(bool on) async {
      if (on) {
        final ok = await confirmDialog(context, title: l.speakConsentTitle, body: l.speakConsentBody, confirm: l.allow);
        if (!ok) return;
      }
      await set({'privacy.speakSensitive': on});
      await db.recordConsent('spoken_health_info', on);
    }

    Future<void> lockMode(String mode) async {
      if (mode == 'biometric') {
        if (!await AppLock.instance.biometricAvailable()) {
          if (context.mounted) toast(context, l.biometricUnavailable);
          return;
        }
        if (!context.mounted) return;
        if (!await AppLock.instance.authenticate(l.unlockReason)) return;
      }
      if (mode == 'pin') {
        if (!context.mounted) return;
        final pin = await _askPin(context, l);
        if (pin == null) return;
        await AppLock.instance.setPin(pin);
      }
      if (mode != 'pin') await AppLock.instance.clearPin();
      await set({'privacy.lock': mode});
    }

    String consentName(String k) => switch (k) {
          'spoken_health_info' => l.conSpoken,
          'explicit_notifications' => l.conExplicit,
          'fertility_view' => l.conFertility,
          _ => l.conExport,
        };

    return Scaffold(
      appBar: AppBar(title: Text(l.privacySecurity)),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 40), children: [
        BloomCard(
          color: c.sage,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.shield_outlined, color: c.success),
            const SizedBox(width: 12),
            Expanded(child: Text(l.dataStaysHere, style: TextStyle(color: c.ink, height: 1.35))),
          ]),
        ),
        const SizedBox(height: 14),
        BloomCard(
          child: Column(children: [
            BloomSwitchTile(title: l.privateMode, subtitle: l.privateModeHint, value: !p.explicitNotifications, onChanged: (v) => explicit(!v)),
            const Divider(),
            BloomSwitchTile(title: l.speakSensitive, subtitle: l.speakSensitiveHint, value: p.speakSensitive, onChanged: speak),
            const Divider(),
            BloomSwitchTile(
              title: l.hidePreview,
              value: p.hidePreview,
              onChanged: (v) async {
                await set({'privacy.hidePreview': v});
                await AppLock.instance.setSecureWindow(v);
              },
            ),
          ]),
        ),
        const SizedBox(height: 14),
        SectionTitle(l.appLock),
        BloomCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Wrap(spacing: 8, runSpacing: 8, children: [
              BloomChip(label: l.lockNone, selected: p.lockMode == 'none', onTap: () => lockMode('none')),
              BloomChip(label: l.lockBiometric, emoji: '👆', selected: p.lockMode == 'biometric', onTap: () => lockMode('biometric')),
              BloomChip(label: l.lockPin, emoji: '🔢', selected: p.lockMode == 'pin', onTap: () => lockMode('pin')),
            ]),
            if (p.lockMode != 'none') ...[
              const SizedBox(height: 14),
              Text(l.lockTimeout, style: context.tt.titleMedium),
              const SizedBox(height: 8),
              Wrap(spacing: 8, children: [
                for (final s in [0, 60, 300, 900])
                  BloomChip(label: s == 0 ? l.immediately : l.afterMinutes(s ~/ 60), selected: p.lockTimeout == s, onTap: () => set({'privacy.timeout': s})),
              ]),
            ],
          ]),
        ),
        const SizedBox(height: 14),
        SectionTitle(l.voiceProcessing),
        BloomCard(child: Text(p.onDeviceOnly ? l.voiceOnDevice : l.voiceProvider, style: TextStyle(color: c.ink, height: 1.35))),
        const SizedBox(height: 14),
        NavTile(icon: Icons.folder_open_rounded, title: l.yourData, onTap: () => context.push('/settings/data')),
        NavTile(icon: Icons.policy_outlined, title: l.privacyPolicy, onTap: () => context.push('/legal/privacy')),
        if (consents.isNotEmpty) ...[
          const SizedBox(height: 14),
          SectionTitle(l.consentHistory),
          BloomCard(
            child: Column(children: [
              for (final r in consents.take(20))
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  title: Text(consentName(r.kind), style: TextStyle(color: c.ink, fontWeight: FontWeight.w600)),
                  subtitle: Text(DateFormat.yMMMd(l.localeName).add_jm().format(r.at.toLocal())),
                  trailing: Text(r.granted ? l.consentGranted : l.consentWithdrawn, style: TextStyle(color: r.granted ? c.accent : c.inkSoft, fontWeight: FontWeight.w700)),
                ),
            ]),
          ),
        ],
      ]),
    );
  }

  Future<String?> _askPin(BuildContext context, L l) async {
    Future<String?> ask(String title) {
      final ctl = TextEditingController();
      return showDialog<String>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(title),
          content: TextField(controller: ctl, autofocus: true, obscureText: true, keyboardType: TextInputType.number, maxLength: 6),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, ctl.text), child: Text(l.continueLabel)),
          ],
        ),
      );
    }

    final a = await ask(l.setPin);
    if (a == null || a.length < 4 || int.tryParse(a) == null) return null;
    if (!context.mounted) return null;
    final b = await ask(l.confirmPin);
    if (a != b) {
      if (context.mounted) toast(context, l.pinMismatch);
      return null;
    }
    return a;
  }
}
