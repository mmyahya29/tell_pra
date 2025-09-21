class ComplaintResponse {
  final bool status;
  final int responseCode;
  final List<ComplaintData> data;
  final String message;

  ComplaintResponse({
    required this.status,
    required this.responseCode,
    required this.data,
    required this.message,
  });

  factory ComplaintResponse.fromJson(Map<String, dynamic> json) {
    return ComplaintResponse(
      status: json['status'],
      responseCode: json['ResponseCode'],
      data: (json['data'] as List)
          .map((complaint) => ComplaintData.fromJson(complaint))
          .toList(),
      message: json['message'],
    );
  }
}

class ComplaintData {
  final int id;
  final int userId;
  final int subCategoryId;
  final String businessName;
  final String pntn;
  final int districtId;
  final int cityId;
  final double lat;
  final double lng;
  final String address;
  final String description;
  final String statusId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final dynamic deletedAt;
  final Status status;
  final List<dynamic> complaintHistory;
  final List<dynamic> attachFiles;
  final User user;

  ComplaintData({
    required this.id,
    required this.userId,
    required this.subCategoryId,
    required this.businessName,
    required this.pntn,
    required this.districtId,
    required this.cityId,
    required this.lat,
    required this.lng,
    required this.address,
    required this.description,
    required this.statusId,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.status,
    required this.complaintHistory,
    required this.attachFiles,
    required this.user,
  });

  factory ComplaintData.fromJson(Map<String, dynamic> json) {
    return ComplaintData(
      id: json['id'],
      userId: json['user_id'],
      subCategoryId: json['sub_category_id'],
      businessName: json['business_name'],
      pntn: json['pntn'],
      districtId: json['district_id'],
      cityId: json['city_id'],
      lat: json['lat'].toDouble(),
      lng: json['lng'].toDouble(),
      address: json['address'],
      description: json['description'],
      statusId: json['status_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      deletedAt: json['deleted_at'],
      status: Status.fromJson(json['status']),
      complaintHistory: json['complaint_history'] ?? [],
      attachFiles: json['attach_files'] ?? [],
      user: User.fromJson(json['user']),
    );
  }
}

class Status {
  final int id;
  final int parentId;
  final String type;
  final String name;
  final int relationId;
  final String tagInfo;
  final int status;
  final int sortOrder;
  final DateTime createdAt;
  final dynamic updatedAt;
  final dynamic deletedAt;

  Status({
    required this.id,
    required this.parentId,
    required this.type,
    required this.name,
    required this.relationId,
    required this.tagInfo,
    required this.status,
    required this.sortOrder,
    required this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      id: json['id'],
      parentId: json['parent_id'],
      type: json['type'],
      name: json['name'],
      relationId: json['relation_id'],
      tagInfo: json['tag_info'],
      status: json['status'],
      sortOrder: json['sort_order'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: json['updated_at'],
      deletedAt: json['deleted_at'],
    );
  }
}

class User {
  final int id;
  final String name;
  final String cnic;

  User({
    required this.id,
    required this.name,
    required this.cnic,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      cnic: json['cnic'],
    );
  }
}
