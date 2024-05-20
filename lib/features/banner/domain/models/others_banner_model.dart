import 'package:sixam_mart/common/models/storage_model.dart';

class ParcelOtherBannerModel {
  String? promotionalBannerUrl;
  String? promotionalBanners3Url;
  List<Banners>? banners;

  ParcelOtherBannerModel({
    this.promotionalBannerUrl,
    this.promotionalBanners3Url,
    this.banners,
  });

  ParcelOtherBannerModel.fromJson(Map<String, dynamic> json) {
    promotionalBannerUrl = json['promotional_banner_url'];
    promotionalBanners3Url = json['promotional_banner_s3_url'];
    if (json['banners'] != null) {
      banners = <Banners>[];
      json['banners'].forEach((v) {
        banners!.add(Banners.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['promotional_banner_url'] = promotionalBannerUrl;
    data['promotional_banner_s3_url'] = promotionalBanners3Url;
    if (banners != null) {
      data['banners'] = banners!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Banners {
  int? id;
  int? moduleId;
  String? key;
  String? image;
  String? type;
  int? status;
  String? createdAt;
  String? updatedAt;
  Storage? storage;

  Banners({
    this.id,
    this.moduleId,
    this.key,
    this.image,
    this.type,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.storage,
  });

  Banners.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    moduleId = json['module_id'];
    key = json['key'];
    image = json['value'];
    type = json['type'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    storage = json['storage'] != null ? Storage.fromJson(json['storage']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['module_id'] = moduleId;
    data['key'] = key;
    data['value'] = image;
    data['type'] = type;
    data['status'] = status;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    if (storage != null) {
      data['storage'] = storage!.toJson();
    }
    return data;
  }
}
