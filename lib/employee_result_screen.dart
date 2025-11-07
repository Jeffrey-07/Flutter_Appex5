import 'package:flutter/material.dart';
import 'employee_data_model.dart';

class EmployeeResultScreen extends StatelessWidget {
  const EmployeeResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final employee = ModalRoute.of(context)!.settings.arguments as Employee;

    final double grossSalary = employee.basicSalary + employee.allowances;
    final double netSalary = grossSalary - employee.deductions;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Employee Payroll Result"),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text("Employee Name"),
                subtitle: Text(employee.name),
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.badge),
                title: const Text("Employee ID"),
                subtitle: Text(employee.id),
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.attach_money),
                title: const Text("Basic Salary"),
                subtitle: Text("${employee.basicSalary}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.card_giftcard),
                title: const Text("Allowances"),
                subtitle: Text("${employee.allowances}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.money_off),
                title: const Text("Deductions"),
                subtitle: Text("${employee.deductions}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.calculate),
                title: const Text("Gross Salary"),
                subtitle: Text("${grossSalary.toStringAsFixed(2)}"),
              ),
            ),
            Card(
              elevation: 4,
              margin: const EdgeInsets.all(10),
              child: ListTile(
                leading: const Icon(Icons.account_balance_wallet),
                title: const Text("Net Salary"),
                subtitle: netSalary < employee.basicSalary
                    ? Text(
                        "Net Salary: ${netSalary.toStringAsFixed(2)}\nHigh deductions detected!",
                        style: const TextStyle(color: Colors.red),
                      )
                    : Text(
                        "Net Salary: ${netSalary.toStringAsFixed(2)}\nPayroll calculated successfully.",
                        style: const TextStyle(color: Colors.green),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
