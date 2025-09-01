import 'package:flutter/material.dart';
import 'package:pattern_lock/pattern_lock.dart';
import '../../../core/authentication/pattern_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _isLoading = false;
  bool _isFirstTime = true;
  String? _savedPattern;
  late Future<void> _initFuture;

  @override
  void initState() {
    super.initState();
    _initFuture = _initialize();
  }

  // Hacer la carga en segundo plano
  Future<void> _initialize() async {
    final pattern = await PatternService.loadSavedPattern();
    if (mounted) {
      setState(() {
        _savedPattern = pattern;
        _isFirstTime = pattern == null;
      });
    }
  }

  // Método para verificar el patrón
  Future<void> _onPatternComplete(List<int> pattern) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    final patternString = pattern.join(',');

    if (_isFirstTime) {
      await PatternService.savePattern(patternString);
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else if (patternString == _savedPattern) {
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/home');
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Patrón incorrecto'),
            backgroundColor: Colors.red,
          ),
        );
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<void>(
        future: _initFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          return SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 32),
                      Icon(Icons.lock_outlined,
                          size: 64, color: Theme.of(context).primaryColor),
                      const SizedBox(height: 32),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          _isFirstTime
                              ? 'Dibuja un patrón de desbloqueo para comenzara usar aces_pass'
                              : 'Ingresa tu patrón \n Para Acces_Pass',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ),
                      const SizedBox(height: 48),
                      if (_isLoading)
                        const CircularProgressIndicator()
                      else
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.7,
                          height: MediaQuery.of(context).size.width * 0.7,
                          child: PatternLock(
                            notSelectedColor: Theme.of(context).disabledColor,
                            selectedColor: Theme.of(context).primaryColor,
                            pointRadius: 8,
                            dimension: 3,
                            relativePadding: 0.7,
                            selectThreshold: 25,
                            onInputComplete: _onPatternComplete,
                          ),
                        ),
                      const SizedBox(height: 48),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
