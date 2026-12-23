import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:vcare/core/api/api_consumer.dart';
import 'package:vcare/core/api/demo_api_consumer.dart';
import 'package:vcare/core/config/app_config.dart';
import 'package:vcare/core/api/dio_consumer.dart';
import 'package:vcare/core/features/auth/data/auth_repo.dart';
import 'package:vcare/core/features/auth/logic/auth_cubit.dart';
import 'package:vcare/core/features/home/data/home_repo.dart';
import 'package:vcare/core/features/home/logic/home_cubit.dart';
import 'package:vcare/core/features/doctor/data/doctor_repo.dart';
import 'package:vcare/core/features/doctor/logic/doctor_cubit.dart';
import 'package:vcare/core/features/appointment/data/appointment_repo.dart';
import 'package:vcare/core/features/appointment/logic/appointment_cubit.dart';
import 'package:vcare/core/features/profile/data/profile_repo.dart';
import 'package:vcare/core/features/profile/logic/profile_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Api & Dio
  getIt.registerLazySingleton<Dio>(() => Dio());
  if (AppConfig.useDemoData) {
    getIt.registerLazySingleton<ApiConsumer>(() => DemoApiConsumer());
  } else {
    getIt.registerLazySingleton<ApiConsumer>(() => DioConsumer(getIt()));
  }

  // Repositories
  getIt.registerLazySingleton<AuthRepo>(() => AuthRepo(getIt()));
  getIt.registerLazySingleton<HomeRepo>(() => HomeRepo(getIt()));
  getIt.registerLazySingleton<DoctorRepo>(() => DoctorRepo(getIt()));
  getIt.registerLazySingleton<AppointmentRepo>(() => AppointmentRepo(getIt()));
  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(getIt()));

  // Cubits
  getIt.registerFactory<AuthCubit>(() => AuthCubit(getIt()));
  getIt.registerFactory<HomeCubit>(() => HomeCubit(getIt()));
  getIt.registerFactory<DoctorCubit>(() => DoctorCubit(getIt()));
  getIt.registerFactory<AppointmentCubit>(() => AppointmentCubit(getIt()));
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt()));
}