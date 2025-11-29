class DoctorResponse {
  final String? message;
  final List<DoctorModel>? data;
  final bool? status;
  final int? code;

  DoctorResponse({this.message, this.data, this.status, this.code});

  factory DoctorResponse.fromJson(Map<String, dynamic> json) {
    return DoctorResponse(
      message: json['message'],
      status: json['status'],
      code: json['code'],
      data: json['data'] != null
          ? List<DoctorModel>.from(
              json['data'].map((x) => DoctorModel.fromJson(x)),
            )
          : null,
    );
  }
}

class DoctorModel {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? photo;
  final String? gender;
  final String? address;
  final String? description;
  final String? degree;
  final SpecializationModel? specialization;
  final CityModel? city;
  final int? appointPrice;
  final String? startTime;
  final String? endTime;

  DoctorModel({
    this.id,
    this.name,
    this.email,
    this.phone,
    this.photo,
    this.gender,
    this.address,
    this.description,
    this.degree,
    this.specialization,
    this.city,
    this.appointPrice,
    this.startTime,
    this.endTime,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      photo: json['photo'],
      gender: json['gender'],
      address: json['address'],
      description: json['description'],
      degree: json['degree'],
      specialization: json['specialization'] != null
          ? SpecializationModel.fromJson(json['specialization'])
          : null,
      city: json['city'] != null ? CityModel.fromJson(json['city']) : null,
      appointPrice: json['appoint_price'],
      startTime: json['start_time'],
      endTime: json['end_time'],
    );
  }
}

class SpecializationModel {
  final int? id;
  final String? name;

  SpecializationModel({this.id, this.name});

  factory SpecializationModel.fromJson(Map<String, dynamic> json) {
    return SpecializationModel(id: json['id'], name: json['name']);
  }
}

class CityModel {
  final int? id;
  final String? name;
  final GovernrateModel? governrate;

  CityModel({this.id, this.name, this.governrate});

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      id: json['id'],
      name: json['name'],
      governrate: json['governrate'] != null
          ? GovernrateModel.fromJson(json['governrate'])
          : null,
    );
  }
}

class GovernrateModel {
  final int? id;
  final String? name;

  GovernrateModel({this.id, this.name});

  factory GovernrateModel.fromJson(Map<String, dynamic> json) {
    return GovernrateModel(id: json['id'], name: json['name']);
  }
}
