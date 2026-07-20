import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proovit/src/app.dart';

void main() {
  testWidgets('renders ProovIt starter shell', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: ProovItApp()));

    await tester.pumpAndSettle();

    expect(find.text('ProovIt'), findsNWidgets(2));
    expect(find.text('Flutter foundation ready.'), findsOneWidget);
    expect(find.text('API Base URL'), findsOneWidget);
  });
}
