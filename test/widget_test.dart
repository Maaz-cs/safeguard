import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:safeguard_app/main.dart';
import 'package:safeguard_app/app_state.dart';

void main() {
  testWidgets('Welcome Screen rendering test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AppState(),
        child: const SafeGuardApp(),
      ),
    );

    // Verify presence of Welcome Screen identifiers
    expect(find.text('Safe Guard'), findsOneWidget);
    expect(find.text('You are not alone.\nYour safety is our priority.'), findsOneWidget);
  });

  testWidgets('Login button navigates to dashboard after valid credentials',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (context) => AppState(),
        child: const SafeGuardApp(),
      ),
    );

    await tester.tap(find.text('Log in / Register'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'user@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'Secret123');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Your calm support hub'), findsOneWidget);
  });
}
