import 'package:dartz/dartz.dart';
import 'package:doctor_ticket/Features/city/data/data_source/city_data_source.dart';
import 'package:doctor_ticket/Features/city/data/model/city_model.dart';
import 'package:doctor_ticket/core/error/failures.dart';

class CityRepo {
  final CityDatasource cityDatasource;

  CityRepo({required this.cityDatasource});

  Future<Either<Failure, CityResponse>> getcity() async {
    try {
      final remoteData = await cityDatasource.getcity();
      return Right(remoteData);
    } catch (_) {
      return Left(ServerFailure());
    }
  }
}
