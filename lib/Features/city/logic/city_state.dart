import 'package:doctor_ticket/Features/city/data/model/city_model.dart';

abstract class CityState {}

class CityInitial extends CityState {}

class CityLoading extends CityState {}

class CityError extends CityState {
  final String message;
  CityError(this.message);
}

class CitySuccess extends CityState {
  final CityResponse cityResponse;

  CitySuccess({required this.cityResponse});
}
