import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/api/api_client.dart';
import 'features/auth/repositories/auth_repository.dart';
import 'features/auth/bloc/auth_cubit.dart';
import 'features/bikes/repositories/bikes_repository.dart';
import 'features/bikes/bloc/bikes_cubit.dart';
import 'features/bookings/repositories/bookings_repository.dart';
import 'features/payments/bloc/payment_cubit.dart';
import 'features/payments/repositories/payments_repository.dart';
import 'features/chat/bloc/chat_cubit.dart';
import 'features/chat/repositories/chat_repository.dart';
import 'features/bookings/bloc/bookings_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Core
  sl.registerLazySingleton(() => ApiClient(sl()));

  // Repository
  sl.registerLazySingleton(() => AuthRepository(sl()));
  sl.registerLazySingleton(() => BikesRepository(sl()));
  sl.registerLazySingleton(() => BookingsRepository(sl()));

  // Bloc
  sl.registerFactory(() => AuthCubit(sl()));
  sl.registerFactory(() => BikesCubit(sl()));
  sl.registerFactory(() => BookingsCubit(sl()));
  // Payments
  sl.registerFactory(() => PaymentCubit(sl()));
  sl.registerLazySingleton(() => PaymentsRepository(sl()));
  // Chat
  sl.registerFactory(() => ChatCubit(sl()));
  sl.registerLazySingleton(() => ChatRepository());
}
