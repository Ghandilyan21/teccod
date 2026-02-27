part of 'order_bloc.dart';

enum OrderStatus { initial, loading, success, error }

class OrderState extends Equatable {
  const OrderState({required this.status, this.message});
  const OrderState.initial() : status = OrderStatus.initial, message = null;
  final OrderStatus status;
  final String? message;

  OrderState copyWith({OrderStatus? status, String? message}) {
    return OrderState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  toString() {
    return 'OrderState(status: $status, message: $message)';
  }

  @override
  List<Object?> get props => [status, message];
}
