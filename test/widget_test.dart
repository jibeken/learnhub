import 'package:flutter_test/flutter_test.dart';
import 'package:final_project/app.dart';

void main() {
  testWidgets('App loads', (WidgetTester tester) async {
    await tester.pumpWidget(const LearnHubApp());
  });
}