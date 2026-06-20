import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:matmatch/main.dart';

void main() {
  setUpAll(() async {
    // Load a mock environment for tests
    dotenv.testLoad(fileInput: 'GEMINI_API_KEY=test_api_key_12345');
  });

  testWidgets('MatMatch login screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MatMatchApp());

    // Verify that the title 'MatMatch' is displayed.
    expect(find.text('MatMatch'), findsOneWidget);

    // Verify that the login button 'GİRİŞ YAP' is displayed.
    expect(find.text('GİRİŞ YAP'), findsOneWidget);

    // Verify that the e-mail input hint exists
    expect(find.text('@email.com'), findsOneWidget);
  });
}
