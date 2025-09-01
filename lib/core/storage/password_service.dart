import 'package:hive_flutter/hive_flutter.dart';
import '../encryption/encryption_service.dart';
import 'hive_service.dart';
import '../../features/domain/entities/password_entry.dart';

class PasswordService {
  static Future<void> initializeHive() async {
    if (!Hive.isBoxOpen('passwordsBox')) {
      final encryptionKey = await HiveService.getEncryptionKey();
      await Hive.openBox(
        'passwordsBox',
        encryptionCipher: HiveAesCipher(encryptionKey),
      );
    }
  }

  static Box getBox() => Hive.box('passwordsBox');

  static List<PasswordEntry> getAllPasswords() {
    final box = getBox();
    return box.values.cast<PasswordEntry>().toList();
  }

  static Future<void> deletePasswordAt(int index) async {
    final box = getBox();
    await box.deleteAt(index);
  }

  static Future<String> decryptPassword(String encryptedPassword) async {
    final key = await HiveService.getEncryptionKey();
    final encryptionService = EncryptionService(key);
    return encryptionService.decryptText(encryptedPassword);
  }

  static PasswordEntry getEntryAt(int index) => getBox().getAt(index);
}
