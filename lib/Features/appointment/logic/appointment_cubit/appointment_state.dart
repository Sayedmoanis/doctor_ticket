import '../../data/model/appointment_get_model.dart';
import '../../data/model/appointment_post_model.dart';

abstract class AppointmentState {}

class AppointmentpostInitial extends AppointmentState {}

class AppointmentpostLoading extends AppointmentState {}

class AppointmentpostSuccess extends AppointmentState {
  final AppointmentpostModel appointmentModel;

  AppointmentpostSuccess({required this.appointmentModel});
}

class AppointmentpostError extends AppointmentState {
  final String message;

  AppointmentpostError(this.message);
}

class AppointmentgetInitial extends AppointmentState {}

class AppointmentgetLoading extends AppointmentState {}

class AppointmentgetSuccess extends AppointmentState {
  final AppointmentgetModel appointmentgetModel;

  AppointmentgetSuccess({required this.appointmentgetModel});
}

class AppointmentgetError extends AppointmentState {
  final String message;

  AppointmentgetError(this.message);
}
