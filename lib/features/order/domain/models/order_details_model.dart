import 'package:sixam_mart/features/item/domain/models/item_model.dart';

class OrderDetailsModel {
  int? id;
  int? itemId;
  int? orderId;
  double? price;
  Item? itemDetails;
  List<Variation>? variation;
  List<FoodVariation>? foodVariation;
  List<AddOn>? addOns;
  double? discountOnItem;
  String? discountType;
  int? quantity;
  double? taxAmount;
  String? variant;
  String? createdAt;
  String? updatedAt;
  int? itemCampaignId;
  double? totalAddOnPrice;
  String? imageFullUrl;
  int? isGuest;

  // New fields
  String? awbNo;
  String? easyParcelOrderNo;
  String? awbIdLink;
  String? trackingUrl;
  String? easyParcelOrderAmount;
  String? easyParcelRateId;
  String? easyParcelServiceId;
  String? easyParcelCourierId;
  String? easyParcelCourierLogoLink;
  String? easyParcelDelivery;
  String? easyParcelServiceName;
  String? easyParcelCourierName;
  String? isStoreManageDelivery;

  OrderDetailsModel({
    this.id,
    this.itemId,
    this.orderId,
    this.price,
    this.itemDetails,
    this.variation,
    this.foodVariation,
    this.addOns,
    this.discountOnItem,
    this.discountType,
    this.quantity,
    this.taxAmount,
    this.variant,
    this.createdAt,
    this.updatedAt,
    this.itemCampaignId,
    this.totalAddOnPrice,
    this.imageFullUrl,
    this.isGuest,
    this.awbNo,
    this.awbIdLink,
    this.trackingUrl,
    this.easyParcelOrderAmount,
    this.easyParcelRateId,
    this.easyParcelServiceId,
    this.easyParcelCourierId,
    this.easyParcelCourierLogoLink,
    this.easyParcelDelivery,
    this.easyParcelServiceName,
    this.easyParcelCourierName,
    this.isStoreManageDelivery,
  });

  OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    itemId = json['item_id'];
    orderId = json['order_id'];
    price = json['price'].toDouble();
    itemDetails = json['item_details'] != null ? Item.fromJson(json['item_details']) : null;
    variation = [];
    foodVariation = [];
    if (json['variation'] != null && json['variation'].isNotEmpty) {
      if (json['variation'][0]['values'] != null) {
        json['variation'].forEach((v) {
          foodVariation!.add(FoodVariation.fromJson(v));
        });
      } else {
        json['variation'].forEach((v) {
          variation!.add(Variation.fromJson(v));
        });
      }
    }
    if (json['add_ons'] != null) {
      addOns = [];
      json['add_ons'].forEach((v) {
        addOns!.add(AddOn.fromJson(v));
      });
    }
    discountOnItem = json['discount_on_item']?.toDouble();
    discountType = json['discount_type'];
    quantity = json['quantity'];
    taxAmount = json['tax_amount']?.toDouble();
    variant = json['variant'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    itemCampaignId = json['item_campaign_id'];
    totalAddOnPrice = json['total_add_on_price']?.toDouble();
    imageFullUrl = json['image_full_url'];
    isGuest = json['is_guest'];

    /// NEW
    isStoreManageDelivery = json['is_store_manage_delivery'].toString();
    final easyParcel = json['third_party_delivery_info'];
    if (easyParcel != null) {
      easyParcelOrderNo = easyParcel['easy_parcel_order_no'];
      awbIdLink = easyParcel['awb_id_link'];
      trackingUrl = easyParcel['tracking_url'];
      easyParcelOrderAmount = easyParcel['easy_parcel_order_amount'];
      easyParcelRateId = easyParcel['easy_parcel_rate_id'];
      easyParcelServiceId = easyParcel['easy_parcel_service_id'];
      easyParcelCourierId = easyParcel['easy_parcel_courier_id'];
      easyParcelCourierLogoLink = easyParcel['easy_parcel_courier_logo_link'];
      easyParcelDelivery = easyParcel['easy_parcel_delivery'];
      easyParcelServiceName = easyParcel['easy_parcel_service_name'];
      easyParcelCourierName = easyParcel['easy_parcel_courier_name'];
    }

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['item_id'] = itemId;
    data['order_id'] = orderId;
    data['price'] = price;
    if (itemDetails != null) {
      data['item_details'] = itemDetails!.toJson();
    }
    if (variation != null) {
      data['variation'] = variation!.map((v) => v.toJson()).toList();
    } else if (foodVariation != null) {
      data['variation'] = foodVariation!.map((v) => v.toJson()).toList();
    }
    if (addOns != null) {
      data['add_ons'] = addOns!.map((v) => v.toJson()).toList();
    }
    data['discount_on_item'] = discountOnItem;
    data['discount_type'] = discountType;
    data['quantity'] = quantity;
    data['tax_amount'] = taxAmount;
    data['variant'] = variant;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['item_campaign_id'] = itemCampaignId;
    data['total_add_on_price'] = totalAddOnPrice;
    data['image_full_url'] = imageFullUrl;
    data['is_guest'] = isGuest;
    return data;
  }
}

class AddOn {
  String? name;
  double? price;
  int? quantity;

  AddOn({
    this.name,
    this.price,
    this.quantity,
  });

  AddOn.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    price = json['price'].toDouble();
    quantity = int.parse(json['quantity'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['price'] = price;
    data['quantity'] = quantity;
    return data;
  }
}
