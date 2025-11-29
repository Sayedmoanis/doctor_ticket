import 'package:dartz/dartz.dart';
import 'package:doctor_ticket/Features/doctors/data/data_source/doctor_data_source.dart';
import 'package:doctor_ticket/Features/doctors/data/model/doctor_model.dart';
import 'package:doctor_ticket/Features/doctors/data/model/doctor_model_details.dart';
import 'package:doctor_ticket/core/error/failures.dart';

class DoctorRepo {
  final DoctorDataSource doctorDataSource;

  DoctorRepo({required this.doctorDataSource});

  Future<Either<Failure, DoctorResponse>> getDoctorsByCity(int cityId) async {
    try {
      final remote = await doctorDataSource.getDoctorsByCity(cityId);
      return Right(remote);
    } catch (_) {
      return Left(ServerFailure());
    }
  }

  Future<Either<Failure, DoctorResponseSingle>> getDoctorDetails(
    int doctorId,
  ) async {
    try {
      final remote = await doctorDataSource.getDoctorDetails(doctorId);
      return Right(remote);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
