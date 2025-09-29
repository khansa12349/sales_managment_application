import 'package:sales_management_application/modules/sales/services/model/customer_model.dart';
import 'package:sales_management_application/modules/sales/services/model/invoice_model.dart';
import 'package:sales_management_application/modules/sales/services/model/product_model.dart';
import 'package:sales_management_application/modules/sales/services/model/sales_report_model.dart';

abstract class InvoiceState {}

class InvoiceInitial extends InvoiceState {}

class InvoiceLoading extends InvoiceState {}

class InvoiceSuccess extends InvoiceState {
  final InvoiceModel invoice;

  InvoiceSuccess(this.invoice);
}

class InvoiceFailure extends InvoiceState {
  final String error;

  InvoiceFailure(this.error);
}

//get customer master
abstract class CustomerMasterState {}

class CustomerMasterInitial extends CustomerMasterState {}

class CustomerMasterLoading extends CustomerMasterState {}

class CustomerMasterSuccess extends CustomerMasterState {
  final List<CustomerModel> customers;
  CustomerMasterSuccess(this.customers);
}

class CustomerMasterFailure extends CustomerMasterState {
  final String error;
  CustomerMasterFailure(this.error);
}

//get products
abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<Product> products;
  ProductSuccess(this.products);
}

class ProductFailure extends ProductState {
  final String error;
  ProductFailure(this.error);
}
//invoice save

abstract class SaveInvoiceState {}

class SaveInvoiceInitial extends SaveInvoiceState {}

class SaveInvoiceLoading extends SaveInvoiceState {}

class SaveInvoiceSuccess extends SaveInvoiceState {
  final String message;
  SaveInvoiceSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class SaveInvoiceFailure extends SaveInvoiceState {
  final String error;
  SaveInvoiceFailure(this.error);

  @override
  List<Object> get props => [error];
}
//sales report

// States
abstract class SalesReportState {}

class SalesReportInitial extends SalesReportState {}

class SalesReportLoading extends SalesReportState {}

class SalesReportSuccess extends SalesReportState {
  final List<SalesReportModel> report;
  SalesReportSuccess(this.report);
}

class SalesReportFailure extends SalesReportState {
  final String error;
  SalesReportFailure(this.error);
}
