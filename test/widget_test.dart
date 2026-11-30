import 'package:flutter_test/flutter_test.dart';
import 'package:isyaratku/main.dart';

void main() {
  testWidgets('Smoke test Isyaratku', (WidgetTester tester) async {
    await tester.pumpWidget(const IsyaratkuApp());
    expect(find.text('ISYARATKU'), findsOneWidget);
  });
}