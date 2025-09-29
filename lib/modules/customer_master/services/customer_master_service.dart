import 'package:sales_management_application/modules/customer_master/services/model/customer_area_model.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_category_model.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_master_model.dart';
import 'package:sales_management_application/shared/api_networking_layer.dart';

class CustomerMasterService {
  final ApiNetworkingLayer _api = ApiNetworkingLayer();
//customer area
  Future<List<CustomerArea>> getCustomerAreas() async {
    final response = await _api.get('/customer-area'); // your API endpoint
    final data = response.data['data'] as List<dynamic>;
    return data.map((json) => CustomerArea.fromJson(json)).toList();
  }

  //customer category
  Future<List<CustomerCategory>> getCustomerCategory() async {
    final response = await _api.get('/customer-category');
    final data = response.data['data'] as List<dynamic>;
    // your API endpoint
    return data.map((json) => CustomerCategory.fromJson(json)).toList();
  }

  // Save Customer Master
  Future<int> saveCustomer(CustomerMaster customer) async {
    final response = await _api.post(
      '/customer-master-save',
      data: customer.toJson(),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return response.data['customerId'];
    } else {
      throw Exception('Failed to save customer');
    }
  }
}
