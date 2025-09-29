import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/sales/services/cubit/sales_states.dart';
import 'package:sales_management_application/modules/sales/services/sales_service.dart';

class InvoiceCubit extends Cubit<InvoiceState> {
  final SalesService _service;

  InvoiceCubit(this._service) : super(InvoiceInitial());

  Future<void> fetchInvoiceNumber() async {
    emit(InvoiceLoading());
    try {
      final invoice = await _service.getNewInvoice();
      emit(InvoiceSuccess(invoice));
    } catch (e) {
      emit(InvoiceFailure("Failed to fetch invoice: $e"));
    }
  }
}
//get customer master

class CustomerModelCubit extends Cubit<CustomerMasterState> {
  final SalesService _service;

  CustomerModelCubit(this._service) : super(CustomerMasterInitial());

  Future<void> fetchCustomers() async {
    emit(CustomerMasterLoading());
    try {
      final customers = await _service.getCustomers();
      emit(CustomerMasterSuccess(customers));
    } catch (e) {
      emit(CustomerMasterFailure(e.toString()));
    }
  }
}
//get product

class ProductCubit extends Cubit<ProductState> {
  final SalesService _service;

  ProductCubit(this._service) : super(ProductInitial());

  Future<void> fetchProducts() async {
    emit(ProductLoading());
    try {
      final products = await _service.getProducts();
      emit(ProductSuccess(products));
    } catch (e) {
      emit(ProductFailure(e.toString()));
    }
  }
}

//invoice save
class SaveInvoiceCubit extends Cubit<SaveInvoiceState> {
  final SalesService _service;
  SaveInvoiceCubit(this._service) : super(SaveInvoiceInitial());

  Future<void> saveInvoice({
    required String invoiceNumber,
    required String date,
    required int customerId,
    required double totalAmount,
    required List<Map<String, dynamic>> products,
  }) async {
    emit(SaveInvoiceLoading());
    try {
      final response = await _service.saveInvoice(
        invoiceNumber: invoiceNumber,
        date: date,
        customerId: customerId,
        totalAmount: totalAmount,
        products: products,
      );
      emit(SaveInvoiceSuccess(response.message));
    } catch (e) {
      emit(SaveInvoiceFailure(e.toString()));
    }
  }
}

//sales report
class SalesReportCubit extends Cubit<SalesReportState> {
  final SalesService _service;

  SalesReportCubit(this._service) : super(SalesReportInitial());

  Future<void> fetchReport(
      {required String startDate, required String endDate}) async {
    emit(SalesReportLoading());
    try {
      final report =
          await _service.getSalesReport(startDate: startDate, endDate: endDate);
      emit(SalesReportSuccess(report));
    } catch (e) {
      emit(SalesReportFailure(e.toString()));
    }
  }
}
