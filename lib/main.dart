import 'package:flutter/material.dart';
import 'employee_details_screen.dart';
import 'employee_result_screen.dart';

void main() {
  runApp(MaterialApp(
    title: "Employee Payroll Calculation",
    initialRoute: '/',
    routes: {
      '/': (context) => EmployeeScreen(),
      '/result': (context) => EmployeeResultScreen(),
    },
  ));
}
