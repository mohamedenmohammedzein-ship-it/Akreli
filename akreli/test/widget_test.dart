import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:akreli/main.dart';

void main() {
  testWidgets('Akreli home displays search and available cars', (tester) async {
    await tester.pumpWidget(const AkreliApp());

    expect(find.text('Akreli'), findsOneWidget);
    expect(find.text('Reservez votre voiture'), findsOneWidget);
    expect(find.text('Localisation, marque ou modele'), findsOneWidget);
    expect(find.text('3 voitures disponibles'), findsOneWidget);
  });

  testWidgets('Search filters cars by model', (tester) async {
    await tester.pumpWidget(const AkreliApp());

    await tester.enterText(
      find.byType(EditableText),
      'Tesla',
    );
    await tester.pump();

    expect(find.text('1 voitures disponibles'), findsOneWidget);
    expect(find.text('Tesla Model 3'), findsOneWidget);
  });
}
