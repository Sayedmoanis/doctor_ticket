class CityResponse {
  final String? message;
  final List<CityModel>? data;
  final bool? status;
  final int? code;

  CityResponse({this.message, this.data, this.status, this.code});

  factory CityResponse.fromJson(Map<String, dynamic> json) {
    return CityResponse(
      message: json['message'],
      status: json['status'],
      code: json['code'],
      data: json['data'] != null
          ? List<CityModel>.from(
              json['data'].map((item) => CityModel.fromJson(item)),
            )
          : null,
    );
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
