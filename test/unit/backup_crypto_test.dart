import 'package:bloomcycle/features/reports/application/report_builder.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('encrypted backup round-trips and rejects a wrong password', () async {
    const json = '{"format":"bloomcycle-backup","periods":[]}';
    final bytes = await BackupCrypto.encrypt(json, 'correct horse');
    expect(String.fromCharCodes(bytes).contains('periods'), isFalse);
    expect(await BackupCrypto.decrypt(bytes, 'correct horse'), json);
    expect(() => BackupCrypto.decrypt(bytes, 'wrong password'), throwsA(anything));
  }, timeout: const Timeout(Duration(minutes: 2)));
}
