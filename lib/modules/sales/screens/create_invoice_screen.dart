import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:sales_management_application/modules/sales/services/cubit/sales_cubit.dart';
import 'package:sales_management_application/modules/sales/services/cubit/sales_states.dart';
import 'package:sales_management_application/modules/sales/services/model/customer_model.dart';
import 'package:sales_management_application/modules/sales/services/model/product_model.dart';
import 'package:sales_management_application/shared/custom_elevated_button.dart';

class CreateInvoiceScreen extends StatefulWidget {
  const CreateInvoiceScreen({super.key});

  @override
  State<CreateInvoiceScreen> createState() => _CreateInvoiceScreenState();
}

class _CreateInvoiceScreenState extends State<CreateInvoiceScreen> {
  final TextEditingController _invoiceNumberController =
      TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  CustomerModel? _selectedCustomer;
  final Map<int, int> _quantities = {}; // productId -> qty
  List<Product> _products = []; // store fetched products

  @override
  void initState() {
    super.initState();
    context.read<InvoiceCubit>().fetchInvoiceNumber();
    context.read<CustomerModelCubit>().fetchCustomers();
    context.read<ProductCubit>().fetchProducts();
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  double _calculateTotal() {
    double total = 0.0;

    for (final entry in _quantities.entries) {
      final productId = entry.key;
      final qty = entry.value;

      // find the product index (safer than firstWhere with non-null return)
      final idx = _products.indexWhere((p) => p.id == productId);
      if (idx == -1) continue; // product not found, skip

      final product = _products[idx];
      // ignore: unnecessary_type_check
      final rate = product.salesRate is double
          ? product.salesRate
          : double.tryParse(product.salesRate.toString()) ?? 0.0;

      total += rate * qty;
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Invoice'),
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
      // appBar: AppBar(title: const Text('Create Invoice')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Invoice Info
                    BlocBuilder<InvoiceCubit, InvoiceState>(
                      builder: (context, state) {
                        if (state is InvoiceLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is InvoiceFailure) {
                          return Center(child: Text(state.error));
                        } else if (state is InvoiceSuccess) {
                          _invoiceNumberController.text =
                              state.invoice.invoiceNumber;
                          _dateController.text = state.invoice.date;

                          return Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _invoiceNumberController,
                                  readOnly: true,
                                  decoration: const InputDecoration(
                                    labelText: 'Invoice Number',
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: TextField(
                                  controller: _dateController,
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    labelText: 'Date',
                                    border: const OutlineInputBorder(),
                                    suffixIcon: IconButton(
                                      icon: const Icon(Icons.calendar_today),
                                      onPressed: _pickDate,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    const SizedBox(height: 20),

                    BlocBuilder<CustomerModelCubit, CustomerMasterState>(
                      builder: (context, state) {
                        if (state is CustomerMasterLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is CustomerMasterFailure) {
                          return Text("Error: ${state.error}");
                        } else if (state is CustomerMasterSuccess) {
                          return DropdownButtonFormField<CustomerModel>(
                            value: _selectedCustomer,
                            isExpanded: true,
                            items: state.customers.map((customer) {
                              return DropdownMenuItem(
                                value: customer,
                                child: Text(
                                    "${customer.name} - ${customer.address}"),
                              );
                            }).toList(),
                            onChanged: (val) {
                              setState(() {
                                _selectedCustomer = val;
                              });
                            },
                            decoration: const InputDecoration(
                              labelText: "Select Customer",
                              border: OutlineInputBorder(),
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    const SizedBox(height: 20),

                    BlocBuilder<ProductCubit, ProductState>(
                      builder: (context, state) {
                        if (state is ProductLoading) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (state is ProductFailure) {
                          return Text("Error: ${state.error}");
                        } else if (state is ProductSuccess) {
                          _products = state.products; // store products
                          return Column(
                            children: state.products.map((product) {
                              final qty = _quantities[product.id] ?? 0;
                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(
                                    children: [
                                      // Product info
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(product.name,
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.bold)),
                                            const SizedBox(height: 4),
                                            Text(
                                                "Sales Rate: \$${product.salesRate}"),
                                            Text(
                                              "Original Price: \$${product.pricingRate}",
                                              style: const TextStyle(
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      // Quantity buttons
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.remove),
                                            onPressed: () {
                                              setState(() {
                                                if (qty > 0) {
                                                  _quantities[product.id] =
                                                      qty - 1;
                                                }
                                              });
                                            },
                                          ),
                                          Text(qty.toString(),
                                              style: const TextStyle(
                                                  fontSize: 16)),
                                          IconButton(
                                            icon: const Icon(Icons.add),
                                            onPressed: () {
                                              setState(() {
                                                _quantities[product.id] =
                                                    qty + 1;
                                              });
                                            },
                                          ),
                                        ],
                                      ),

                                      // Delete
                                      IconButton(
                                        icon: const Icon(Icons.delete,
                                            color: Colors.red),
                                        onPressed: () {
                                          setState(() {
                                            _quantities.remove(product.id);
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Total Amount:",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          "\$${_calculateTotal().toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    BlocListener<SaveInvoiceCubit, SaveInvoiceState>(
                        listener: (context, state) {
                          if (state is SaveInvoiceSuccess) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(state.message),
                                backgroundColor: Colors.green,
                              ),
                            );
                            // Reset form
                            _products.clear();
                            _quantities.clear();
                            _selectedCustomer = null;
                            _invoiceNumberController.clear();
                            _dateController.clear();
                            setState(() {});
                          } else if (state is SaveInvoiceFailure) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(state.error),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        },
                        child: CustomElevatedButton(
                          text: "Save",
                          onPressed: () {
                            if (_selectedCustomer == null ||
                                _products.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        "Please select customer & products")),
                              );
                              return;
                            }

                            final productData = _products
                                .where((p) => (_quantities[p.id] ?? 0) > 0)
                                .map((p) => {
                                      'productId': p.id,
                                      'quantity': _quantities[p.id],
                                      'price': p.salesRate,
                                    })
                                .toList();

                            context.read<SaveInvoiceCubit>().saveInvoice(
                                  invoiceNumber: _invoiceNumberController.text,
                                  date: _dateController.text,
                                  customerId: _selectedCustomer!.id,
                                  totalAmount: _calculateTotal(),
                                  products: productData,
                                );
                          },
                        ))
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
