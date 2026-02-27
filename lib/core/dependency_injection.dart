import 'package:get_it/get_it.dart';
import 'package:teccod_task/core/api/api_client.dart';
import 'package:teccod_task/src/pages/main/data/repository/order_repo_impl.dart';
import 'package:teccod_task/src/pages/main/domain/repository/order_repo.dart';
import 'package:teccod_task/src/pages/main/domain/usecases/create_order_usecase.dart';
import 'package:teccod_task/src/pages/main/presentation/bloc/order_bloc.dart';

final sl = GetIt.instance;

void initDependencies() {
  sl.registerLazySingleton<ApiClient>(() => ApiClient());
  sl.registerLazySingleton<OrderRepository>(() => OrderRepoImpl(sl()));
  sl.registerLazySingleton<CreateOrderUsecase>(() => CreateOrderUsecase(sl()));
  sl.registerLazySingleton<OrderBloc>(() => OrderBloc(sl()));
}
