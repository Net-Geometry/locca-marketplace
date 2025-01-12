class TaxiBrandModel {
  int? totalSize;
  int? limit;
  int? offset;
  List<Brands>? brands;

  TaxiBrandModel({this.totalSize, this.limit, this.offset, this.brands});

  TaxiBrandModel.fromJson(Map<String, dynamic> json) {
    totalSize = json['total_size'];
    limit = json['limit'];
    offset = json['offset'];
    if (json['brands'] != null) {
      brands = <Brands>[];
      json['brands'].forEach((v) {
        brands!.add(new Brands.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total_size'] = this.totalSize;
    data['limit'] = this.limit;
    data['offset'] = this.offset;
    if (this.brands != null) {
      data['vehicles'] = this.brands!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Brands {
  int? id;
  String? image;
  String? name;
  String? imageFullUrl;

  Brands({this.id, this.image, this.name, this.imageFullUrl});

  Brands.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    name = json['name'];
    imageFullUrl = json['image_full_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['image'] = this.image;
    data['name'] = this.name;
    data['image_full_url'] = this.imageFullUrl;
    return data;
  }
}