import 'package:chord_trainer/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows loading then the home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ChordTrainerApp());
    expect(find.text('טוען אקורדים…'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('Chord Trainer'), findsOneWidget);
    expect(find.text('בחר מצב אימון'), findsOneWidget);
  });
}
