import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_brand_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_category_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/cubit/product_master_cubit.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_master_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/product_master_service.dart';
import 'package:sales_management_application/modules/product_master/screen/services/cubit/product_master_states.dart';
import 'package:sales_management_application/shared/custom_drop_down.dart';
import 'package:sales_management_application/shared/custom_elevated_button.dart';
import 'package:sales_management_application/shared/custom_text_field.dart';
import 'package:image_picker/image_picker.dart';

class ProductMasterScreen extends StatefulWidget {
  const ProductMasterScreen({super.key});

  @override
  State<ProductMasterScreen> createState() => _ProductMasterScreenState();
}

class _ProductMasterScreenState extends State<ProductMasterScreen> {
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _pricingRateController = TextEditingController();
  final TextEditingController _salesRateController = TextEditingController();

  XFile? _pickedImage;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = image;
      });
    }
  }

  void _saveProduct() {
    if (_productNameController.text.isEmpty ||
        _selectedCategory == null ||
        _selectedBrand == null ||
        _pricingRateController.text.isEmpty ||
        _salesRateController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final product = ProductMaster(
      name: _productNameController.text,
      categoryId: _selectedCategory!.id!,
      brandId: _selectedBrand!.id!,
      pricingRate: double.parse(_pricingRateController.text),
      salesRate: double.parse(_salesRateController.text),
    );

    context.read<ProductMasterCubit>().saveProduct(product);
  }

  late ProductCategoryCubit _categoryCubit;
  late ProductBrandCubit _brandCubit;
  ProductCategory? _selectedCategory;
  ProductBrand? _selectedBrand;

  @override
  void initState() {
    super.initState();
    _categoryCubit = ProductCategoryCubit(ProductMasterService());
    _categoryCubit.fetchProductCategories();

    _brandCubit = ProductBrandCubit(ProductMasterService());
    _brandCubit.fetchProductBrands();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProductMasterCubit, ProductMasterState>(
      listener: (context, state) {
        if (state is ProductMasterSuccess) {
          // Show success message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.green,
            ),
          );

          // Reset form
          _productNameController.clear();
          _pricingRateController.clear();
          _salesRateController.clear();
          setState(() {
            _selectedCategory = null;
            _selectedBrand = null;
            _pickedImage = null;
          });
        } else if (state is ProductMasterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.error),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Product Master'),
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
          padding: const EdgeInsets.all(16.0),
          child: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // === Product Image Section ===
                // const Text(
                //   'Product Image',
                //   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                // ),
                // const SizedBox(height: 10),
                // GestureDetector(
                //   onTap: _pickImage,
                //   child: Container(
                //     height: 150,
                //     width: double.infinity,
                //     color: Colors.grey[300],
                //     child: _pickedImage != null
                //         ? Image.file(
                //             File(_pickedImage!.path),
                //             fit: BoxFit.cover,
                //           )
                //         : const Icon(Icons.camera_alt, size: 50),
                //   ),
                // ),

                // const SizedBox(height: 20),

                // === Basic Information Section ===
                const Center(
                  child: Text(
                    'Basic Information',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 30),
                CustomTextField(
                  controller: _productNameController,
                  label: 'Product Name',
                ),
                const SizedBox(height: 16),

                // Category Dropdown
                BlocBuilder<ProductCategoryCubit, ProductCategoryState>(
                  bloc: _categoryCubit,
                  builder: (context, state) {
                    if (state is ProductCategoryLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is ProductCategoryFailure) {
                      return Text('Error: ${state.error}');
                    } else if (state is ProductCategorySuccess) {
                      return CustomDropdown<ProductCategory>(
                        label: 'Product Category',
                        value: _selectedCategory,
                        items: state.categories
                            .map((cat) => DropdownMenuItem(
                                  value: cat,
                                  child: Text(cat.name ?? ''),
                                ))
                            .toList(),
                        onChanged: (val) {
                          setState(() {
                            _selectedCategory = val;
                          });
                        },
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),

                const SizedBox(height: 10),
                // Brand Dropdown
                BlocBuilder<ProductBrandCubit, ProductBrandState>(
                  bloc: _brandCubit,
                  builder: (context, state) {
                    if (state is ProductBrandLoading) {
                      return const CircularProgressIndicator();
                    } else if (state is ProductBrandFailure) {
                      return Text('Error: ${state.error}');
                    } else if (state is ProductBrandSuccess) {
                      return CustomDropdown<ProductBrand>(
                        label: 'Product Brand',
                        value: _selectedBrand,
                        items: state.brands
                            .map((brand) => DropdownMenuItem(
                                  value: brand,
                                  child: Text(brand.name ?? ''),
                                ))
                            .toList(),
                        onChanged: (val) {
                          setState(() {
                            _selectedBrand = val;
                          });
                        },
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),

                const SizedBox(height: 20),

                // === Pricing Section ===
                const Center(
                  child: Text(
                    'Pricing',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 10),
                CustomTextField(
                  controller: _pricingRateController,
                  label: 'Pricing Rate',
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                CustomTextField(
                  controller: _salesRateController,
                  label: 'Sales Rate',
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 30),

                // === Save Button ===
                CustomElevatedButton(
                  text: "Save Product",
                  onPressed: _saveProduct,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
