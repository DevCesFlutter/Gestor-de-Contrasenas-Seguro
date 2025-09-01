import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:secure_pass/features/domain/entities/password_entry.dart';
import '../../../core/storage/hive_service.dart';
import '../../../core/encryption/encryption_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Box passwordBox;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPasswords();
  }

  // Cargar contraseñas desde Hive de forma asincrónica.
  Future<void> _loadPasswords() async {
    // Cargar la caja de contraseñas
    passwordBox = await Hive.openBox('passwordsBox');
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Contraseñas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Implementar logout aquí
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator()) // Cargando
          : ValueListenableBuilder(
              valueListenable: passwordBox.listenable(),
              builder: (context, Box box, _) {
                if (box.isEmpty) {
                  return const Center(
                    child: Text(
                      'Aún no hay contraseñas guardadas.',
                      style: TextStyle(fontSize: 30),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: box.length,
                  itemBuilder: (context, index) {
                    final PasswordEntry entry = box.getAt(index);
                    return ListTile(
                      title: Text(entry.service),
                      subtitle: Text(entry.username),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deletePassword(entry, index),
                      ),
                      onTap: () async {
                        // Mostrar las contraseñas de forma segura
                        _showPasswordDetails(entry);
                      },
                    );
                  },
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add'),
        backgroundColor: const Color(0xFF00CC66),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  // Mostrar detalles de la contraseña de forma segura
  Future<void> _showPasswordDetails(PasswordEntry entry) async {
    showDialog(
      context: context,
      builder: (_) => FutureBuilder<String>(
        future: _decryptPassword(entry),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const AlertDialog(
              content: SizedBox(
                height: 60,
                child: Center(child: CircularProgressIndicator()),
              ),
            );
          }

          return AlertDialog(
            title: Text(entry.service),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Usuario: ${entry.username}'),
                const SizedBox(height: 8),
                Text('Contraseña: ${snapshot.data}'),
                if (entry.notes?.isNotEmpty ?? false)
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text('Notas: ${entry.notes}',
                        style:
                            TextStyle(color: Theme.of(context).primaryColor)),
                  ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cerrar'),
              ),
            ],
          );
        },
      ),
    );
  }

  // Método para desencriptar la contraseña
  Future<String> _decryptPassword(PasswordEntry entry) async {
    final encryptionKey = await HiveService.getEncryptionKey();
    final encryptionService = EncryptionService(encryptionKey);
    return encryptionService.decryptText(entry.password);
  }

  // Método para eliminar una contraseña
  void _deletePassword(PasswordEntry entry, int index) {
    setState(() {
      passwordBox.deleteAt(index); // Eliminar de la base de datos
    });
  }
}
