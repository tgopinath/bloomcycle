import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app.dart';
import '../../../app/state.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/security/app_lock.dart';
import '../../../core/theme/tokens.dart';
import '../../../shared/components/components.dart';
import '../../reports/presentation/data_screen.dart';

class LockScreen extends ConsumerStatefulWidget {
  const LockScreen({super.key});
  @override
  ConsumerState<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends ConsumerState<LockScreen> {
  final _pin = TextEditingController();
  String? _error;

  @override
  void initState() {
    super.initState();
    if (ref.read(prefsProvider).lockMode == 'biometric') {
      WidgetsBinding.instance.addPostFrameCallback((_) => _bio());
    }
  }

  @override
  void dispose() {
    _pin.dispose();
    super.dispose();
  }

  Future<void> _bio() async {
    final ok = await AppLock.instance.authenticate(L.of(context).unlockReason);
    if (ok) ref.read(lockProvider.notifier).unlock();
  }

  Future<void> _check() async {
    final ok = await AppLock.instance.checkPin(_pin.text);
    if (!mounted) return;
    if (ok) {
      ref.read(lockProvider.notifier).unlock();
    } else {
      setState(() => _error = L.of(context).wrongPin);
      _pin.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final c = context.bc;
    final mode = ref.watch(prefsProvider).lockMode;
    return Material(
      color: c.background,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const BloomMark(size: 84),
              const SizedBox(height: 18),
              Semantics(header: true, child: Text(l.lockedTitle, style: context.tt.headlineMedium)),
              const SizedBox(height: 24),
              if (mode == 'pin') ...[
                SizedBox(
                  width: 240,
                  child: TextField(
                    controller: _pin,
                    autofocus: true,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 26, letterSpacing: 10),
                    decoration: InputDecoration(labelText: l.enterPin, errorText: _error, counterText: ''),
                    onSubmitted: (_) => _check(),
                  ),
                ),
                const SizedBox(height: 14),
                FilledButton(onPressed: _check, child: Text(l.unlock)),
                TextButton(
                  onPressed: () async {
                    final ok = await confirmDialog(context, title: l.forgotPin, body: l.forgotPinBody, confirm: l.eraseAndReset, destructive: true);
                    if (ok && context.mounted) await eraseEverything(context, ref);
                  },
                  child: Text(l.forgotPin),
                ),
              ] else
                FilledButton.icon(onPressed: _bio, icon: const Icon(Icons.fingerprint_rounded), label: Text(l.unlock)),
            ]),
          ),
        ),
      ),
    );
  }
}
