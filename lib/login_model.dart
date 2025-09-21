class LoginResponse {
  bool? status;
  int? responseCode;
  Data? data;
  String? message;

  LoginResponse({
    this.status,
    this.responseCode,
    this.data,
    this.message,
  });

  // Factory method to parse the JSON data into Dart objects
  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'],
      responseCode: json['ResponseCode'],
      data: json['data'] != null ? Data.fromJson(json['data']) : null,
      message: json['message'],
    );
  }

  // Method to convert the Dart object back to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    data['ResponseCode'] = this.responseCode;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? token;
  User? user;

  Data({
    this.token,
    this.user,
  });

  // Factory method to parse the JSON data into Dart objects
  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
    );
  }

  // Method to convert the Dart object back to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = this.token;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? cnic;
  String? gender;
  String? phone;
  String? email;
  String? userType;
  int? districtId;
  int? roleId;
  String? deviceToken;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  User({
    this.id,
    this.name,
    this.cnic,
    this.gender,
    this.phone,
    this.email,
    this.userType,
    this.districtId,
    this.roleId,
    this.deviceToken,
    this.emailVerifiedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  // Factory method to parse the JSON data into Dart objects
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      cnic: json['cnic'],
      gender: json['gender'],
      phone: json['phone'],
      email: json['email'],
      userType: json['user_type'],
      districtId: json['district_id'],
      roleId: json['role_id'],
      deviceToken: json['device_token'],
      emailVerifiedAt: json['email_verified_at'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }

  // Method to convert the Dart object back to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['cnic'] = this.cnic;
    data['gender'] = this.gender;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['user_type'] = this.userType;
    data['district_id'] = this.districtId;
    data['role_id'] = this.roleId;
    data['device_token'] = this.deviceToken;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}
