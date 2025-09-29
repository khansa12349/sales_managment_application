import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/customer_master/services/cubit/customer_master_state.dart';
import 'package:sales_management_application/modules/customer_master/services/customer_master_service.dart';
import 'package:sales_management_application/modules/customer_master/services/model/customer_master_model.dart';

//Customer Area
class CustomerAreaCubit extends Cubit<CustomerAreaState> {
  final CustomerMasterService _service;

  CustomerAreaCubit(this._service) : super(CustomerAreaInitial());

  Future<void> fetchCustomerAreas() async {
    emit(CustomerAreaLoading());
    try {
      final areas = await _service.getCustomerAreas();
      emit(CustomerAreaSuccess(areas));
    } catch (e) {
      emit(CustomerAreaFailure("Failed to fetch areas: $e"));
    }
  }
}

// Customer Category
class CustomerCategoryCubit extends Cubit<CustomerCategoryState> {
  final CustomerMasterService _service;

  CustomerCategoryCubit(this._service) : super(CustomerCategoryInitial());

  Future<void> fetchCustomerCategories() async {
    emit(CustomerCategoryLoading());
    try {
      final categories = await _service.getCustomerCategory();
      emit(CustomerCategorySuccess(categories));
    } catch (e) {
      emit(CustomerCategoryFailure("Failed to fetch categories: $e"));
    }
  }
}
//Customer Master Save Cubit

class CustomerMasterCubit extends Cubit<CustomerMasterState> {
  final CustomerMasterService _service;

  CustomerMasterCubit(this._service) : super(CustomerMasterInitial());

  Future<void> saveCustomer(CustomerMaster customer) async {
    emit(CustomerMasterLoading());
    try {
      final customerId = await _service.saveCustomer(customer);
      emit(CustomerMasterSuccess(customerId));
    } catch (e) {
      emit(CustomerMasterFailure("Failed to save customer: $e"));
    }
  }
}
