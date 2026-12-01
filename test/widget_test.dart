import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saiyome/screens/purchase_decision_page.dart';

void main() {
  testWidgets('purchase decision opens without focusing an input', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PurchaseDecisionPage(
          currentRemainingBudget: 41000,
          remainingDays: 28,
          averageDailySpending: 900,
          languageCode: 'ja',
        ),
      ),
    );
    await tester.pump();

    expect(find.text('これ、買って大丈夫？'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
    final editableFields = tester.widgetList<EditableText>(
      find.byType(EditableText),
    );
    expect(editableFields.every((field) => !field.focusNode.hasFocus), isTrue);
  });
}
