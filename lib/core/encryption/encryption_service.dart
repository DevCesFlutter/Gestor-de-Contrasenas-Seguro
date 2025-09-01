import 'dart:typed_data';

import 'package:encrypt/encrypt.dart' as encrypt;

class EncryptionService {
  final encrypt.Encrypter _encrypter;

  EncryptionService(Uint8List keyBytes)
      : _encrypter = encrypt.Encrypter(encrypt.AES(encrypt.Key(keyBytes)));

  // Cifrar texto
  String encryptText(String plainText) {
    final iv = encrypt.IV.fromSecureRandom(16); // IV aleatorio
    final encrypted = _encrypter.encrypt(plainText, iv: iv);
    // Guardar IV + texto cifrado, ambos en base64
    final combined = '${iv.base64}:${encrypted.base64}';
    return combined;
  }

  // Descifrar texto
  String decryptText(String combined) {
    final parts = combined.split(':');
    if (parts.length != 2) throw Exception('Formato de texto cifrado inválido');
    final iv = encrypt.IV.fromBase64(parts[0]);
    final encryptedText = parts[1];
    final decrypted = _encrypter.decrypt64(encryptedText, iv: iv);
    return decrypted;
  }
}
