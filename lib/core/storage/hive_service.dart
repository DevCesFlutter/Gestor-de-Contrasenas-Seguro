import 'package:hive/hive.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:typed_data';
import 'dart:convert';

class HiveService {
  static final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  static const String _encryptionKeyStorageKey =
      'encryption_key'; // Clave para guardar en secure storage

  // Método para obtener la clave de cifrado desde Secure Storage (si no existe, la genera)
  static Future<Uint8List> getEncryptionKey() async {
    // Intentar obtener la clave de cifrado
    String? storedKey =
        await _secureStorage.read(key: _encryptionKeyStorageKey);

    if (storedKey == null) {
      // Si no existe, generamos una nueva clave de 32 bytes
      final newKey =
          List<int>.generate(32, (i) => i); // Genera una clave de 32 bytes
      String newKeyString =
          base64Encode(newKey); // Convertimos a base64 para almacenarla
      await _secureStorage.write(
          key: _encryptionKeyStorageKey, value: newKeyString);

      return Uint8List.fromList(newKey);
    } else {
      // Si ya existe, la decodificamos de base64
      return Uint8List.fromList(base64Decode(storedKey));
    }
  }

  // Método para abrir la caja de Hive con cifrado
  static Future<Box> openPasswordBox(Uint8List encryptionKey) async {
    return await Hive.openBox(
      'passwordsBox',
      encryptionCipher: HiveAesCipher(encryptionKey),
    );
  }
}
