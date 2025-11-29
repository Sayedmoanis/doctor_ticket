import 'package:doctor_ticket/core/model/user_model.dart';
import 'package:doctor_ticket/core/networking/api_constant.dart';

import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';

class SignUpRepo {
  final ApiServices apiServices;

  SignUpRepo({required this.apiServices});
  Future<ApiResult<UserModel>> signUp({
    required Map<String, dynamic> dataa,
  }) async {
    try {
      var response = await apiServices.postData(
        urll: ApiConstant.signup,
        data: dataa,
      );
      print(response.data);
      return ApiResult.success(UserModel.fromJson(response.data));
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
