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
  String? link;
  Store? store;
  Null? item;
  String? imageFullUrl;

  Banners(
      {this.id,
        this.title,
        this.type,
        this.image,
        this.link,
        this.store,
        this.item,
        this.imageFullUrl});

  Banners.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    image = json['image'];
    link = json['link'];
    store = json['store'] != null ? new Store.fromJson(json['store']) : null;
    item = json['item'];
    imageFullUrl = json['image_full_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['image'] = this.image;
    data['link'] = this.link;
    if (this.store != null) {
      data['store'] = this.store!.toJson();
    }
    data['item'] = this.item;
    data['image_full_url'] = this.imageFullUrl;
    return data;
  }
}

class Store {
  int? id;
  String? name;
  String? phone;
  String? email;
  String? logo;
  String? latitude;
  String? longitude;
  String? address;
  Null? footerText;
  int? minimumOrder;
  Null? comission;
  bool? scheduleOrder;
  int? status;
  int? vendorId;
  String? createdAt;
  String? updatedAt;
  bool? freeDelivery;
  String? coverPhoto;
  bool? delivery;
  bool? takeAway;
  bool? itemSection;
  int? tax;
  int? zoneId;
  bool? reviewsSection;
  bool? active;
  String? offDay;
  int? selfDeliverySystem;
  bool? posSystem;
  int? minimumShippingCharge;
  String? deliveryTime;
  int? veg;
  int? nonVeg;
  int? orderCount;
  int? totalOrder;
  int? moduleId;
  int? orderPlaceToScheduleInterval;
  int? featured;
  int? perKmShippingCharge;
  bool? prescriptionOrder;
  String? slug;
  double? maximumShippingCharge;
  bool? cutlery;
  String? metaTitle;
  String? metaDescription;
  String? metaImage;
  int? announcement;
  String? announcementMessage;
  String? storeBusinessModel;
  int? packageId;
  int? flatDeliveryFee;
  // int? pickupZoneId;
  String? comment;
  bool? isRecommended;
  int? minimumStockForWarning;
  bool? halalTagStatus;
  bool? extraPackagingStatus;
  int? extraPackagingAmount;
  List<int>? ratings;
  double? avgRating;
  int? ratingCount;
  int? positiveRating;
  int? totalItems;
  int? totalCampaigns;
  String? currentOpeningTime;
  bool? gstStatus;
  String? gstCode;
  String? logoFullUrl;
  String? coverPhotoFullUrl;
  String? metaImageFullUrl;
  List<Translations>? translations;
  List<Storage>? storage;
  Module? module;

  Store(
      {this.id,
        this.name,
        this.phone,
        this.email,
        this.logo,
        this.latitude,
        this.longitude,
        this.address,
        this.footerText,
        this.minimumOrder,
        this.comission,
        this.scheduleOrder,
        this.status,
        this.vendorId,
        this.createdAt,
        this.updatedAt,
        this.freeDelivery,
        this.coverPhoto,
        this.delivery,
        this.takeAway,
        this.itemSection,
        this.tax,
        this.zoneId,
        this.reviewsSection,
        this.active,
        this.offDay,
        this.selfDeliverySystem,
        this.posSystem,
        this.minimumShippingCharge,
        this.deliveryTime,
        this.veg,
        this.nonVeg,
        this.orderCount,
        this.totalOrder,
        this.moduleId,
        this.orderPlaceToScheduleInterval,
        this.featured,
        this.perKmShippingCharge,
        this.prescriptionOrder,
        this.slug,
        this.maximumShippingCharge,
        this.cutlery,
        this.metaTitle,
        this.metaDescription,
        this.metaImage,
        this.announcement,
        this.announcementMessage,
        this.storeBusinessModel,
        this.packageId,
        this.flatDeliveryFee,
        // this.pickupZoneId,
        this.comment,
        this.isRecommended,
        this.minimumStockForWarning,
        this.halalTagStatus,
        this.extraPackagingStatus,
        this.extraPackagingAmount,
        this.ratings,
        this.avgRating,
        this.ratingCount,
        this.positiveRating,
        this.totalItems,
        this.totalCampaigns,
        this.currentOpeningTime,
        this.gstStatus,
        this.gstCode,
        this.logoFullUrl,
        this.coverPhotoFullUrl,
        this.metaImageFullUrl,
        this.translations,
        this.storage,
        this.module,
      });

