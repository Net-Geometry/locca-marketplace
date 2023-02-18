import 'package:sixam_mart/data/model/response/address_model.dart';

class TaxiVehicleFilterBody{
  AddressModel from;
  AddressModel to;
  String fareCategory;
  double distance;
  String filterType;

  TaxiVehicleFilterBody({this.from, this.to, this.fareCategory, this.distance, this.filterType});

  TaxiVehicleFilterBody.fromJson(Map<String, dynamic> json) {
    from = json['from'] != null ? new AddressModel.fromJson(json['from']) : null;
    to = json['to'] != null ? new AddressModel.fromJson(json['to']) : null;
    fareCategory = json['fare_category'];
    distance = json['distance'].toDouble();
    filterType = json['filter_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.from != null) {
      data['from'] = this.from.toJson();
    }
    if (this.to != null) {
      data['to'] = this.to.toJson();
    }
    data['fare_category'] = this.fareCategory;
    data['distance'] = this.distance;
    data['filter_type'] = this.filterType;
    return data;
  }
}