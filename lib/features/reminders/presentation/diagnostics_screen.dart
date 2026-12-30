import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/actions.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/notifications/reminder_scheduler.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';

class DiagnosticsScreen extends ConsumerStatefulWidget {
  const DiagnosticsScreen({super.key});
  @override
  ConsumerState<DiagnosticsScreen> createState() => _DiagnosticsScreenState();
}

class _DiagnosticsScreenState extends ConsumerState<DiagnosticsScreen> with WidgetsBindingObserver {
  bool? _enabled, _exact;
  int _pending = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final s = ReminderScheduler.instance;
    final e = await s.notificationsEnabled();
    final x = await s.canExact();
    final p = await s.pendingCount();
    if (mounted) {
      setState(() {
        _enabled = e;
        _exact = x;
        _pending = p;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    Widget row(String title, String value, {bool ok = true, Widget? action, String? hint}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(ok ? Icons.check_circle_rounded : Icons.error_outline_rounded, color: ok ? c.success : c.error),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: c.ink)),
                Text(value, style: context.tt.bodyMedium),
                if (hint != null) Text(hint, style: context.tt.bodyMedium?.copyWith(fontSize: 13)),
                if (action != null) action,
              ]),
            ),
          ]),
        );
    String yn(bool? v) => v == null ? l.unknown : (v ? l.on : l.off);
    return Scaffold(
      appBar: AppBar(title: Text(l.diagnostics)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        BloomCard(
          child: Column(children: [
            row(l.diagNotifications, yn(_enabled),
                ok: _enabled != false,
                action: _enabled == false
                    ? TextButton(
                        onPressed: () async {
                          await ReminderScheduler.instance.requestPermission();
                          _refresh();
                        },
                        child: Text(l.allow))
                    : null),
            if (Platform.isAndroid)
              row(l.diagExact, yn(_exact),
                  ok: _exact != false,
                  hint: l.diagExactHint,
                  action: _exact == false
                      ? TextButton(
                          onPressed: () async {
                            await ReminderScheduler.instance.requestExact();
                            await ref.read(actionsProvider).reschedule();
                            _refresh();
                          },
                          child: Text(l.allow))
                      : null),
            row(l.diagPending, '$_pending'),
            row(l.diagTimezone, ReminderScheduler.instance.timeZone),
          ]),
        ),
        const SizedBox(height: 14),
        BloomCard(
          color: c.peach,
          child: Text(Platform.isIOS ? l.diagIosFocus : l.diagBattery, style: TextStyle(color: c.ink)),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: () async {
            await ReminderScheduler.instance.requestPermission();
            await ReminderScheduler.instance.showTest(ref.read(lProvider), ref.read(prefsProvider), ref.read(prefsProvider).reminderStyle, 'gentle_bell');
            await ref.read(dbProvider).addHistory('test', 'test', DateTime.now(), 'delivered');
            if (context.mounted) toast(context, l.testSent);
            _refresh();
          },
          icon: const Icon(Icons.notifications_active_outlined),
          label: Text(l.sendTest),
        ),
      ]),
    );
  }
}
