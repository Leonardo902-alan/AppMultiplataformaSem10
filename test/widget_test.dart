import 'package:flutter_test/flutter_test.dart';
import 'package:hbo_max_lab/main.dart';

void main() {
  testWidgets('App inicia con hero y filas HBO', (WidgetTester tester) async {
    await tester.pumpWidget(const HboMaxLabApp());
    await tester.pumpAndSettle();

    expect(find.text('max'), findsOneWidget);
    expect(find.text('Reproducir'), findsWidgets);
  });
}
