import 'package:json_annotation/json_annotation.dart';

part 'specializations_response_model.g.dart';

@JsonSerializable()
class SpecializationsResponseModel {
  @JsonKey(name: 'data')
  List<SpecializationsData> specializationDataList;

  SpecializationsResponseModel({required this.specializationDataList});

  factory SpecializationsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SpecializationsResponseModelFromJson(json);
}

@JsonSerializable()
class SpecializationsData {
  final int id;
  final String name;
  @JsonKey(name: 'doctors')
  final List<Doctors> doctorsList;

  SpecializationsData({
    required this.id,
    required this.name,
    required this.doctorsList,
  });

  factory SpecializationsData.fromJson(Map<String, dynamic> json) =>
      _$SpecializationsDataFromJson(json);
}

@JsonSerializable()
class Doctors {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String photo;
  final String gender;
  @JsonKey(name: 'appoint_price')
  final int price;
  final String degree;

  Doctors({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.photo,
    required this.gender,
    required this.price,
    required this.degree,
  });

  factory Doctors.fromJson(Map<String, dynamic> json) =>
      _$DoctorsFromJson(json);
}
