import 'package:doctor_ticket/Features/appointment/data/repo/appointment_repo.dart';
import 'package:doctor_ticket/core/error/error_function.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  AppointmentCubit(this.appointmentRepo) : super(AppointmentpostInitial());

  final AppointmentRepo appointmentRepo;

  Future<void> makeAppointment({
    required int doctorId,
    required String startTime,
  }) async {
    emit(AppointmentpostLoading());

    final result = await appointmentRepo.makeappointment(
      doctorId: doctorId,
      startTime: startTime,
    );

    result.fold(
      (error) => emit(AppointmentpostError(mapFailureToMessage(error))),
      (data) => emit(AppointmentpostSuccess(appointmentModel: data)),
    );
  }

  Future<void> getAppointments() async {
    emit(AppointmentgetLoading());

    final result = await appointmentRepo.getappointment();

    result.fold(
      (error) => emit(AppointmentgetError(mapFailureToMessage(error))),
      (data) => emit(AppointmentgetSuccess(appointmentgetModel: data)),
    );
  }
}
