import 'package:sixam_mart/features/texi_module_new/home/domain/models/vehicle_details_model.dart';

class SelectedCarsModel {
  int? totalSize;
  int? limit;
  int? offset;
  List<VehicleModel>? vehicles;

  SelectedCarsModel({this.totalSize, this.limit, this.offset, this.vehicles});

  SelectedCarsModel.fromJson(Map<String, dynamic> json) {
    totalSize = json['total_size'];
    limit = json['limit'] != null ? int.parse(json['limit'].toString()) : null;
    offset = json['offset'] != null ? int.parse(json['offset'].toString()) : null;
    if (json['vehicles'] != null) {
      vehicles = <VehicleModel>[];
      json['vehicles'].forEach((v) {
        vehicles!.add(VehicleModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['total_size'] = totalSize;
    data['limit'] = limit;
    data['offset'] = offset;
    if (vehicles != null) {
      data['vehicles'] = vehicles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}