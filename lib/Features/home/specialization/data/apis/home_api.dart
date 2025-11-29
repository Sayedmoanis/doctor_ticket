import 'package:dio/dio.dart';
import 'package:doctor_ticket/Features/home/specialization/data/apis/home_api_constant.dart';
import 'package:doctor_ticket/Features/home/specialization/data/model/specializations_response_model.dart';
import 'package:doctor_ticket/core/networking/api_constant.dart';
import 'package:retrofit/retrofit.dart';

part 'home_api.g.dart';

@RestApi(baseUrl: ApiConstant.baseUrl)
abstract class HomeApiService {
  factory HomeApiService(Dio dio) = _HomeApiService;

  @GET(HomeApiConstant.specialization)
  Future<SpecializationsResponseModel> getSpecialization();
}
