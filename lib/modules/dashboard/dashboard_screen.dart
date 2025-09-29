import 'package:flutter/material.dart';
import 'package:sales_management_application/modules/auth/shared/custom_dashboard_card.dart';
import 'package:sales_management_application/modules/customer_master/screen/customer_master_screen.dart';
import 'package:sales_management_application/modules/product_master/screen/product_master_screen.dart';
import 'package:sales_management_application/modules/sales/screens/create_invoice_screen.dart';
import 'package:sales_management_application/modules/sales/screens/sales_report_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dashboardItems = [
      {
        "title": "Customer Master",
        "onTap": () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CustomerMasterScreen()),
            ),
        "colors": [Colors.pink.shade200, Colors.pink.shade300],
      },
      {
        "title": "Product Master",
        "onTap": () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProductMasterScreen()),
            ),
        "colors": [Colors.blue.shade200, Colors.blue.shade300],
      },
      {
        "title": "Create Invoice",
        "onTap": () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CreateInvoiceScreen()),
            ),
        "colors": [Colors.green.shade200, Colors.green.shade300],
      },
      {
        "title": "Sales Report",
        "onTap": () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SalesReportScreen()),
            ),
        "colors": [Colors.orange.shade200, Colors.orange.shade300],
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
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
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Welcome ",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Easily manage your customers, products, and invoices."
              "Track your sales in one place with detailed reports."
              "A smarter way to keep your business organized!",
              style:
                  TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: dashboardItems.length,
                itemBuilder: (context, index) {
                  final item = dashboardItems[index];
                  return CustomDashboardCard(
                    title: item["title"],
                    onTap: item["onTap"],
                    startColor: item["colors"][0],
                    endColor: item["colors"][1],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
