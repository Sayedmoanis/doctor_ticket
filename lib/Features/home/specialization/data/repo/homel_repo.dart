import 'package:doctor_ticket/Features/home/specialization/data/apis/home_api.dart';
import 'package:doctor_ticket/Features/home/specialization/data/model/specializations_response_model.dart';
import 'package:doctor_ticket/core/networking/api_error_handler.dart';
import 'package:doctor_ticket/core/networking/api_result.dart';

class HomeRepo {
  final HomeApiService _homeApiService;

  HomeRepo(this._homeApiService);

  Future<ApiResult<SpecializationsResponseModel>> getSpecialization() async {
    try {
      final response = await _homeApiService.getSpecialization();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
