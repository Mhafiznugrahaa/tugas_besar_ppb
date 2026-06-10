import 'package:flutter_test/flutter_test.dart';
import 'package:it_english_learn/app/app.dart';

void main() {
  testWidgets('App smoke test - renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ITEnglishLearnApp());
    expect(find.byType(ITEnglishLearnApp), findsOneWidget);
  });
}
