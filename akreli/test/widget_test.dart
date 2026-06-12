import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:akreli/main.dart';
import 'package:akreli/providers/auth_provider.dart';
import 'package:akreli/providers/booking_provider.dart';
import 'package:akreli/providers/car_provider.dart';
import 'package:akreli/providers/favorites_provider.dart';
import 'package:akreli/providers/locale_provider.dart';
import 'package:akreli/providers/theme_provider.dart';

void main() {
  Widget buildTestApp() {
    SharedPreferences.setMockInitialValues({});

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CarProvider()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
      ],
      child: const AkreliApp(),
    );
  }

  Future<void> signIn(WidgetTester tester) async {
    await tester.pumpWidget(buildTestApp());
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Se connecter'));
    await tester.pump(const Duration(seconds: 1));
    await tester.pump();
  }

  testWidgets('Akreli home displays search and available cars', (tester) async {
    await signIn(tester);

    expect(find.text('Akreli'), findsOneWidget);
    expect(find.text('Réservez votre voiture'), findsOneWidget);
    expect(find.text('Localisation, marque ou modèle'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('9 voitures disponibles'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('9 voitures disponibles'), findsOneWidget);
  });

  testWidgets('Search filters cars by model', (tester) async {
    await signIn(tester);

    await tester.enterText(
      find.byType(EditableText),
      'Tesla',
    );
    await tester.pump();

    await tester.scrollUntilVisible(
      find.text('1 voitures disponibles'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('1 voitures disponibles'), findsOneWidget);
    expect(find.text('Tesla Model 3'), findsOneWidget);
  });
}
