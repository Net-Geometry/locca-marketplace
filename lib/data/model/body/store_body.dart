class StoreBody {
  String storeName;
  String storeAddress;
  String vat;
  String minDeliveryTime;
  String maxDeliveryTime;
  String lat;
  String lng;
  String fName;
  String lName;
  String phone;
  String email;
  String password;
  String zoneId;
  String moduleId;

  StoreBody(
      {this.storeName,
        this.storeAddress,
        this.vat,
        this.minDeliveryTime,
        this.maxDeliveryTime,
        this.lat,
        this.lng,
        this.fName,
        this.lName,
        this.phone,
        this.email,
        this.password,
        this.zoneId,
        this.moduleId,
      });

  StoreBody.fromJson(Map<String, dynamic> json) {
    storeName = json['store_name'];
    storeAddress = json['store_address'];
    vat = json['vat'];
    minDeliveryTime = json['min_delivery_time'];
    maxDeliveryTime = json['max_delivery_time'];
    lat = json['lat'];
    lng = json['lng'];
    fName = json['fName'];
    lName = json['lName'];
    phone = json['phone'];
    email = json['email'];
    password = json['password'];
    zoneId = json['zone_id'];
    moduleId = json['module_id'];
  }

  Map<String, String> toJson() {
    final Map<String, String> data = new Map<String, String>();
    data['store_name'] = this.storeName;
    data['store_address'] = this.storeAddress;
    data['vat'] = this.vat;
    data['min_delivery_time'] = this.minDeliveryTime;
    data['max_delivery_time'] = this.maxDeliveryTime;
    data['lat'] = this.lat;
    data['lng'] = this.lng;
    data['fName'] = this.fName;
    data['lName'] = this.lName;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['password'] = this.password;
    data['zone_id'] = this.zoneId;
    data['module_id'] = this.moduleId;
    return data;
  }
}
