import 'package:hive/hive.dart';

part 'password_entry.g.dart'; // Asegúrate de que esta línea esté presente

@HiveType(typeId: 0) // Asegúrate de que el typeId sea único
class PasswordEntry {
  @HiveField(0)
  final String service;

  @HiveField(1)
  final String username;

  @HiveField(2)
  final String password;

  @HiveField(3)
  final String? notes;

  PasswordEntry({
    required this.service,
    required this.username,
    required this.password,
    this.notes,
  });
}
