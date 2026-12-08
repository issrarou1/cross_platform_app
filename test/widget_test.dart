import 'package:flutter_test/flutter_test.dart';
import 'package:cross_platform_app/main.dart';

void main() {
  testWidgets('Login page displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login'), findsNWidgets(2));
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
  });
}