import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_master_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/product_master_service.dart';
import 'package:sales_management_application/modules/product_master/screen/services/cubit/product_master_states.dart';

// Product Category Cubit
class ProductCategoryCubit extends Cubit<ProductCategoryState> {
  final ProductMasterService _service;
  ProductCategoryCubit(this._service) : super(ProductCategoryInitial());

  Future<void> fetchProductCategories() async {
    emit(ProductCategoryLoading());
    try {
      final categories = await _service.getProductCategories();
      emit(ProductCategorySuccess(categories));
    } catch (e) {
      emit(ProductCategoryFailure('Failed to fetch categories: $e'));
    }
  }
}

// Product Brand Cubit
class ProductBrandCubit extends Cubit<ProductBrandState> {
  final ProductMasterService _service;
  ProductBrandCubit(this._service) : super(ProductBrandInitial());

  Future<void> fetchProductBrands() async {
    emit(ProductBrandLoading());
    try {
      final brands = await _service.getProductBrands();
      emit(ProductBrandSuccess(brands));
    } catch (e) {
      emit(ProductBrandFailure('Failed to fetch brands: $e'));
    }
  }
}

// product master save cubit
class ProductMasterCubit extends Cubit<ProductMasterState> {
  final ProductMasterService _service;

  ProductMasterCubit(this._service) : super(ProductMasterInitial());

  Future<void> saveProduct(ProductMaster product) async {
    emit(ProductMasterLoading());
    try {
      final response = await _service.saveProduct(product);
      emit(ProductMasterSuccess(
          productId: response['productId'], message: response['message']));
    } catch (e) {
      emit(ProductMasterFailure('Failed to save product: $e'));
    }
  }
}
