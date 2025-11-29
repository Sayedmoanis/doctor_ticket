import 'package:doctor_ticket/Features/city/data/repo/city_repo.dart';
import 'package:doctor_ticket/Features/city/logic/city_state.dart';
import 'package:doctor_ticket/core/error/error_function.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CityCubit extends Cubit<CityState> {
  CityCubit(this.cityRepo) : super(CityInitial());

  final CityRepo cityRepo;

  Future<void> getCity() async {
    emit(CityLoading());
    final result = await cityRepo.getcity();

    result.fold(
      (error) => emit(CityError(mapFailureToMessage(error))),
      (data) => emit(CitySuccess(cityResponse: data)),
    );
  }
}
