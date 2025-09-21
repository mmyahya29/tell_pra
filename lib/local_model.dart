class SyncResponse {
  bool status;
  int responseCode;
  Data data;
  String message;

  SyncResponse({
    required this.status,
    required this.responseCode,
    required this.data,
    required this.message,
  });

  factory SyncResponse.fromJson(Map<String, dynamic> json) {
    return SyncResponse(
      status: json['status'],
      responseCode: json['ResponseCode'],
      data: Data.fromJson(json['data']),
      message: json['message'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': status,
      'ResponseCode': responseCode,
      'data': data.toJson(),
      'message': message,
    };
  }
}

class Data {
  List<District> districts;
  List<Category> categories;
  List<SubCategory> subCategories;
  List<Status> statusList;

  Data({
    required this.districts,
    required this.categories,
    required this.subCategories,
    required this.statusList,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      districts: List<District>.from(
        json['districts'].map((x) => District.fromJson(x)),
      ),
      categories: List<Category>.from(
        json['categories'].map((x) => Category.fromJson(x)),
      ),
      subCategories: List<SubCategory>.from(
        json['sub_categories'].map((x) => SubCategory.fromJson(x)),
      ),
      statusList: List<Status>.from(
        json['status'].map((x) => Status.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'districts': List<dynamic>.from(districts.map((x) => x.toJson())),
      'categories': List<dynamic>.from(categories.map((x) => x.toJson())),
      'sub_categories': List<dynamic>.from(subCategories.map((x) => x.toJson())),
      'status': List<dynamic>.from(statusList.map((x) => x.toJson())),
    };
  }
}

class District {
  String name;
  int id;

  District({
    required this.name,
    required this.id,
  });

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      name: json['name'] ?? "",
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'id': id,
    };
  }
}

class Category {
  String name;
  int id;

  Category({
    required this.name,
    required this.id,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['name'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'id': id,
    };
  }
}

class SubCategory {
  int id;
  String name;
  int categoryId;

  SubCategory({
    required this.id,
    required this.name,
    required this.categoryId,
  });

  factory SubCategory.fromJson(Map<String, dynamic> json) {
    return SubCategory(
      id: json['id'],
      name: json['name'],
      categoryId: json['category_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category_id': categoryId,
    };
  }
}

class Status {
  String name;
  int id;

  Status({
    required this.name,
    required this.id,
  });

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      name: json['name'],
      id: json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'id': id,
    };
  }
}
