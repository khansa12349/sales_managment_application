import 'package:sales_management_application/modules/sales/services/model/customer_model.dart';
import 'package:sales_management_application/modules/sales/services/model/invoice_model.dart';
import 'package:sales_management_application/modules/sales/services/model/invoice_save_response.dart';
import 'package:sales_management_application/modules/sales/services/model/product_model.dart';
import 'package:sales_management_application/modules/sales/services/model/sales_report_model.dart';
import 'package:sales_management_application/shared/api_networking_layer.dart';

class SalesService {
  final ApiNetworkingLayer _api = ApiNetworkingLayer();

  Future<InvoiceModel> getNewInvoice() async {
    final response = await _api.get('/new-invoice');
    return InvoiceModel.fromJson(response.data);
  }

  //get customer master
  Future<List<CustomerModel>> getCustomers() async {
    final response = await _api.get('/customers'); // 👈 API endpoint
    final data = response.data['customers'] as List<dynamic>;
    return data.map((json) => CustomerModel.fromJson(json)).toList();
  }

  // <-- NEW: get products
  Future<List<Product>> getProducts() async {
    final response = await _api.get('/product-master');
    final data = response.data['products'] as List<dynamic>;
    return data.map((json) => Product.fromJson(json)).toList();
  }

  //save invoice
  Future<InvoiceSaveResponse> saveInvoice({
    required String invoiceNumber,
    required String date,
    required int customerId,
    required double totalAmount,
    required List<Map<String, dynamic>> products,
  }) async {
    final response = await _api.post('/save-invoice', data: {
      'invoiceNumber': invoiceNumber,
      'date': date,
      'customerId': customerId,
      'totalAmount': totalAmount,
      'products': products,
    });
    return InvoiceSaveResponse.fromJson(response.data);
  }

  //sales report
  Future<List<SalesReportModel>> getSalesReport({
    required String startDate,
    required String endDate,
  }) async {
    final response =
        await _api.get('/sales-report?startDate=$startDate&endDate=$endDate');
    final data = response.data['report'] as List<dynamic>;
    return data.map((json) => SalesReportModel.fromJson(json)).toList();
  }
}
