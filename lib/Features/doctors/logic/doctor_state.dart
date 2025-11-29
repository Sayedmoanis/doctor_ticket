import 'package:doctor_ticket/Features/doctors/data/model/doctor_model_details.dart';

import '../data/model/doctor_model.dart';

abstract class DoctorState {}

class DoctorInitial extends DoctorState {}

class DoctorLoading extends DoctorState {}

class DoctorError extends DoctorState {
  final String message;
  DoctorError(this.message);
}

class DoctorSuccess extends DoctorState {
  final DoctorResponse doctorResponse;
  DoctorSuccess({required this.doctorResponse});
}

class DoctorSingleSuccess extends DoctorState {
  final DoctorResponseSingle doctor;
  DoctorSingleSuccess({required this.doctor});
}
