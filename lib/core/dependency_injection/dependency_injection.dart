import 'package:dio/dio.dart';
import 'package:doctor_ticket/Features/appointment/data/data_source/appointment_data_source.dart';
import 'package:doctor_ticket/Features/appointment/data/repo/appointment_repo.dart';
import 'package:doctor_ticket/Features/appointment/logic/appointment_cubit/appointment_cubit.dart';
import 'package:doctor_ticket/Features/city/data/data_source/city_data_source.dart';
import 'package:doctor_ticket/Features/city/data/repo/city_repo.dart';
import 'package:doctor_ticket/Features/city/logic/city_cubit.dart';
import 'package:doctor_ticket/Features/home/specialization/data/apis/home_api.dart';
import 'package:doctor_ticket/Features/home/specialization/data/repo/homel_repo.dart';
import 'package:doctor_ticket/Features/home/specialization/logic/home_cubit.dart';
import 'package:doctor_ticket/Features/login/data/repo/login_repo.dart';
import 'package:doctor_ticket/Features/login/logic/cubit/login_cubit.dart';
import 'package:doctor_ticket/core/networking/api_factory.dart';
import 'package:doctor_ticket/core/networking/api_service.dart';
import 'package:get_it/get_it.dart';

import '../../Features/button_navigation_bar/bussiness_logic/bottom_navigation_cubit.dart';
import '../../Features/doctors/data/data_source/doctor_data_source.dart';
import '../../Features/doctors/data/repo/doctor_repo.dart';
import '../../Features/doctors/logic/doctor_cubit.dart';
import '../../Features/sign_up/data/repo/sign_up_repo.dart';
import '../../Features/sign_up/logic/sign_up_cubit.dart';

final getit = GetIt.instance;

Future<void> setupGetit() async {
  Dio dio = DioFactory.getDio();
  getit.registerLazySingleton<ApiServices>(() => ApiServices(dio: dio));

  //Bottom Nav

  getit.registerFactory<BottomNavigationCubit>(() => BottomNavigationCubit());

  //login

  getit.registerLazySingleton<LoginRepo>(() => LoginRepo(apiServices: getit()));
  getit.registerFactory<LoginCubit>(() => LoginCubit(getit()));

  //signup

  getit.registerLazySingleton<SignUpRepo>(
    () => SignUpRepo(apiServices: getit()),
  );
  getit.registerFactory<SignupCubit>(() => SignupCubit(getit()));

  //home
  getit.registerLazySingleton<HomeApiService>(() => HomeApiService(dio));

  getit.registerLazySingleton<HomeRepo>(() => HomeRepo(getit()));
  getit.registerFactory<HomeCubit>(() => HomeCubit(getit()));

  //city

  // city datasource
  getit.registerLazySingleton<CityDatasource>(
    () => CityDatasource(apiServices: getit()),
  );
  getit.registerLazySingleton<CityRepo>(
    () => CityRepo(cityDatasource: getit()),
  );
  getit.registerFactory<CityCubit>(() => CityCubit(getit()));

  //doctors

  getit.registerLazySingleton<DoctorDataSource>(
    () => DoctorDataSource(apiServices: getit()),
  );
  getit.registerLazySingleton<DoctorRepo>(
    () => DoctorRepo(doctorDataSource: getit()),
  );
  getit.registerFactory<DoctorCubit>(() => DoctorCubit(getit()));

  getit.registerLazySingleton<AppointmentDataSource>(
    () => AppointmentDataSource(apiServices: getit()),
  );
  getit.registerLazySingleton<AppointmentRepo>(
    () => AppointmentRepo(appointmentDataSource: getit()),
  );
  getit.registerFactory<AppointmentCubit>(() => AppointmentCubit(getit()));
}
