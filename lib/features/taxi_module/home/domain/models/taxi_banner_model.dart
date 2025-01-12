class TaxiBannerModel {
  List<Banners>? banners;

  TaxiBannerModel({this.banners});

  TaxiBannerModel.fromJson(Map<String, dynamic> json) {
    if (json['banners'] != null) {
      banners = <Banners>[];
      json['banners'].forEach((v) {
        banners!.add(new Banners.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.banners != null) {
      data['banners'] = this.banners!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Banners {
  int? id;
  String? title;
  String? type;
  String? image;
  String? defaultLink;
  String? imageFullUrl;

  Banners({
    this.id,
    this.title,
    this.type,
    this.image,
    this.defaultLink,
    this.imageFullUrl,
  });

  Banners.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    image = json['image'];
    defaultLink = json['default_link'];
    imageFullUrl = json['image_full_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['image'] = this.image;
    data['default_link'] = this.defaultLink;
    data['image_full_url'] = this.imageFullUrl;
    return data;
  }
}