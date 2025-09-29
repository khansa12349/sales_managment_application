// Product Category States
import 'package:sales_management_application/modules/product_master/screen/services/model/product_brand_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_category_model.dart';

abstract class ProductCategoryState {}

class ProductCategoryInitial extends ProductCategoryState {}

class ProductCategoryLoading extends ProductCategoryState {}

class ProductCategorySuccess extends ProductCategoryState {
  final List<ProductCategory> categories;
  ProductCategorySuccess(this.categories);
}

class ProductCategoryFailure extends ProductCategoryState {
  final String error;
  ProductCategoryFailure(this.error);
}

// Product Brand States
abstract class ProductBrandState {}

class ProductBrandInitial extends ProductBrandState {}

class ProductBrandLoading extends ProductBrandState {}

class ProductBrandSuccess extends ProductBrandState {
  final List<ProductBrand> brands;
  ProductBrandSuccess(this.brands);
}

class ProductBrandFailure extends ProductBrandState {
  final String error;
  ProductBrandFailure(this.error);
}

//Product master save
abstract class ProductMasterState {}

class ProductMasterInitial extends ProductMasterState {}

class ProductMasterLoading extends ProductMasterState {}

class ProductMasterSuccess extends ProductMasterState {
  final int productId;
  final String message;
  ProductMasterSuccess({required this.productId, required this.message});
}

class ProductMasterFailure extends ProductMasterState {
  final String error;
  ProductMasterFailure(this.error);
}
