import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:repairmybike/data/providers/shared_preferences_provider.dart';
import 'package:repairmybike/models/subscription.dart';
import 'package:repairmybike/providers/subscription_provider.dart';
import 'package:repairmybike/ui/subscription_section.dart';

void main() {
  testWidgets('SubscriptionsPage renders inside ProviderScope without errors', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          subscriptionPlansProvider.overrideWith((ref) async => <SubscriptionPlan>[]),
        ],
        child: const MaterialApp(home: SubscriptionsPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Subscriptions'), findsOneWidget);
  });
}
