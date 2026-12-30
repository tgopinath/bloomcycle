import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';

import '../database/database.dart';

/// Biometric / PIN lock. The PIN is stored only as a salted SHA-256 in Keychain / Keystore.
class AppLock {
  AppLock._();
  static final instance = AppLock._();
  static const _pinKey = 'bc.pin';
  static const _secure = MethodChannel('bloomcycle/secure_window');

  final _auth = LocalAuthentication();
  FlutterSecureStorage get _storage => DatabaseOpener.storage;

  Future<bool> biometricAvailable() async {
    try {
      return await _auth.isDeviceSupported() && await _auth.canCheckBiometrics;
    } catch (_) {
      return false;
    }
  }

  Future<bool> authenticate(String reason) async {
    try {
      return await _auth.authenticate(localizedReason: reason, persistAcrossBackgrounding: true);
    } catch (_) {
      return false;
    }
  }

  Future<void> setPin(String pin) async {
    final salt = base64Encode(List.generate(16, (_) => Random.secure().nextInt(256)));
    final h = sha256.convert(utf8.encode('$salt:$pin')).toString();
    await _storage.write(key: _pinKey, value: '$salt\$$h');
  }

  Future<bool> checkPin(String pin) async {
    final v = await _storage.read(key: _pinKey);
    if (v == null) return false;
    final parts = v.split(r'$');
    return sha256.convert(utf8.encode('${parts[0]}:$pin')).toString() == parts[1];
  }

  Future<void> clearPin() => _storage.delete(key: _pinKey);

  /// Android: FLAG_SECURE hides the app in recent apps and blocks screenshots.
  Future<void> setSecureWindow(bool on) async {
    if (!Platform.isAndroid) return;
    try {
      await _secure.invokeMethod('setSecure', on);
    } catch (_) {}
  }
}
