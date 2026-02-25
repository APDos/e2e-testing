import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_e2e_sandbox/main.dart';

void main() {
  testWidgets('home screen navigation buttons show up', (tester) async {
    await tester.pumpWidget(const E2eSandboxApp());

    expect(find.byKey(const Key('home_title')), findsOneWidget);
    expect(find.byKey(const Key('nav_to_forms')), findsOneWidget);
    expect(find.byKey(const Key('nav_to_list')), findsOneWidget);
    expect(find.byKey(const Key('nav_to_details')), findsOneWidget);
  });

  testWidgets('can fill and submit the form', (tester) async {
    await tester.pumpWidget(const E2eSandboxApp());

    await tester.tap(find.byKey(const Key('nav_to_forms')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('name_field')), 'Alice');
    await tester.enterText(find.byKey(const Key('email_field')), 'alice@example.com');

    await tester.tap(find.byKey(const Key('submit_button')));
    await tester.pumpAndSettle();

    expect(
      find.byKey(const Key('submission_summary')),
      findsOneWidget,
    );
  });
}

