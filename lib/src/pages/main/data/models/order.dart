// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:teccod_task/src/pages/main/domain/entity/order_entity.dart';

class Order {
  const Order({
    required this.orderId,
    required this.status,
    required this.paymentUrl,
  });

  final int orderId;
  final String status;
  final String? paymentUrl;
  OrderEntity toEntity() {
    return OrderEntity(
      orderId: orderId,
      status: status,
      paymentUrl: paymentUrl,
    );
  }

  Order copyWith({int? orderId, String? status, String? paymentUrl}) {
    return Order(
      orderId: orderId ?? this.orderId,
      status: status ?? this.status,
      paymentUrl: paymentUrl ?? this.paymentUrl,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orderId': orderId,
      'status': status,
      'paymentUrl': paymentUrl,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      orderId: map['orderId'] as int,
      status: map['status'] as String,
      paymentUrl: map['paymentUrl'] != null
          ? map['paymentUrl'] as String
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Order.fromJson(String source) =>
      Order.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'Order(orderId: $orderId, status: $status, paymentUrl: $paymentUrl)';

  @override
  bool operator ==(covariant Order other) {
    if (identical(this, other)) return true;

    return other.orderId == orderId &&
        other.status == status &&
        other.paymentUrl == paymentUrl;
  }

  @override
  int get hashCode => orderId.hashCode ^ status.hashCode ^ paymentUrl.hashCode;
}
