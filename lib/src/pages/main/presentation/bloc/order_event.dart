// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'order_bloc.dart';

sealed class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object> get props => [];
}

class OrderCreateEvent extends OrderEvent {
  const OrderCreateEvent(this.userId, this.serviceId);
  final int userId;
  final int serviceId;
  @override
  List<Object> get props => [];
}
