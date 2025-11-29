import 'package:dartz/dartz.dart';
import 'package:doctor_ticket/core/error/failures.dart';

import '../data_source/appointment_data_source.dart';
import '../model/appointment_get_model.dart';
import '../model/appointment_post_model.dart';

class AppointmentRepo {
  final AppointmentDataSource appointmentDataSource;

  AppointmentRepo({required this.appointmentDataSource});

  Future<Either<Failure, AppointmentpostModel>> makeappointment({
    required int doctorId,
    required String startTime,
  }) async {
    try {
      final remoteData = await appointmentDataSource.makeappointment(
        doctorId: doctorId,
        startTime: startTime,
      );

      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, AppointmentgetModel>> getappointment() async {
    try {
      final remoteData = await appointmentDataSource.getAppointments();

      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
