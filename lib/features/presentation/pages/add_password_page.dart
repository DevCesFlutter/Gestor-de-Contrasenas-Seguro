import 'package:flutter/material.dart';
import 'package:secure_pass/core/encryption/encryption_service.dart';
import 'package:secure_pass/core/storage/hive_service.dart';
import 'package:secure_pass/features/domain/entities/password_entry.dart';

class AddPasswordPage extends StatefulWidget {
  const AddPasswordPage({super.key});

  @override
  State<AddPasswordPage> createState() => _AddPasswordPageState();
}

class _AddPasswordPageState extends State<AddPasswordPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _serviceController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _serviceController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _savePassword() async {
    if (_formKey.currentState!.validate()) {
      final service = _serviceController.text.trim();
      final username = _usernameController.text.trim();
      final password = _passwordController.text.trim();
      final notes = _notesController.text.trim();

      // Obtener la clave de cifrado y la caja de Hive
      final encryptionKey = await HiveService.getEncryptionKey();
      final encryptionService = EncryptionService(encryptionKey);
      final box = await HiveService.openPasswordBox(encryptionKey);

      // Cifrar la contraseña antes de guardarla
      final encryptedPassword = encryptionService.encryptText(password);

      // Crear la entrada y guardarla
      final entry = PasswordEntry(
        service: service,
        username: username,
        password: encryptedPassword,
        notes: notes.isEmpty ? null : notes,
      );
      await box.add(entry);

      Navigator.pop(context); // Volver a la HomePage
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Contraseña')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _serviceController,
                decoration: const InputDecoration(labelText: 'Servicio'),
                validator: (value) =>
                    value!.isEmpty ? 'Este campo es obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Usuario o Correo',
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Este campo es obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                decoration: const InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
                validator: (value) =>
                    value!.isEmpty ? 'Este campo es obligatorio' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notas (opcional)',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _savePassword,
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
