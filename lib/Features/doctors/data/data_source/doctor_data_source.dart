import '../../../../core/error/exceptions.dart';
import '../../../../core/networking/api_constant.dart';
import '../../../../core/networking/api_service.dart';
import '../model/doctor_model.dart';
import '../model/doctor_model_details.dart';

class DoctorDataSource {
  final ApiServices apiServices;
  DoctorDataSource({required this.apiServices});

  Future<DoctorResponse> getDoctorsByCity(int cityId) async {
    final response = await apiServices.getData(
      urll: "${ApiConstant.doctorFilter}?city=$cityId",
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return DoctorResponse.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<DoctorResponseSingle> getDoctorDetails(int doctorId) async {
    final response = await apiServices.getData(
      urll: "${ApiConstant.showdoctordetails}/$doctorId",
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return DoctorResponseSingle.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
