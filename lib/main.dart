import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:secure_pass/core/storage/hive_service.dart';
import 'package:secure_pass/features/domain/entities/password_entry.dart';
import 'app/router.dart';
import 'app/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa Hive y registra adaptadores
  await Hive.initFlutter();
  Hive.registerAdapter(PasswordEntryAdapter());

  // Inicializa la caja de contraseñas
  final encryptionKey = await HiveService.getEncryptionKey();
  await HiveService.openPasswordBox(encryptionKey);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aces_Pass',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: '/', // Asegúrate de tener la ruta de inicio
    );
  }
}
