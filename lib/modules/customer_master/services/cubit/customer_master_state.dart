import 'package:sales_management_application/modules/customer_master/services/model/customer_area_model.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_category_model.dart';

//Customer Area
abstract class CustomerAreaState {}

class CustomerAreaInitial extends CustomerAreaState {}

class CustomerAreaLoading extends CustomerAreaState {}

class CustomerAreaSuccess extends CustomerAreaState {
  final List<CustomerArea> areas;

  CustomerAreaSuccess(this.areas);
}

class CustomerAreaFailure extends CustomerAreaState {
  final String error;

  CustomerAreaFailure(this.error);
}

//Customer Category
abstract class CustomerCategoryState {}

class CustomerCategoryInitial extends CustomerCategoryState {}

class CustomerCategoryLoading extends CustomerCategoryState {}

class CustomerCategorySuccess extends CustomerCategoryState {
  final List<CustomerCategory> categories;

  CustomerCategorySuccess(this.categories);
}

class CustomerCategoryFailure extends CustomerCategoryState {
  final String error;

  CustomerCategoryFailure(this.error);
}

//Customer Master Save
abstract class CustomerMasterState {}

class CustomerMasterInitial extends CustomerMasterState {}

class CustomerMasterLoading extends CustomerMasterState {}

class CustomerMasterSuccess extends CustomerMasterState {
  final int customerId;

  CustomerMasterSuccess(this.customerId);
}

class CustomerMasterFailure extends CustomerMasterState {
  final String error;

  CustomerMasterFailure(this.error);
}
