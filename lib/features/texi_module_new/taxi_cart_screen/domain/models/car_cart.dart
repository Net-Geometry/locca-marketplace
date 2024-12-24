class CarCart {
  int? vehicleId;
  int? quantity;
  Location? pickupLocation;
  Location? destinationLocation;
  String? pickupTime;
  String? rentalType;
  String? estimatedHour;
  String? destinationTime;

  CarCart({
    this.vehicleId,
    this.quantity,
    this.pickupLocation,
    this.destinationLocation,
    this.pickupTime,
    this.rentalType,
    this.estimatedHour,
    this.destinationTime,
  });

  CarCart.fromJson(Map<String, dynamic> json) {
    vehicleId = json['vehicle_id'];
    quantity = json['quantity'];
    pickupLocation = json['pickup_location'] != null ? Location.fromJson(json['pickup_location']) : null;
    destinationLocation = json['destination_location'] != null ? Location.fromJson(json['destination_location']) : null;
    pickupTime = json['pickup_time'];
    rentalType = json['rental_type'];
    estimatedHour = json['estimated_hours'];
    destinationTime = json['destination_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vehicle_id'] = vehicleId;
    data['quantity'] = quantity;
    if(pickupLocation != null) {
      data['pickup_location'] = pickupLocation!.toJson();
    }
    if(destinationLocation != null) {
      data['destination_location'] = destinationLocation!.toJson();
    }
    data['pickup_time'] = pickupTime;
    data['rental_type'] = rentalType;
    data['estimated_hours'] = estimatedHour;
    data['destination_time'] = destinationTime;
    return data;
  }
}

class Location {
  String? lat;
  String? lng;
  String? locationName;

  Location({
    this.lat,
    this.lng,
    this.locationName,
  });

  Location.fromJson(Map<String, dynamic> json) {
    lat = json['lat'];
    lng = json['lng'];
    locationName = json['location_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lat'] = lat;
    data['lng'] = lng;
    data['location_name'] = locationName;
    return data;
  }
}