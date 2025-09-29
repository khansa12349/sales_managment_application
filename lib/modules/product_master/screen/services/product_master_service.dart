import 'package:sales_management_application/modules/product_master/screen/services/model/product_brand_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_category_model.dart';
import 'package:sales_management_application/modules/product_master/screen/services/model/product_master_model.dart';
import 'package:sales_management_application/shared/api_networking_layer.dart';

class ProductMasterService {
  final ApiNetworkingLayer _api = ApiNetworkingLayer();
//product categories
  Future<List<ProductCategory>> getProductCategories() async {
    final response = await _api.get('/product-category');
    final data = response.data['data'] as List<dynamic>;
    return data.map((json) => ProductCategory.fromJson(json)).toList();
  }

//product brands
  Future<List<ProductBrand>> getProductBrands() async {
    final response = await _api.get('/product-brand');
    final data = response.data['data'] as List<dynamic>;
    return data.map((json) => ProductBrand.fromJson(json)).toList();
  }

  //product master save
  Future<Map<String, dynamic>> saveProduct(ProductMaster product) async {
    final response =
        await _api.post('/product-master-save', data: product.toJson());
    return response.data;
  }
}
