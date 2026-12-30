import 'package:dialora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Dialora homepage renders core sections and top nav bar', (
    tester,
  ) async {
    await tester.pumpWidget(const DialoraApp());

    expect(find.text('Dialora'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Activities'), findsOneWidget);
    expect(find.text('My Record'), findsOneWidget);

    expect(
      find.text('Discover Regional Dialects & Living Culture'),
      findsOneWidget,
    );
    expect(find.text('Explore Dialects'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
    expect(find.text('Bhojpuri'), findsOneWidget);
    expect(find.text('Culture Through Language'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Back to Home'), findsOneWidget);
  });
}
