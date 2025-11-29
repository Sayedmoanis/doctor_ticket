import 'package:doctor_ticket/Features/doctors/logic/doctor_state.dart';
import 'package:doctor_ticket/core/error/error_function.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/repo/doctor_repo.dart';

class DoctorCubit extends Cubit<DoctorState> {
  DoctorCubit(this.doctorRepo) : super(DoctorInitial());

  final DoctorRepo doctorRepo;

  Future<void> fetchDoctorsByCity(int cityId) async {
    emit(DoctorLoading());

    final result = await doctorRepo.getDoctorsByCity(cityId);

    result.fold(
      (error) => emit(DoctorError(mapFailureToMessage(error))),
      (data) => emit(DoctorSuccess(doctorResponse: data)),
    );
  }

  Future<void> fetchDoctorDetails(int doctorId) async {
    emit(DoctorLoading());

    final result = await doctorRepo.getDoctorDetails(doctorId);

    result.fold(
      (error) => emit(DoctorError(mapFailureToMessage(error))),
      (data) => emit(DoctorSingleSuccess(doctor: data)),
    );
  }
}
