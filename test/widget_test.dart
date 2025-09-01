import 'package:flutter_test/flutter_test.dart';
import 'package:secure_pass/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive/hive.dart';

void main() {
  setUp(() async {
    // Limpia SharedPreferences y Hive antes de cada test
    SharedPreferences.setMockInitialValues({});
    await Hive.deleteBoxFromDisk('passwordsBox');
  });

  testWidgets('App muestra LoginPage al iniciar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verifica que el LoginPage esté presente
    expect(find.text('Dibuja un patrón de desbloqueo'), findsOneWidget);
  });
}
