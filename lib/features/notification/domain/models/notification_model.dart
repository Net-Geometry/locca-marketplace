import 'package:sixam_mart/common/models/storage_model.dart';

class NotificationModel {
  int? id;
  Data? data;
  String? createdAt;
  String? updatedAt;

  NotificationModel({this.id, this.data, this.createdAt, this.updatedAt});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Data {
  String? title;
  String? description;
  String? imageFullUrl;
  String? type;
  Storage? storage;

  Data({this.title, this.description, this.imageFullUrl, this.type, this.storage});

  Data.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['description'].toString();
    imageFullUrl = json['image_full_url'];
    type = json['type'];
    storage = json['storage'] != null ? Storage.fromJson(json['storage']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['title'] = title;
    data['description'] = description;
    data['image_full_url'] = imageFullUrl;
    data['type'] = type;
    if (storage != null) {
      data['storage'] = storage!.toJson();
    }
    return data;
  }
}
