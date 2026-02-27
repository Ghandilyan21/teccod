import 'package:teccod_task/core/utils/result.dart';
import 'package:teccod_task/src/pages/main/domain/entity/order_entity.dart';

abstract class OrderRepository {
  Future<Result<OrderEntity>> createOrder(int userId, int serviceId);
}
