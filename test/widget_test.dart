import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:routing_application/employee_details_screen.dart'; // adjust import as needed

void main() {
  testWidgets('Employee Payroll input screen loads', (WidgetTester tester) async {
    // Build our Employee input screen
    await tester.pumpWidget(MaterialApp(home: EmployeeScreen()));

    // Verify the title and input fields
    expect(find.text('Employee Details Screen'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(5));

    // Verify the submit button exists (use one of these):
    // expect(find.text('Submit details'), findsOneWidget); // <-- use exact label
    expect(find.byType(ElevatedButton), findsOneWidget); // <-- safer option
  });
}
