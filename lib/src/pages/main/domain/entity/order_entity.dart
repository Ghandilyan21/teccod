class OrderEntity {
  const OrderEntity({
    required this.orderId,
    required this.status,
    required this.paymentUrl,
  });

  final int orderId;
  final String status;
  final String? paymentUrl;
}
