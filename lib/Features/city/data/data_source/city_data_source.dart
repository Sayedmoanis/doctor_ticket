import 'package:doctor_ticket/Features/city/data/model/city_model.dart';
import 'package:doctor_ticket/core/networking/api_constant.dart';
import 'package:doctor_ticket/core/networking/api_service.dart';

import '../../../../../core/error/exceptions.dart';

class CityDatasource {
  final ApiServices apiServices;
  CityDatasource({required this.apiServices});

  Future<CityResponse> getcity() async {
    final response = await apiServices.getData(urll: ApiConstant.city);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return CityResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
