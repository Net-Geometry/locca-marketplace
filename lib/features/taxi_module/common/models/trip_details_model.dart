class TripDetailsModel {
  int? id;
  int? userId;
  int? providerId;
  int? zoneId;
  int? moduleId;
  int? cashBackId;
  double? tripAmount;
  double? discountOnTrip;
  String? discountOnTripBy;
  double? couponDiscountAmount;
  String? couponDiscountBy;
  String? couponCode;
  String? tripStatus;
  String? paymentStatus;
  String? paymentMethod;
  String? transactionReference;
  double? taxAmount;
  String? taxStatus;
  double? taxPercentage;
  String? tripType;
  double? additionalCharge;
  double? partiallyPaidAmount;
  double? distance;
  double? estimatedHours;
  double? refBonusAmount;
  String? canceledBy;
  String? cancellationReason;
  PickupLocation? pickupLocation;
  PickupLocation? destinationLocation;
  String? tripNote;
  String? callback;
  String? otp;
  int? isGuest;
  int? edited;
  int? checked;
  int? scheduled;
  String? scheduleAt;
  String? pending;
  String? confirmed;
  String? ongoing;
  String? completed;
  String? canceled;
  String? paymentFailed;
  int? quantity;
  String? estimatedTripEndTime;
  String? createdAt;
  String? updatedAt;
  int? pickupZoneId;
  String? attachment;
  UserInfo? userInfo;
  List<TripDetails>? tripDetails;
  List<VehicleIdentity>? vehicleIdentity;
  Provider? provider;

  TripDetailsModel(
      {this.id,
        this.userId,
        this.providerId,
        this.zoneId,
        this.moduleId,
        this.cashBackId,
        this.tripAmount,
        this.discountOnTrip,
        this.discountOnTripBy,
        this.couponDiscountAmount,
        this.couponDiscountBy,
        this.couponCode,
        this.tripStatus,
        this.paymentStatus,
        this.paymentMethod,
        this.transactionReference,
        this.taxAmount,
        this.taxStatus,
        this.taxPercentage,
        this.tripType,
        this.additionalCharge,
        this.partiallyPaidAmount,
        this.distance,
        this.estimatedHours,
        this.refBonusAmount,
        this.canceledBy,
        this.cancellationReason,
        this.pickupLocation,
        this.destinationLocation,
        this.tripNote,
        this.callback,
        this.otp,
        this.isGuest,
        this.edited,
        this.checked,
        this.scheduled,
        this.scheduleAt,
        this.pending,
        this.confirmed,
        this.ongoing,
        this.completed,
        this.canceled,
        this.paymentFailed,
        this.quantity,
        this.estimatedTripEndTime,
        this.createdAt,
        this.updatedAt,
        this.pickupZoneId,
        this.attachment,
        this.userInfo,
        this.tripDetails,
        this.vehicleIdentity,
        this.provider});

  TripDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    providerId = json['provider_id'];
    zoneId = json['zone_id'];
    moduleId = json['module_id'];
    cashBackId = json['cash_back_id'];
    tripAmount = json['trip_amount']?.toDouble();
    discountOnTrip = json['discount_on_trip']?.toDouble();
    discountOnTripBy = json['discount_on_trip_by'];
    couponDiscountAmount = json['coupon_discount_amount']?.toDouble();
    couponDiscountBy = json['coupon_discount_by'];
    couponCode = json['coupon_code'];
    tripStatus = json['trip_status'];
    paymentStatus = json['payment_status'];
    paymentMethod = json['payment_method'];
    transactionReference = json['transaction_reference'];
    taxAmount = json['tax_amount']?.toDouble();
    taxStatus = json['tax_status'];
    taxPercentage = json['tax_percentage']?.toDouble();
    tripType = json['trip_type'];
    additionalCharge = json['additional_charge']?.toDouble();
    partiallyPaidAmount = json['partially_paid_amount']?.toDouble();
    distance = json['distance']?.toDouble();
    estimatedHours = json['estimated_hours']?.toDouble();
    refBonusAmount = json['ref_bonus_amount']?.toDouble();
    canceledBy = json['canceled_by'];
    cancellationReason = json['cancellation_reason'];
    pickupLocation = json['pickup_location'] != null
        ? PickupLocation.fromJson(json['pickup_location'])
        : null;
    destinationLocation = json['destination_location'] != null
        ? PickupLocation.fromJson(json['destination_location'])
        : null;
    tripNote = json['trip_note'];
    callback = json['callback'];
    otp = json['otp'];
    isGuest = json['is_guest'];
    edited = json['edited'];
    checked = json['checked'];
    scheduled = json['scheduled'];
    scheduleAt = json['schedule_at'];
    pending = json['pending'];
    confirmed = json['confirmed'];
    ongoing = json['ongoing'];
    completed = json['completed'];
    canceled = json['canceled'];
    paymentFailed = json['payment_failed'];
    quantity = json['quantity'];
    estimatedTripEndTime = json['estimated_trip_end_time'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    pickupZoneId = json['pickup_zone_id'];
    attachment = json['attachment'];
    userInfo = json['user_info'] != null
        ? UserInfo.fromJson(json['user_info'])
        : null;
    if (json['trip_details'] != null) {
      tripDetails = <TripDetails>[];
      json['trip_details'].forEach((v) {
        tripDetails!.add(TripDetails.fromJson(v));
      });
    }
    if (json['vehicle_identity'] != null) {
      vehicleIdentity = <VehicleIdentity>[];
      json['vehicle_identity'].forEach((v) {
        vehicleIdentity!.add(VehicleIdentity.fromJson(v));
      });
    }
    provider = json['provider'] != null
        ? Provider.fromJson(json['provider'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['provider_id'] = this.providerId;
    data['zone_id'] = this.zoneId;
    data['module_id'] = this.moduleId;
    data['cash_back_id'] = this.cashBackId;
    data['trip_amount'] = this.tripAmount;
    data['discount_on_trip'] = this.discountOnTrip;
    data['discount_on_trip_by'] = this.discountOnTripBy;
    data['coupon_discount_amount'] = this.couponDiscountAmount;
    data['coupon_discount_by'] = this.couponDiscountBy;
    data['coupon_code'] = this.couponCode;
    data['trip_status'] = this.tripStatus;
    data['payment_status'] = this.paymentStatus;
    data['payment_method'] = this.paymentMethod;
    data['transaction_reference'] = this.transactionReference;
    data['tax_amount'] = this.taxAmount;
    data['tax_status'] = this.taxStatus;
    data['tax_percentage'] = this.taxPercentage;
    data['trip_type'] = this.tripType;
    data['additional_charge'] = this.additionalCharge;
    data['partially_paid_amount'] = this.partiallyPaidAmount;
    data['distance'] = this.distance;
    data['estimated_hours'] = this.estimatedHours;
    data['ref_bonus_amount'] = this.refBonusAmount;
    data['canceled_by'] = this.canceledBy;
    data['cancellation_reason'] = this.cancellationReason;
    if (this.pickupLocation != null) {
      data['pickup_location'] = this.pickupLocation!.toJson();
    }
    if (this.destinationLocation != null) {
      data['destination_location'] = this.destinationLocation!.toJson();
    }
    data['trip_note'] = this.tripNote;
    data['callback'] = this.callback;
    data['otp'] = this.otp;
    data['is_guest'] = this.isGuest;
    data['edited'] = this.edited;
    data['checked'] = this.checked;
    data['scheduled'] = this.scheduled;
    data['schedule_at'] = this.scheduleAt;
    data['pending'] = this.pending;
    data['confirmed'] = this.confirmed;
    data['ongoing'] = this.ongoing;
    data['completed'] = this.completed;
    data['canceled'] = this.canceled;
    data['payment_failed'] = this.paymentFailed;
    data['quantity'] = this.quantity;
    data['estimated_trip_end_time'] = this.estimatedTripEndTime;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['pickup_zone_id'] = this.pickupZoneId;
    data['attachment'] = this.attachment;
    if (this.userInfo != null) {
      data['user_info'] = this.userInfo!.toJson();
    }
    if (this.tripDetails != null) {
      data['trip_details'] = this.tripDetails!.map((v) => v.toJson()).toList();
    }
    if (this.vehicleIdentity != null) {
      data['vehicle_identity'] =
          this.vehicleIdentity!.map((v) => v.toJson()).toList();
    }
    if (this.provider != null) {
      data['provider'] = this.provider!.toJson();
    }
    return data;
  }
}

class PickupLocation {
  String? lat;
  String? lng;
  String? locationName;
  String? locationType;

  PickupLocation({this.lat, this.lng, this.locationName, this.locationType});

  PickupLocation.fromJson(Map<String, dynamic> json) {
    lat = json['lat']?.toString();
    lng = json['lng']?.toString();
    locationName = json['location_name'];
    locationType = json['location_type'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lat'] = lat;
    data['lng'] = lng;
    data['location_name'] = locationName;
    data['location_type'] = locationType;
    return data;
  }
}

class UserInfo {
  String? contactPersonName;
  String? contactPersonNumber;
  String? contactPersonEmail;

  UserInfo(
      {this.contactPersonName,
        this.contactPersonNumber,
        this.contactPersonEmail});

  UserInfo.fromJson(Map<String, dynamic> json) {
    contactPersonName = json['contact_person_name'];
    contactPersonNumber = json['contact_person_number'];
    contactPersonEmail = json['contact_person_email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contact_person_name'] = this.contactPersonName;
    data['contact_person_number'] = this.contactPersonNumber;
    data['contact_person_email'] = this.contactPersonEmail;
    return data;
  }
}

class TripDetails {
  int? id;
  int? tripId;
  int? quantity;
  VehicleDetails? vehicleDetails;
  double? calculatedPrice;
  List<String>? licensePlateNumber;

  TripDetails({this.id, this.tripId, this.quantity, this.vehicleDetails, this.calculatedPrice, this.licensePlateNumber});

  TripDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tripId = json['trip_id'];
    quantity = json['quantity'];
    vehicleDetails = json['vehicle_details'] != null
        ? new VehicleDetails.fromJson(json['vehicle_details'])
        : null;
    calculatedPrice = json['calculated_price']?.toDouble();
    licensePlateNumber = json['license_plate_number'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['trip_id'] = this.tripId;
    data['quantity'] = this.quantity;
    if (this.vehicleDetails != null) {
      data['vehicle_details'] = this.vehicleDetails!.toJson();
    }
    data['calculated_price'] = this.calculatedPrice;
    data['license_plate_number'] = this.licensePlateNumber;
    return data;
  }
}

class VehicleDetails {
  int? id;
  String? name;
  String? description;
  String? thumbnail;
  String? images;
  int? providerId;
  int? brandId;
  int? categoryId;
  String? model;
  String? type;
  String? engineCapacity;
  String? enginePower;
  String? seatingCapacity;
  int? airCondition;
  String? fuelType;
  String? transmissionType;
  int? multipleVehicles;
  int? tripHourly;
  int? tripDistance;
  double? hourlyPrice;
  double? distancePrice;
  String? discountType;
  double? discountPrice;
  String? tag;
  String? documents;
  int? status;
  int? newTag;
  int? totalTrip;
  double? avgRating;
  int? totalReviews;
  String? createdAt;
  String? updatedAt;
  int? zoneId;
  // int? rating;
  String? thumbnailFullUrl;
  List<String>? imagesFullUrl;
  List<String>? documentsFullUrl;

  VehicleDetails(
      {this.id,
        this.name,
        this.description,
        this.thumbnail,
        this.images,
        this.providerId,
        this.brandId,
        this.categoryId,
        this.model,
        this.type,
        this.engineCapacity,
        this.enginePower,
        this.seatingCapacity,
        this.airCondition,
        this.fuelType,
        this.transmissionType,
        this.multipleVehicles,
        this.tripHourly,
        this.tripDistance,
        this.hourlyPrice,
        this.distancePrice,
        this.discountType,
        this.discountPrice,
        this.tag,
        this.documents,
        this.status,
        this.newTag,
        this.totalTrip,
        this.avgRating,
        this.totalReviews,
        this.createdAt,
        this.updatedAt,
        this.zoneId,
        // this.rating,
        this.thumbnailFullUrl,
        this.imagesFullUrl,
        this.documentsFullUrl,
        });

  VehicleDetails.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    thumbnail = json['thumbnail'];
    images = json['images'];
    providerId = json['provider_id'];
    brandId = json['brand_id'];
    categoryId = json['category_id'];
    model = json['model'];
    type = json['type'];
    engineCapacity = json['engine_capacity'];
    enginePower = json['engine_power'];
    seatingCapacity = json['seating_capacity'];
    airCondition = json['air_condition'];
    fuelType = json['fuel_type'];
    transmissionType = json['transmission_type'];
    multipleVehicles = json['multiple_vehicles'];
    tripHourly = json['trip_hourly'];
    tripDistance = json['trip_distance'];
    hourlyPrice = json['hourly_price']?.toDouble();
    distancePrice = json['distance_price']?.toDouble();
    discountType = json['discount_type'];
    discountPrice = json['discount_price']?.toDouble();
    tag = json['tag'];
    documents = json['documents'];
    status = json['status'];
    newTag = json['new_tag'];
    totalTrip = json['total_trip'];
    avgRating = json['avg_rating'] != null ? double.parse(json['avg_rating'].toString()) : null;
    // avgRating = json['avg_rating']?.toDouble();
    totalReviews = json['total_reviews'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    zoneId = json['zone_id'];
    // rating = int.tryParse(json['rating'].toString()) ?? json['rating'];
    thumbnailFullUrl = json['thumbnail_full_url'];
    imagesFullUrl = json['images_full_url'].cast<String>();
    documentsFullUrl = json['documents_full_url'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['thumbnail'] = this.thumbnail;
    data['images'] = this.images;
    data['provider_id'] = this.providerId;
    data['brand_id'] = this.brandId;
    data['category_id'] = this.categoryId;
    data['model'] = this.model;
    data['type'] = this.type;
    data['engine_capacity'] = this.engineCapacity;
    data['engine_power'] = this.enginePower;
    data['seating_capacity'] = this.seatingCapacity;
    data['air_condition'] = this.airCondition;
    data['fuel_type'] = this.fuelType;
    data['transmission_type'] = this.transmissionType;
    data['multiple_vehicles'] = this.multipleVehicles;
    data['trip_hourly'] = this.tripHourly;
    data['trip_distance'] = this.tripDistance;
    data['hourly_price'] = this.hourlyPrice;
    data['distance_price'] = this.distancePrice;
    data['discount_type'] = this.discountType;
    data['discount_price'] = this.discountPrice;
    data['tag'] = this.tag;
    data['documents'] = this.documents;
    data['status'] = this.status;
    data['new_tag'] = this.newTag;
    data['total_trip'] = this.totalTrip;
    data['avg_rating'] = this.avgRating;
    data['total_reviews'] = this.totalReviews;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['zone_id'] = this.zoneId;
    // data['rating'] = this.rating;
    data['thumbnail_full_url'] = this.thumbnailFullUrl;
    data['images_full_url'] = this.imagesFullUrl;
    data['documents_full_url'] = this.documentsFullUrl;
    return data;
  }
}

class VehicleIdentity {
  int? id;
  int? tripId;
  int? vehicleId;
  int? vehicleIdentityId;
  int? vehicleDriverId;
  String? createdAt;
  String? updatedAt;
  String? estimatedTripEndTime;
  int? tripDetailsId;
  String? licensePlateNumber;
  String? vehicleName;
  String? vehicleThumbnail;
  int? rating;
  String? comment;
  String? reply;
  DriverData? driverData;
  VehicleIdentityData? vehicleIdentityData;
  Vehicles? vehicles;

  VehicleIdentity(
      {this.id,
        this.tripId,
        this.vehicleId,
        this.vehicleIdentityId,
        this.vehicleDriverId,
        this.createdAt,
        this.updatedAt,
        this.estimatedTripEndTime,
        this.tripDetailsId,
        this.licensePlateNumber,
        this.vehicleName,
        this.vehicleThumbnail,
        this.rating,
        this.comment,
        this.reply,
        this.driverData,
        this.vehicleIdentityData,
        this.vehicles});

  VehicleIdentity.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    tripId = json['trip_id'];
    vehicleId = json['vehicle_id'];
    vehicleIdentityId = json['vehicle_identity_id'];
    vehicleDriverId = json['vehicle_driver_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    estimatedTripEndTime = json['estimated_trip_end_time'];
    tripDetailsId = json['trip_details_id'];
    licensePlateNumber = json['license_plate_number'];
    vehicleName = json['vehicle_name'];
    vehicleThumbnail = json['vehicle_thumbnail'];
    rating = json['rating'];
    comment = json['comment'];
    reply = json['reply'];
    driverData = json['driver_data'] != null
        ? new DriverData.fromJson(json['driver_data'])
        : null;
    vehicleIdentityData = json['vehicle_identity_data'] != null
        ? new VehicleIdentityData.fromJson(json['vehicle_identity_data'])
        : null;
    vehicles = json['vehicles'] != null
        ? new Vehicles.fromJson(json['vehicles'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['trip_id'] = this.tripId;
    data['vehicle_id'] = this.vehicleId;
    data['vehicle_identity_id'] = this.vehicleIdentityId;
    data['vehicle_driver_id'] = this.vehicleDriverId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['estimated_trip_end_time'] = this.estimatedTripEndTime;
    data['trip_details_id'] = this.tripDetailsId;
    data['license_plate_number'] = this.licensePlateNumber;
    data['vehicle_name'] = this.vehicleName;
    data['vehicle_thumbnail'] = this.vehicleThumbnail;
    data['rating'] = this.rating;
    data['comment'] = this.comment;
    data['reply'] = this.reply;
    if (this.driverData != null) {
      data['driver_data'] = this.driverData!.toJson();
    }
    if (this.vehicleIdentityData != null) {
      data['vehicle_identity_data'] = this.vehicleIdentityData!.toJson();
    }
    if (this.vehicles != null) {
      data['vehicles'] = this.vehicles!.toJson();
    }
    return data;
  }
}

class DriverData {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? phone;
  String? image;
  String? imageFullUrl;

  DriverData(
      {this.id,
        this.firstName,
        this.lastName,
        this.email,
        this.phone,
        this.image,
        this.imageFullUrl,
        });

  DriverData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    phone = json['phone'];
    image = json['image'];
    imageFullUrl = json['image_full_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['image'] = this.image;
    data['image_full_url'] = this.imageFullUrl;
    return data;
  }
}

class VehicleIdentityData {
  int? id;
  String? vinNumber;
  String? licensePlateNumber;

  VehicleIdentityData({this.id, this.vinNumber, this.licensePlateNumber});

  VehicleIdentityData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    vinNumber = json['vin_number'];
    licensePlateNumber = json['license_plate_number'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['vin_number'] = this.vinNumber;
    data['license_plate_number'] = this.licensePlateNumber;
    return data;
  }
}

class Vehicles {
  int? id;
  String? name;
  String? thumbnail;
  String? thumbnailFullUrl;
  List<String>? imagesFullUrl;
  // List<Null>? documentsFullUrl;
  // List<Null>? storage;

  Vehicles(
      {this.id,
        this.name,
        this.thumbnail,
        this.thumbnailFullUrl,
        this.imagesFullUrl,
        // this.documentsFullUrl,
        // this.storage
      });

  Vehicles.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    thumbnail = json['thumbnail'];
    thumbnailFullUrl = json['thumbnail_full_url'];
    if (json['images_full_url'] != null) {
      imagesFullUrl = <String>[];
      json['images_full_url'].forEach((v) {
        imagesFullUrl!.add(v);
      });
    }
    // if (json['documents_full_url'] != null) {
    //   documentsFullUrl = <Null>[];
    //   json['documents_full_url'].forEach((v) {
    //     documentsFullUrl!.add(new Null.fromJson(v));
    //   });
    // }
    // if (json['storage'] != null) {
    //   storage = <Null>[];
    //   json['storage'].forEach((v) {
    //     storage!.add(new Null.fromJson(v));
    //   });
    // }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['thumbnail'] = this.thumbnail;
    data['thumbnail_full_url'] = this.thumbnailFullUrl;
    if (this.imagesFullUrl != null) {
      data['images_full_url'] =
          this.imagesFullUrl!.map((v) => v).toList();
    }
    // if (this.documentsFullUrl != null) {
    //   data['documents_full_url'] =
    //       this.documentsFullUrl!.map((v) => v.toJson()).toList();
    // }
    // if (this.storage != null) {
    //   data['storage'] = this.storage!.map((v) => v.toJson()).toList();
    // }
    return data;
  }
}

class Provider {
  int? id;
  String? name;
  String? logo;
  String? coverPhoto;
  List<int>? rating;
  String? phone;
  int? totalVehicles;
  double? avgRating;
  int? ratingCount;
  bool? gstStatus;
  String? gstCode;
  bool? chat;
  bool? reviewSection;
  String? logoFullUrl;
  String? coverPhotoFullUrl;
  String? metaImageFullUrl;
  List<Translations>? translations;
  List<Storage>? storage;

  Provider(
      {this.id,
        this.name,
        this.logo,
        this.coverPhoto,
        this.rating,
        this.phone,
        this.totalVehicles,
        this.avgRating,
        this.ratingCount,
        this.gstStatus,
        this.gstCode,
        this.chat,
        this.reviewSection,
        this.logoFullUrl,
        this.coverPhotoFullUrl,
        this.metaImageFullUrl,
        this.translations,
        this.storage});

  Provider.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    logo = json['logo'];
    coverPhoto = json['cover_photo'];
    if(json['rating'] != null) {
      rating = json['rating'].cast<int>();
    }
    phone = json['phone'];
    totalVehicles = json['total_vehicles'];
    avgRating = json['avg_rating']?.toDouble();
    ratingCount = json['rating_count'];
    gstStatus = json['gst_status'];
    gstCode = json['gst_code'];
    chat = json['chat'] == 1;
    reviewSection = json['reviews_section'];
    gstCode = json['gst_code'];
    logoFullUrl = json['logo_full_url'];
    coverPhotoFullUrl = json['cover_photo_full_url'];
    metaImageFullUrl = json['meta_image_full_url'];
    if (json['translations'] != null) {
      translations = <Translations>[];
      json['translations'].forEach((v) {
        translations!.add(new Translations.fromJson(v));
      });
    }
    if (json['storage'] != null) {
      storage = <Storage>[];
      json['storage'].forEach((v) {
        storage!.add(new Storage.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['logo'] = this.logo;
    data['cover_photo'] = this.coverPhoto;
    data['rating'] = this.rating;
    data['phone'] = this.phone;
    data['total_vehicles'] = this.totalVehicles;
    data['avg_rating'] = this.avgRating;
    data['rating_count'] = this.ratingCount;
    data['gst_status'] = this.gstStatus;
    data['chat'] = this.chat;
    data['reviews_section'] = this.reviewSection;
    data['gst_code'] = this.gstCode;
    data['logo_full_url'] = this.logoFullUrl;
    data['cover_photo_full_url'] = this.coverPhotoFullUrl;
    data['meta_image_full_url'] = this.metaImageFullUrl;
    if (this.translations != null) {
      data['translations'] = this.translations!.map((v) => v.toJson()).toList();
    }
    if (this.storage != null) {
      data['storage'] = this.storage!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Translations {
  int? id;
  String? translationableType;
  int? translationableId;
  String? locale;
  String? key;
  String? value;
  String? createdAt;
  String? updatedAt;

  Translations(
      {this.id,
        this.translationableType,
        this.translationableId,
        this.locale,
        this.key,
        this.value,
        this.createdAt,
        this.updatedAt});

  Translations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    translationableType = json['translationable_type'];
    translationableId = json['translationable_id'];
    locale = json['locale'];
    key = json['key'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['translationable_type'] = this.translationableType;
    data['translationable_id'] = this.translationableId;
    data['locale'] = this.locale;
    data['key'] = this.key;
    data['value'] = this.value;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Storage {
  int? id;
  String? dataType;
  String? dataId;
  String? key;
  String? value;
  String? createdAt;
  String? updatedAt;

  Storage(
      {this.id,
        this.dataType,
        this.dataId,
        this.key,
        this.value,
        this.createdAt,
        this.updatedAt});

  Storage.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dataType = json['data_type'];
    dataId = json['data_id'];
    key = json['key'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['data_type'] = this.dataType;
    data['data_id'] = this.dataId;
    data['key'] = this.key;
    data['value'] = this.value;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}