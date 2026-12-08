import 'package:example/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl_phone_field_v2/country_picker_dialog.dart';
import 'package:intl_phone_field_v2/intl_phone_field.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('IntlPhoneField works inside a material_ui app', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(tester.takeException(), isNull);

    final phoneField = find.byType(IntlPhoneField);
    expect(phoneField, findsOneWidget);

    // Typing a number.
    final input = find.descendant(of: phoneField, matching: find.byType(EditableText));
    expect(input, findsOneWidget);
    await tester.enterText(input, '1712345678');
    await tester.pump();
    expect(find.text('1712345678'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Opening the country picker.
    await tester.tap(find.descendant(of: phoneField, matching: find.byType(InkWell)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CountryPickerDialog), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Searching and picking a country.
    final search = find.descendant(of: find.byType(CountryPickerDialog), matching: find.byType(EditableText));
    await tester.enterText(search, 'Bangladesh');
    await tester.pump();
    await tester.tap(find.widgetWithText(ListTile, 'Bangladesh'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(CountryPickerDialog), findsNothing);
    expect(find.descendant(of: phoneField, matching: find.text('+880')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
