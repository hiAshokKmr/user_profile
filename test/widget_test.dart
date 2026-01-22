import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
// Ensure this path matches your project structure
import 'package:user_profile/main.dart';

void main() {
  group('ProfileScreen Widget Tests', () {
    testWidgets(
      'Verify "My Account" menu item renders with correct text and icon',
      (WidgetTester tester) async {
        // 1. Build the ProfileApp.
        await tester.pumpWidget(const ProfileApp());

        // 2. Find the 'My Account' text.
        final myAccountText = find.text('My Account');
        expect(myAccountText, findsOneWidget);

        // 3. Find the specific Person icon associated with My Account.
        final personIcon = find.byIcon(Icons.person_outline);
        expect(personIcon, findsOneWidget);

        // 4. Ensure the item is wrapped in a clickable widget (TextButton).
        // We look for the ancestor of the text that is a TextButton.
        final textButton = find.ancestor(
          of: myAccountText,
          matching: find.byType(TextButton),
        );
        expect(textButton, findsAtLeastNWidgets(1));
      },
    );

    testWidgets('Verify Logout button is present', (WidgetTester tester) async {
      await tester.pumpWidget(const ProfileApp());

      expect(find.text('Log Out'), findsOneWidget);
      expect(find.byIcon(Icons.logout), findsOneWidget);
    });
  });
}
