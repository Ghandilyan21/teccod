import 'package:dio/dio.dart';
import 'package:teccod_task/core/api/api_client.dart';
import 'package:teccod_task/core/api/api_urls.dart';
import 'package:teccod_task/core/api/exceptions/api_exception.dart';
import 'package:teccod_task/core/utils/result.dart';
import 'package:teccod_task/src/pages/main/data/models/order.dart';
import 'package:teccod_task/src/pages/main/domain/entity/order_entity.dart';
import 'package:teccod_task/src/pages/main/domain/repository/order_repo.dart';

class OrderRepoImpl extends OrderRepository {
  OrderRepoImpl(this.apiClient);
  final ApiClient apiClient;
  @override
  Future<Result<OrderEntity>> createOrder(int userId, int serviceId) async {
    try {
      final response = await apiClient.post(
        ApiUrls.createOrder,
        body: {'userId': userId, 'serviceId': serviceId},
      );
      final order = Order.fromMap(response.data);
      if (response.statusCode == 200) {
        return Success(order.toEntity());
      } else {
        return Failure(response.data['errMsg']);
      }
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      final data = e.response?.data;
      final message = data is Map<String, dynamic> && data.containsKey('errMsg')
          ? data['errMsg']?.toString() ?? e.message ?? e.toString()
          : e.message ?? e.toString();
      throw ApiException(message: message, statusCode: statusCode);
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }
}
