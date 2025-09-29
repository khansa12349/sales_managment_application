import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sales_management_application/modules/auth/screens/login_screen.dart';
import 'package:sales_management_application/modules/auth/services/auth_service.dart';
import 'package:sales_management_application/modules/auth/services/cubit/auth_cubit.dart';
import 'package:sales_management_application/modules/customer_master/services/cubit/customer_master_cubit.dart';
import 'package:sales_management_application/modules/customer_master/services/customer_master_service.dart';
import 'package:sales_management_application/modules/product_master/screen/services/cubit/product_master_cubit.dart';
import 'package:sales_management_application/modules/product_master/screen/services/product_master_service.dart';
import 'package:sales_management_application/modules/sales/services/cubit/sales_cubit.dart';
import 'package:sales_management_application/modules/sales/services/sales_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final customerMasterService = CustomerMasterService();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(AuthService()),
        ),
        BlocProvider(
          create: (_) =>
              CustomerAreaCubit(customerMasterService)..fetchCustomerAreas(),
        ),
        BlocProvider(
          create: (_) => CustomerCategoryCubit(customerMasterService)
            ..fetchCustomerCategories(),
        ),
        BlocProvider(
          create: (_) => CustomerMasterCubit(CustomerMasterService()),
        ),
        BlocProvider(
          create: (_) => ProductMasterCubit(ProductMasterService()),
        ),
        BlocProvider(
          create: (_) => InvoiceCubit(SalesService()),
        ),
        BlocProvider(
          create: (_) => CustomerModelCubit(SalesService()),
        ),
        BlocProvider(
          create: (_) => ProductCubit(SalesService())..fetchProducts(),
        ),
        BlocProvider(
          create: (_) => ProductCubit(SalesService())..fetchProducts(),
        ),
        BlocProvider(
          create: (_) => SaveInvoiceCubit(SalesService()),
        ),
        BlocProvider(
          create: (_) => SalesReportCubit(SalesService()),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
        ),
        home: const LoginScreen(),
      ),
    );
  }
}
