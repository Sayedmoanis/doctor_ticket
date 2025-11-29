import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/model/user_model.dart';
import '../../../../core/networking/api_constant.dart';
import '../../../../core/networking/api_service.dart';

class LoginRepo {
  final ApiServices apiServices;

  LoginRepo({required this.apiServices});
  Future<Either<Failure, UserModel>> login({
    required Map<String, dynamic> dataa,
  }) async {
    try {
      var response = await apiServices.postData(
        urll: ApiConstant.login,
        data: dataa,
      );

      return Right(UserModel.fromJson(response.data));
    } on Exception {
      return Left(ServerFailure());
    }
  }
}
