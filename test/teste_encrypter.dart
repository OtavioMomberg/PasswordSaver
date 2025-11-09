import 'package:flutter_test/flutter_test.dart';
import 'package:password_saver/encryptation/encrypt_service.dart';

void main() {
  group('EncryptService Tests', () {
    final encryptService = EncryptService();

    test('Encrypt and decrypt a simple password', () {
      final password = "tAsZe123";

      // Encrypt
      final encrypted = encryptService.encryptPassword(password);

      // Decrypt
      final decrypted = encryptService.decryptPassword(encrypted);

      // Check if the result is equal
      expect(decrypted, equals(password));
    });
  });
}
