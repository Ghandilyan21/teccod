import 'package:teccod_task/core/utils/result.dart';
import 'package:teccod_task/src/pages/main/domain/entity/order_entity.dart';
import 'package:teccod_task/src/pages/main/domain/repository/order_repo.dart';

class CreateOrderUsecase {
  CreateOrderUsecase(this.orderRepository);
  final OrderRepository orderRepository;

  Future<Result<OrderEntity>> call(int userId, int serviceId) async {
    return await orderRepository.createOrder(userId, serviceId);
  }
}
