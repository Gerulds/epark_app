import 'package:flutter_test/flutter_test.dart';
import 'package:first_app/main.dart'; // Importa el archivo donde está tu EParkApp

void main() {
  testWidgets('El app arranca y muestra la pantalla de Registro', (WidgetTester tester) async {
    // 1. Construimos la app con tu nueva clase principal
    await tester.pumpWidget(const EParkApp());

    // 2. Esperamos a que la pantalla cargue completamente
    await tester.pumpAndSettle();

    // 3. Verificamos que el título "Registro" exista en la pantalla
    expect(find.text('Registro'), findsOneWidget);
  });
} 