  Store.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    phone = json['phone'];
    email = json['email'];
    logo = json['logo'];
    latitude = json['latitude'];
    longitude = json['longitude'];
    address = json['address'];
    footerText = json['footer_text'];
    minimumOrder = json['minimum_order'];
    comission = json['comission'];
    scheduleOrder = json['schedule_order'];
    status = json['status'];
    vendorId = json['vendor_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    freeDelivery = json['free_delivery'];
    coverPhoto = json['cover_photo'];
    delivery = json['delivery'];
    takeAway = json['take_away'];
    itemSection = json['item_section'];
    tax = json['tax'];
    zoneId = json['zone_id'];
    reviewsSection = json['reviews_section'];
    active = json['active'];
    offDay = json['off_day'];
    selfDeliverySystem = json['self_delivery_system'];
    posSystem = json['pos_system'];
    minimumShippingCharge = json['minimum_shipping_charge'];
    deliveryTime = json['delivery_time'];
    veg = json['veg'];
    nonVeg = json['non_veg'];
    orderCount = json['order_count'];
    totalOrder = json['total_order'];
    moduleId = json['module_id'];
    orderPlaceToScheduleInterval = json['order_place_to_schedule_interval'];
    featured = json['featured'];
    perKmShippingCharge = json['per_km_shipping_charge'];
    prescriptionOrder = json['prescription_order'];
    slug = json['slug'];
    maximumShippingCharge = json['maximum_shipping_charge'];
    cutlery = json['cutlery'];
    metaTitle = json['meta_title'];
    metaDescription = json['meta_description'];
    metaImage = json['meta_image'];
    announcement = json['announcement'];
    announcementMessage = json['announcement_message'];
    storeBusinessModel = json['store_business_model'];
    packageId = json['package_id'];
    flatDeliveryFee = json['flat_delivery_fee'];
    // pickupZoneId = json['pickup_zone_id'] != null ? int.parse(json['pickup_zone_id'].toString()) : null;
    comment = json['comment'];
    isRecommended = json['is_recommended'];
    minimumStockForWarning = json['minimum_stock_for_warning'];
    halalTagStatus = json['halal_tag_status'];
    extraPackagingStatus = json['extra_packaging_status'];
    extraPackagingAmount = json['extra_packaging_amount'];
    ratings = json['ratings'].cast<int>();
    avgRating = json['avg_rating']?.toDouble();
    ratingCount = json['rating_count'];
    positiveRating = json['positive_rating'];
    totalItems = json['total_items'];
    totalCampaigns = json['total_campaigns'];
    currentOpeningTime = json['current_opening_time'];
    gstStatus = json['gst_status'];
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
    module =
    json['module'] != null ? new Module.fromJson(json['module']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['phone'] = this.phone;
    data['email'] = this.email;
    data['logo'] = this.logo;
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    data['address'] = this.address;
    data['footer_text'] = this.footerText;
    data['minimum_order'] = this.minimumOrder;
    data['comission'] = this.comission;
    data['schedule_order'] = this.scheduleOrder;
    data['status'] = this.status;
    data['vendor_id'] = this.vendorId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['free_delivery'] = this.freeDelivery;
    data['cover_photo'] = this.coverPhoto;
    data['delivery'] = this.delivery;
    data['take_away'] = this.takeAway;
    data['item_section'] = this.itemSection;
    data['tax'] = this.tax;
    data['zone_id'] = this.zoneId;
    data['reviews_section'] = this.reviewsSection;
    data['active'] = this.active;
    data['off_day'] = this.offDay;
    data['self_delivery_system'] = this.selfDeliverySystem;
    data['pos_system'] = this.posSystem;
    data['minimum_shipping_charge'] = this.minimumShippingCharge;
    data['delivery_time'] = this.deliveryTime;
    data['veg'] = this.veg;
    data['non_veg'] = this.nonVeg;
    data['order_count'] = this.orderCount;
    data['total_order'] = this.totalOrder;
    data['module_id'] = this.moduleId;
    data['order_place_to_schedule_interval'] =
        this.orderPlaceToScheduleInterval;
    data['featured'] = this.featured;
    data['per_km_shipping_charge'] = this.perKmShippingCharge;
    data['prescription_order'] = this.prescriptionOrder;
    data['slug'] = this.slug;
    data['maximum_shipping_charge'] = this.maximumShippingCharge;
    data['cutlery'] = this.cutlery;
    data['meta_title'] = this.metaTitle;
    data['meta_description'] = this.metaDescription;
    data['meta_image'] = this.metaImage;
    data['announcement'] = this.announcement;
    data['announcement_message'] = this.announcementMessage;
    data['store_business_model'] = this.storeBusinessModel;
    data['package_id'] = this.packageId;
    data['flat_delivery_fee'] = this.flatDeliveryFee;
    // data['pickup_zone_id'] = pickupZoneId;
    data['comment'] = this.comment;
    data['is_recommended'] = this.isRecommended;
    data['minimum_stock_for_warning'] = this.minimumStockForWarning;
    data['halal_tag_status'] = this.halalTagStatus;
    data['extra_packaging_status'] = this.extraPackagingStatus;
    data['extra_packaging_amount'] = this.extraPackagingAmount;
    data['ratings'] = this.ratings;
    data['avg_rating'] = this.avgRating;
    data['rating_count'] = this.ratingCount;
    data['positive_rating'] = this.positiveRating;
    data['total_items'] = this.totalItems;
    data['total_campaigns'] = this.totalCampaigns;
    data['current_opening_time'] = this.currentOpeningTime;
    data['gst_status'] = this.gstStatus;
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
    if (this.module != null) {
      data['module'] = this.module!.toJson();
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
  Null? createdAt;
  Null? updatedAt;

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

class Module {
  int? id;
  String? moduleName;
  String? moduleType;
  String? thumbnail;
  String? status;
  int? storesCount;
  String? createdAt;
  String? updatedAt;
  String? icon;
  int? themeId;
  String? description;
  int? allZoneService;
  String? iconFullUrl;
  String? thumbnailFullUrl;

  Module(
      {this.id,
        this.moduleName,
        this.moduleType,
        this.thumbnail,
        this.status,
        this.storesCount,
        this.createdAt,
        this.updatedAt,
        this.icon,
        this.themeId,
        this.description,
        this.allZoneService,
        this.iconFullUrl,
        this.thumbnailFullUrl,
      });

  Module.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    moduleName = json['module_name'];
    moduleType = json['module_type'];
    thumbnail = json['thumbnail'];
    status = json['status'];
    storesCount = json['stores_count'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    icon = json['icon'];
    themeId = json['theme_id'];
    description = json['description'];
    allZoneService = json['all_zone_service'];
    iconFullUrl = json['icon_full_url'];
    thumbnailFullUrl = json['thumbnail_full_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['module_name'] = this.moduleName;
    data['module_type'] = this.moduleType;
    data['thumbnail'] = this.thumbnail;
    data['status'] = this.status;
    data['stores_count'] = this.storesCount;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['icon'] = this.icon;
    data['theme_id'] = this.themeId;
    data['description'] = this.description;
    data['all_zone_service'] = this.allZoneService;
    data['icon_full_url'] = this.iconFullUrl;
    data['thumbnail_full_url'] = this.thumbnailFullUrl;
    return data;
  }
}