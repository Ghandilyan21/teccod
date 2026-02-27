import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:teccod_task/core/api/exceptions/api_exception.dart';
import 'package:teccod_task/core/utils/result.dart';
import 'package:teccod_task/src/pages/main/domain/usecases/create_order_usecase.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final CreateOrderUsecase createOrderUsecase;

  OrderBloc(this.createOrderUsecase) : super(OrderState.initial()) {
    on<OrderEvent>((event, emit) {});
    on<OrderCreateEvent>((event, emit) async {
      print('OrderCreateEvent');
      emit(const OrderState(status: OrderStatus.loading));
      await Future.delayed(const Duration(seconds: 2));
      try {
        final result = await createOrderUsecase.call(
          event.userId,
          event.serviceId,
        );
        print('result: ${result.toString()}');
        switch (result) {
          case Success():
            emit(
              state.copyWith(
                status: OrderStatus.success,
                message: 'Заказ создан',
              ),
            );
            break;
          case Failure():
            emit(
              state.copyWith(
                status: OrderStatus.error,
                message: result.error.toString(),
              ),
            );
            break;
        }
      } catch (e) {
        print('error: ${e.toString()}');
        emit(
          state.copyWith(
            status: OrderStatus.error,
            message: (e as ApiException).message,
          ),
        );
      }
    });
  }
}
