// import 'package:flutter/cupertino.dart';
//
// class AllData {
//   bool? status;
//   int? responseCode;
//   Data? data;
//   String? message;
//
//   AllData({this.status, this.responseCode, this.data, this.message});
//
//   AllData.fromJson(Map<String, dynamic> json) {
//     status = json['status'];
//     responseCode = json['ResponseCode'];
//     data = json['data'] != null ? Data.fromJson(json['data']) : null;
//     message = json['message'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['status'] = status;
//     data['ResponseCode'] = responseCode;
//     if (this.data != null) {
//       data['data'] = this.data!.toJson();
//     }
//     data['message'] = message;
//     return data;
//   }
// }
//
// class Data {
//   List<Districts>? districts;
//   List<Categories>? categories;
//   List<SubCategories>? subCategories;
//   List<Status>? statusList;  // Renamed from 'status' to 'statusList'
//
//   Data({this.districts, this.categories, this.subCategories, this.statusList});
//
//   Data.fromJson(Map<String, dynamic> json) {
//     if (json['districts'] != null) {
//       districts = <Districts>[];
//       json['districts'].forEach((v) {
//         districts!.add(Districts.fromJson(v));
//       });
//     }
//     if (json['categories'] != null) {
//       categories = <Categories>[];
//       json['categories'].forEach((v) {
//         categories!.add(Categories.fromJson(v));
//       });
//     }
//     if (json['sub_categories'] != null) {
//       subCategories = <SubCategories>[];
//       json['sub_categories'].forEach((v) {
//         subCategories!.add(SubCategories.fromJson(v));
//       });
//     }
//     if (json['status'] != null) {
//       statusList = <Status>[];  // Updated to 'statusList'
//       json['status'].forEach((v) {
//         statusList!.add(Status.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (districts != null) {
//       data['districts'] = districts!.map((v) => v.toJson()).toList();
//     }
//     if (categories != null) {
//       data['categories'] = categories!.map((v) => v.toJson()).toList();
//     }
//     if (subCategories != null) {
//       data['sub_categories'] = subCategories!.map((v) => v.toJson()).toList();
//     }
//     if (statusList != null) {  // Updated to 'statusList'
//       data['status'] = statusList!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }
//
// class Districts {
//   String? name;
//   int? id;
//
//   Districts({this.name, this.id});
//
//   Districts.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['name'] = name;
//     data['id'] = id;
//     return data;
//   }
// }
//
// class Categories {
//   int? id;
//   String? name;
//
//   Categories({this.id, this.name});
//
//   Categories.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = name;
//     return data;
//   }
// }
//
// class SubCategories {
//   int? id;
//   String? name;
//   int? categoryId;
//
//   SubCategories({this.id, this.name, this.categoryId});
//
//   SubCategories.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     name = json['name'];
//     categoryId = json['category_id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['id'] = id;
//     data['name'] = name;
//     data['category_id'] = categoryId;
//     return data;
//   }
// }
//
// class Status {  // Assuming there is a Status class, as it's referenced but not included
//   String? name;
//   int? id;
//
//   Status({this.name, this.id});
//
//   Status.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//     id = json['id'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['name'] = name;
//     data['id'] = id;
//     return data;
//   }
// }

class user{
  user(this.name, this.email, this.phone, this.password, this.gender, this.cnic);
  final String name;
  final String email;
  final String cnic;
  final String phone;
  final String password;
  final String gender;
}
