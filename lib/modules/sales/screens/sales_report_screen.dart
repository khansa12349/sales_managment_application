import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sales_management_application/modules/sales/services/cubit/sales_cubit.dart';
import 'package:sales_management_application/modules/sales/services/cubit/sales_states.dart';
import 'package:sales_management_application/shared/custom_elevated_button.dart';

class SalesReportScreen extends StatefulWidget {
  const SalesReportScreen({super.key});

  @override
  State<SalesReportScreen> createState() => _SalesReportScreenState();
}

class _SalesReportScreenState extends State<SalesReportScreen> {
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  Future<void> _pickDate(TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      controller.text = DateFormat('yyyy-MM-dd').format(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SalesReportCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Report'),
        automaticallyImplyLeading: false,
        elevation: 0,
        flexibleSpace: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.purple.shade200, // start color
                  Colors.purple.shade300 // end color
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
      ),
      // appBar: AppBar(title: const Text("Sales Report")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Date Pickers
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _startDateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "Start Date",
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () => _pickDate(_startDateController),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _endDateController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "End Date",
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () => _pickDate(_endDateController),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Generate Button
            CustomElevatedButton(
              text: "Generate",
              onPressed: () {
                if (_startDateController.text.isEmpty ||
                    _endDateController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Select both start and end dates")),
                  );
                  return;
                }
                cubit.fetchReport(
                  startDate: _startDateController.text,
                  endDate: _endDateController.text,
                );
              },
            ),
            const SizedBox(height: 16),

            // Report Table
            Expanded(
              child: BlocBuilder<SalesReportCubit, SalesReportState>(
                builder: (context, state) {
                  if (state is SalesReportLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is SalesReportFailure) {
                    return Center(child: Text("Error: ${state.error}"));
                  } else if (state is SalesReportSuccess) {
                    if (state.report.isEmpty) {
                      return const Center(
                        child: Text("No sales found in this range"),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: state.report.length,
                      itemBuilder: (context, index) {
                        final report = state.report[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Invoice #: ${report.invoiceNumber}",
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text("Date: ${report.date}"),
                                const SizedBox(height: 4),
                                Text("Customer: ${report.customerName}"),
                                const SizedBox(height: 4),
                                Text(
                                    "\$${report.totalAmount.toStringAsFixed(2)}")
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }

                  return const SizedBox();
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
