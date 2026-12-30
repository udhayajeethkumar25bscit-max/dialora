import 'package:dialora/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Dialora homepage renders core sections', (tester) async {
    await tester.pumpWidget(const DialoraApp());

    expect(find.text('Dialora'), findsOneWidget);
    expect(
      find.text('Discover Regional Dialects & Living Culture'),
      findsOneWidget,
    );
    expect(find.text('Explore Dialects'), findsOneWidget);
    expect(find.text('Kongu Tamil'), findsOneWidget);
    expect(find.text('Bhojpuri'), findsOneWidget);
    expect(find.text('Culture Through Language'), findsOneWidget);
  });
}
