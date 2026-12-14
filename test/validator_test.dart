import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

void main() {
  test('QrValidator.validate succeeds with QrVersions.auto', () {
    final result = QrValidator.validate(
      data: 'Hello, QR!',
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.low,
    );
    expect(result.isValid, isTrue);
    expect(result.status, QrValidationStatus.valid);
    expect(result.qrCode, isNotNull);
  });

  test('QrValidator.validate respects fixed version when data fits', () {
    final result = QrValidator.validate(
      data: 'Hello',
      version: 2,
      errorCorrectionLevel: QrErrorCorrectLevel.medium,
    );
    expect(result.isValid, isTrue);
    expect(result.qrCode?.typeNumber, 2);
  });

  test(
    'QrValidator.validate returns contentTooLong when data exceeds fixed version',
    () {
      final result = QrValidator.validate(
        data: 'This string is way too long for QR version 1!',
        version: 1,
        errorCorrectionLevel: QrErrorCorrectLevel.high,
      );
      expect(result.isValid, isFalse);
      expect(result.status, QrValidationStatus.contentTooLong);
      expect(result.error, isNotNull);
    },
  );
}
