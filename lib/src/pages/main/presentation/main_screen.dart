import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:teccod_task/core/colors.dart';
import 'package:teccod_task/core/dependency_injection.dart';
import 'package:teccod_task/core/route/routes_path.dart';
import 'package:teccod_task/src/pages/main/presentation/bloc/order_bloc.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColor, AppColors.secondaryColor],
            end: Alignment.topLeft,
            begin: Alignment.bottomRight,
          ),
        ),
        child: BlocListener<OrderBloc, OrderState>(
          listener: (context, state) {
            if (state.status == OrderStatus.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message ?? 'Ошибка'),
                  backgroundColor: Colors.red,
                  duration: const Duration(milliseconds: 1300),
                  action: SnackBarAction(
                    label: 'Закрыть',
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    },
                  ),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  elevation: 10,
                ),
              );
            }
            if (state.status == OrderStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message ?? 'Заказ создан'),
                  backgroundColor: Colors.green,
                  duration: const Duration(milliseconds: 1300),
                  action: SnackBarAction(
                    label: 'Закрыть',
                    onPressed: () {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    },
                  ),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  elevation: 10,
                ),
              );
            }
          },
          child: BlocBuilder<OrderBloc, OrderState>(
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: ElevatedButton(
                      onPressed: state.status == OrderStatus.loading
                          ? null
                          : () {
                              sl<OrderBloc>().add(const OrderCreateEvent(1, 1));
                            },
                      child: state.status == OrderStatus.loading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: const CircularProgressIndicator(),
                            )
                          : Text('Создать заказ'),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
