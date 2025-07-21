import 'package:sixam_mart/features/address/domain/models/ez_parcel_model.dart';
import 'package:sixam_mart/features/location/domain/models/zone_response_model.dart';

class AddressModel {
  int? id;
  String? addressType;
  String? contactPersonNumber;
  String? address;
  String? additionalAddress;
  String? latitude;
  String? longitude;
  int? zoneId;
  List<int>? zoneIds;
  String? method;
  String? contactPersonName;
  String? streetNumber;
  String? house;
  String? floor;
  List<ZoneData>? zoneData;
  List<int>? areaIds;
  String? email;

  String? easyParcelCountryId;
  String? easyParcelStateId;
  String? postalCode;
  String? city;
  EasyParcelCountryModel? easyParcelCountry;
  EasyParcelStateModel? easyParcelState;

  AddressModel({
    this.id,
    this.addressType,
    this.contactPersonNumber,
    this.address,
    this.additionalAddress,
    this.latitude,
    this.longitude,
    this.zoneId,
    this.zoneIds,
    this.method,
    this.contactPersonName,
    this.streetNumber,
    this.house,
    this.floor,
    this.zoneData,
    this.areaIds,
    this.email,
    this.postalCode,
    this.easyParcelCountryId,
    this.easyParcelStateId,
    this.easyParcelCountry,
    this.easyParcelState,
    this.city,
  });

  AddressModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    addressType = json['address_type'];
    contactPersonNumber = json['contact_person_number'].toString();
    address = json['address'];
    additionalAddress = json['additional_address'];
    latitude = json['latitude'].toString();
    longitude = json['longitude'].toString();
    zoneId = (json['zone_id'] != null && json['zone_id'] != 'null') ? int.parse(json['zone_id'].toString()) : null;
    zoneIds = json['zone_ids']?.cast<int>();
    method = json['_method'];
    contactPersonName = json['contact_person_name'];
    streetNumber = json['road'];
    house = json['house'];
    floor = json['floor'];
    easyParcelCountryId = json['easy_parcel_country_id'].toString();
    easyParcelStateId = json['easy_parcel_state_id'].toString();
    if (json['zone_data'] != null) {
      zoneData = [];
      json['zone_data'].forEach((v) {
        zoneData!.add(ZoneData.fromJson(v));
      });
    }
    areaIds = json['area_ids']?.cast<int>();
    if(json['contact_person_email'] != null) {
      email = json['contact_person_email'];
    }

    if (json['easy_parcel_country'] != null) {
      easyParcelCountry =
          EasyParcelCountryModel.fromJson(json['easy_parcel_country']);
    }

    if (json['easy_parcel_state'] != null) {
      easyParcelState =
          EasyParcelStateModel.fromJson(json['easy_parcel_state']);
    }
    postalCode = json['postal_code']?.toString();
    city = json['city']?.toString();

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    data['id'] = id;
    data['address_type'] = addressType;
    data['contact_person_number'] = contactPersonNumber;
    data['address'] = address;
    data['additional_address'] = additionalAddress;
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['zone_id'] = zoneId;
    data['zone_ids'] = zoneIds;
    data['_method'] = method;
    data['contact_person_name'] = contactPersonName;
    data['road'] = streetNumber;
    data['house'] = house;
    data['floor'] = floor;
    data['postal_code'] = postalCode;
    if (zoneData != null) {
      data['zone_data'] = zoneData!.map((v) => v.toJson()).toList();
    }
    data['area_ids'] = areaIds;
    if(email != null) {
      data['contact_person_email'] = email;
    }
    data['easy_parcel_country_id'] = easyParcelCountryId;
    data['easy_parcel_state_id'] = easyParcelStateId;

    if (easyParcelCountry != null) {
      data['easy_parcel_country'] = easyParcelCountry!.toJson();
    }

    if (easyParcelState != null) {
      data['easy_parcel_state'] = easyParcelState!.toJson();
    }
    data['city'] = city;
    return data;
  }
}
