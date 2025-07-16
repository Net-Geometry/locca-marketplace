

class EasyParcelRateResponse {
  final bool success;
  final EasyParcelRateData data;

  EasyParcelRateResponse({required this.success, required this.data});

  factory EasyParcelRateResponse.fromJson(Map<String, dynamic> json) {
    return EasyParcelRateResponse(
      success: json['success'],
      data: EasyParcelRateData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'data': data.toJson(),
  };
}

class EasyParcelRateData {
  final String apiStatus;
  final String errorCode;
  final String errorRemark;
  final List<EasyParcelRateResult> result;

  EasyParcelRateData({
    required this.apiStatus,
    required this.errorCode,
    required this.errorRemark,
    required this.result,
  });

  factory EasyParcelRateData.fromJson(Map<String, dynamic> json) {
    return EasyParcelRateData(
      apiStatus: json['api_status'],
      errorCode: json['error_code'],
      errorRemark: json['error_remark'],
      result: (json['result'] as List)
          .map((e) => EasyParcelRateResult.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'api_status': apiStatus,
    'error_code': errorCode,
    'error_remark': errorRemark,
    'result': result.map((e) => e.toJson()).toList(),
  };
}

class EasyParcelRateResult {
  final String reqId;
  final String status;
  final String remarks;
  final List<Rate> rates;
  final PgeonPoint pgeonPoint;

  EasyParcelRateResult({
    required this.reqId,
    required this.status,
    required this.remarks,
    required this.rates,
    required this.pgeonPoint,
  });

  factory EasyParcelRateResult.fromJson(Map<String, dynamic> json) {
    return EasyParcelRateResult(
      reqId: json['REQ_ID'],
      status: json['status'],
      remarks: json['remarks'],
      rates: (json['rates'] as List).map((e) => Rate.fromJson(e)).toList(),
      pgeonPoint: PgeonPoint.fromJson(json['pgeon_point']),
    );
  }

  Map<String, dynamic> toJson() => {
    'REQ_ID': reqId,
    'status': status,
    'remarks': remarks,
    'rates': rates.map((e) => e.toJson()).toList(),
    'pgeon_point': pgeonPoint.toJson(),
  };
}

class Rate {
  final String rateId;
  final String serviceDetail;
  final int sid;
  final String cid;
  final String serviceId;
  final String serviceType;
  final String courierId;
  final String courierLogo;
  final String scheduledStartDate;
  final String pickupDate;
  final String delivery;
  final String addonSmsNotificationPrice;
  final String addonEmailNotificationPrice;
  final String addonWhatsappNotificationPrice;
  final String addonAwbBrandingPrice;
  final String price;
  final String addonPrice;
  final String shipmentPrice;
  final double shipmentTax;
  final int requireMinOrder;
  final String serviceName;
  final String courierName;
  final bool codServiceAvailable;
  final String codServiceMinCodAmount;
  final String codServiceMaxCodAmount;
  final String codChargesCalculation;
  final int basicInsuranceMaxValue;
  final String basicInsuranceCurrency;
  final bool coveredByInsurePlus;
  final bool addonInsuranceAvailable;
  final int addonInsuranceCharges;
  final bool whatsappTrackingAvailable;
  final String whatsappTrackingPrice;
  final int whatsappTrackingTax;
  final int emailTrackingTax;
  final int smsTrackingTax;
  final int awbBrandingTax;
  final int importTaxCharges;
  final int importDutyCharges;
  final int handlingCharges;

  Rate({
    required this.rateId,
    required this.serviceDetail,
    required this.sid,
    required this.cid,
    required this.serviceId,
    required this.serviceType,
    required this.courierId,
    required this.courierLogo,
    required this.scheduledStartDate,
    required this.pickupDate,
    required this.delivery,
    required this.addonSmsNotificationPrice,
    required this.addonEmailNotificationPrice,
    required this.addonWhatsappNotificationPrice,
    required this.addonAwbBrandingPrice,
    required this.price,
    required this.addonPrice,
    required this.shipmentPrice,
    required this.shipmentTax,
    required this.requireMinOrder,
    required this.serviceName,
    required this.courierName,
    required this.codServiceAvailable,
    required this.codServiceMinCodAmount,
    required this.codServiceMaxCodAmount,
    required this.codChargesCalculation,
    required this.basicInsuranceMaxValue,
    required this.basicInsuranceCurrency,
    required this.coveredByInsurePlus,
    required this.addonInsuranceAvailable,
    required this.addonInsuranceCharges,
    required this.whatsappTrackingAvailable,
    required this.whatsappTrackingPrice,
    required this.whatsappTrackingTax,
    required this.emailTrackingTax,
    required this.smsTrackingTax,
    required this.awbBrandingTax,
    required this.importTaxCharges,
    required this.importDutyCharges,
    required this.handlingCharges,
  });

  factory Rate.fromJson(Map<String, dynamic> json) {
    return Rate(
      rateId: json['rate_id'],
      serviceDetail: json['service_detail'],
      sid: json['sid'],
      cid: json['cid'],
      serviceId: json['service_id'],
      serviceType: json['service_type'],
      courierId: json['courier_id'],
      courierLogo: json['courier_logo'],
      scheduledStartDate: json['scheduled_start_date'],
      pickupDate: json['pickup_date'],
      delivery: json['delivery'],
      addonSmsNotificationPrice: json['addon_sms_notification_price'],
      addonEmailNotificationPrice: json['addon_email_notification_price'],
      addonWhatsappNotificationPrice: json['addon_whatsapp_notification_price'],
      addonAwbBrandingPrice: json['addon_awb_branding_price'],
      price: json['price'],
      addonPrice: json['addon_price'],
      shipmentPrice: json['shipment_price'],
      shipmentTax: (json['shipment_tax'] as num).toDouble(),
      requireMinOrder: json['require_min_order'],
      serviceName: json['service_name'],
      courierName: json['courier_name'],
      codServiceAvailable: json['cod_service_available'],
      codServiceMinCodAmount: json['cod_service_min_cod_amount'],
      codServiceMaxCodAmount: json['cod_service_max_cod_amount'],
      codChargesCalculation: json['cod_charges_calculation'],
      basicInsuranceMaxValue: json['basic_insurance_max_value'],
      basicInsuranceCurrency: json['basic_insurance_currency'],
      coveredByInsurePlus: json['covered_by_insure_plus'],
      addonInsuranceAvailable: json['addon_insurance_available'],
      addonInsuranceCharges: json['addon_insurance_charges'],
      whatsappTrackingAvailable: json['whatsapp_tracking_available'],
      whatsappTrackingPrice: json['whatsapp_tracking_price'],
      whatsappTrackingTax: json['whatsapp_tracking_tax'],
      emailTrackingTax: json['email_tracking_tax'],
      smsTrackingTax: json['sms_tracking_tax'],
      awbBrandingTax: json['awb_branding_tax'],
      importTaxCharges: json['import_tax_charges'],
      importDutyCharges: json['import_duty_charges'],
      handlingCharges: json['handling_charges'],
    );
  }

  Map<String, dynamic> toJson() => {
    'rate_id': rateId,
    'service_detail': serviceDetail,
    'sid': sid,
    'cid': cid,
    'service_id': serviceId,
    'service_type': serviceType,
    'courier_id': courierId,
    'courier_logo': courierLogo,
    'scheduled_start_date': scheduledStartDate,
    'pickup_date': pickupDate,
    'delivery': delivery,
    'addon_sms_notification_price': addonSmsNotificationPrice,
    'addon_email_notification_price': addonEmailNotificationPrice,
    'addon_whatsapp_notification_price': addonWhatsappNotificationPrice,
    'addon_awb_branding_price': addonAwbBrandingPrice,
    'price': price,
    'addon_price': addonPrice,
    'shipment_price': shipmentPrice,
    'shipment_tax': shipmentTax,
    'require_min_order': requireMinOrder,
    'service_name': serviceName,
    'courier_name': courierName,
    'cod_service_available': codServiceAvailable,
    'cod_service_min_cod_amount': codServiceMinCodAmount,
    'cod_service_max_cod_amount': codServiceMaxCodAmount,
    'cod_charges_calculation': codChargesCalculation,
    'basic_insurance_max_value': basicInsuranceMaxValue,
    'basic_insurance_currency': basicInsuranceCurrency,
    'covered_by_insure_plus': coveredByInsurePlus,
    'addon_insurance_available': addonInsuranceAvailable,
    'addon_insurance_charges': addonInsuranceCharges,
    'whatsapp_tracking_available': whatsappTrackingAvailable,
    'whatsapp_tracking_price': whatsappTrackingPrice,
    'whatsapp_tracking_tax': whatsappTrackingTax,
    'email_tracking_tax': emailTrackingTax,
    'sms_tracking_tax': smsTrackingTax,
    'awb_branding_tax': awbBrandingTax,
    'import_tax_charges': importTaxCharges,
    'import_duty_charges': importDutyCharges,
    'handling_charges': handlingCharges,
  };
}

class PgeonPoint {
  final List<dynamic> senderPoint;
  final List<dynamic> receiverPoint;

  PgeonPoint({required this.senderPoint, required this.receiverPoint});

  factory PgeonPoint.fromJson(Map<String, dynamic> json) {
    return PgeonPoint(
      senderPoint: json['Sender_point'] ?? [],
      receiverPoint: json['Receiver_point'] ?? [],
    );
  }

  Map<String, dynamic> toJson() => {
    'Sender_point': senderPoint,
    'Receiver_point': receiverPoint,
  };
}
