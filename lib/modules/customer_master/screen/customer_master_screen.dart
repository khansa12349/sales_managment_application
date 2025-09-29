import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/customer_master/services/cubit/customer_master_cubit.dart';
import 'package:sales_management_application/modules/customer_master/services/cubit/customer_master_state.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_area_model.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_category_model.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_master_model.dart';
import 'package:sales_management_application/shared/custom_drop_down.dart';
import 'package:sales_management_application/shared/custom_elevated_button.dart';
import 'package:sales_management_application/shared/custom_text_field.dart';

class CustomerMasterScreen extends StatefulWidget {
  const CustomerMasterScreen({super.key});

  @override
  State<CustomerMasterScreen> createState() => _CustomerMasterScreenState();
}

class _CustomerMasterScreenState extends State<CustomerMasterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  CustomerArea? _selectedArea;
  CustomerCategory? _selectedCategory;

  void _resetForm() {
    _nameController.clear();
    _addressController.clear();
    setState(() {
      _selectedArea = null;
      _selectedCategory = null;
    });
  }

  void _saveCustomer() {
    final name = _nameController.text;
    final address = _addressController.text;

    if (name.isEmpty ||
        address.isEmpty ||
        _selectedArea == null ||
        _selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final customer = CustomerMaster(
      name: name,
      address: address,
      areaId: _selectedArea!.id!,
      categoryId: _selectedCategory!.id!,
    );

    context.read<CustomerMasterCubit>().saveCustomer(customer);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CustomerMasterCubit, CustomerMasterState>(
      listener: (context, state) {
        if (state is CustomerMasterSuccess) {
          // Show success message from API
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Customer saved! ID: ${state.customerId}"),
              backgroundColor: Colors.green,
            ),
          );
          _resetForm(); // Reset form fields and dropdowns
        } else if (state is CustomerMasterFailure) {
          // Show error message from API
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: const Text('Customer Master'),
          // actions: [
          //   IconButton(
          //     icon: const Icon(Icons.add),
          //     onPressed: () {
          //       _resetForm();
          //     },
          //   ),
          // ],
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
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Personal Information',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _nameController,
                  label: 'Customer Name',
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _addressController,
                  label: 'Address',
                ),
                const SizedBox(height: 16),

                // Customer Area Dropdown
                BlocBuilder<CustomerAreaCubit, CustomerAreaState>(
                  builder: (context, state) {
                    if (state is CustomerAreaLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is CustomerAreaFailure) {
                      return Text('Error: ${state.error}');
                    } else if (state is CustomerAreaSuccess) {
                      return CustomDropdown<CustomerArea>(
                        label: 'Customer Area',
                        value: _selectedArea,
                        items: state.areas
                            .map((area) => DropdownMenuItem<CustomerArea>(
                                  value: area,
                                  child: Text(area.name ?? ''),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedArea = value;
                          });
                        },
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),
                const SizedBox(height: 16),

                // Customer Category Dropdown
                BlocBuilder<CustomerCategoryCubit, CustomerCategoryState>(
                  builder: (context, state) {
                    if (state is CustomerCategoryLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is CustomerCategoryFailure) {
                      return Text('Error: ${state.error}');
                    } else if (state is CustomerCategorySuccess) {
                      return CustomDropdown<CustomerCategory>(
                        label: 'Customer Category',
                        value: _selectedCategory,
                        items: state.categories
                            .map((category) =>
                                DropdownMenuItem<CustomerCategory>(
                                  value: category,
                                  child: Text(category.name ?? ''),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value;
                          });
                        },
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),

                // Bottom Buttons
                const SizedBox(
                  height: 50,
                ),
                CustomElevatedButton(
                  text: "Save Customer",
                  onPressed: _saveCustomer,
                ),

                const SizedBox(
                  height: 10,
                ),
                // CustomElevatedButton(text: "Reset Form", onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
