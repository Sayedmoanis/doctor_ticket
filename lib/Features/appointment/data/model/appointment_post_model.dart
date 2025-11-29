class AppointmentpostModel {
  final String? message;
  final bool? status;
  final int? code;
  final AppointmentData? data;

  AppointmentpostModel({this.message, this.status, this.code, this.data});

  factory AppointmentpostModel.fromJson(Map<String, dynamic> json) {
    return AppointmentpostModel(
      message: json['message'],
      status: json['status'],
      code: json['code'],
      data: json['data'] != null
          ? AppointmentData.fromJson(json['data'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "message": message,
      "status": status,
      "code": code,
      "data": data?.toJson(),
    };
  }
}

class AppointmentData {
  final int? id;
  final Doctor? doctor;
  final Patient? patient;
  final String? appointmentTime;
  final String? appointmentEndTime;
  final String? status;
  final String? notes;
  final int? appointmentPrice;

  AppointmentData({
    this.id,
    this.doctor,
    this.patient,
    this.appointmentTime,
    this.appointmentEndTime,
    this.status,
    this.notes,
    this.appointmentPrice,
  });

  factory AppointmentData.fromJson(Map<String, dynamic> json) {
    return AppointmentData(
      id: json['id'],
      doctor: json['doctor'] != null ? Doctor.fromJson(json['doctor']) : null,
      patient: json['patient'] != null
          ? Patient.fromJson(json['patient'])
          : null,
      appointmentTime: json['appointment_time'],
      appointmentEndTime: json['appointment_end_time'],
      status: json['status'],
      notes: json['notes'],
      appointmentPrice: json['appointment_price'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "doctor": doctor?.toJson(),
      "patient": patient?.toJson(),
      "appointment_time": appointmentTime,
      "appointment_end_time": appointmentEndTime,
      "status": status,
      "notes": notes,
      "appointment_price": appointmentPrice,
    };
  }
}

class Doctor {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? photo;
  final String? gender;
  final String? address;
  final String? description;
  final String? degree;
  final Specialization? specialization;
  final City? city;
  final int? appointPrice;
  final String? startTime;
  final String? endTime;

  Doctor({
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

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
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
          ? Specialization.fromJson(json['specialization'])
          : null,
      city: json['city'] != null ? City.fromJson(json['city']) : null,
      appointPrice: json['appoint_price'],
      startTime: json['start_time'],
      endTime: json['end_time'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "photo": photo,
      "gender": gender,
      "address": address,
      "description": description,
      "degree": degree,
      "specialization": specialization?.toJson(),
      "city": city?.toJson(),
      "appoint_price": appointPrice,
      "start_time": startTime,
      "end_time": endTime,
    };
  }
}

class Specialization {
  final int? id;
  final String? name;

  Specialization({this.id, this.name});

  factory Specialization.fromJson(Map<String, dynamic> json) {
    return Specialization(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class City {
  final int? id;
  final String? name;
  final Governrate? governrate;

  City({this.id, this.name, this.governrate});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json['id'],
      name: json['name'],
      governrate: json['governrate'] != null
          ? Governrate.fromJson(json['governrate'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name, "governrate": governrate?.toJson()};
  }
}

class Governrate {
  final int? id;
  final String? name;

  Governrate({this.id, this.name});

  factory Governrate.fromJson(Map<String, dynamic> json) {
    return Governrate(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "name": name};
  }
}

class Patient {
  final int? id;
  final String? name;
  final String? email;
  final String? phone;
  final String? gender;

  Patient({this.id, this.name, this.email, this.phone, this.gender});

  factory Patient.fromJson(Map<String, dynamic> json) {
    return Patient(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "email": email,
      "phone": phone,
      "gender": gender,
    };
  }
}
