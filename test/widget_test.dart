import 'package:flutter_test/flutter_test.dart';
import 'package:cyber_quiz/app.dart';

void main() {
  testWidgets('App starts without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const CyberQuizApp());
    expect(find.byType(CyberQuizApp), findsOneWidget);
  });
}
