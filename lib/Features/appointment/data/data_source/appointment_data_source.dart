import 'package:doctor_ticket/core/networking/api_constant.dart';
import 'package:doctor_ticket/core/networking/api_service.dart';

import '../../../../../core/error/exceptions.dart';
import '../model/appointment_get_model.dart';
import '../model/appointment_post_model.dart';

class AppointmentDataSource {
  final ApiServices apiServices;

  AppointmentDataSource({required this.apiServices});

  Future<AppointmentpostModel> makeappointment({
    required int doctorId,
    required String startTime,
  }) async {
    final response = await apiServices.postData(
      urll: ApiConstant.makeappointment,
      data: {"doctor_id": doctorId, "start_time": startTime},
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AppointmentpostModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }

  Future<AppointmentgetModel> getAppointments() async {
    final response = await apiServices.getData(
      urll: ApiConstant.getappointment,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return AppointmentgetModel.fromJson(response.data);
    } else {
      throw ServerException();
    }
  }
}
