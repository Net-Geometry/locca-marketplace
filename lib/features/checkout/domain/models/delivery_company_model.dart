class DeliveryCompanyModel {
  String? name;
  String? id;
  String? logo;
  String? companyPhone;
  String? expectedDeliveryDate;

  DeliveryCompanyModel({
    this.name,
    this.id,
    this.logo,
    this.companyPhone,
    this.expectedDeliveryDate,
  });

  factory DeliveryCompanyModel.fromJson(Map<String, dynamic> json) {
    return DeliveryCompanyModel(
      name: json['company_name'] as String?,
      id: json['company_id'] as String?,
      logo: json['company_logo'] as String?,
      companyPhone: json['company_phone'] as String?,
      expectedDeliveryDate: json['expected_delivery_date'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['company_name'] = name;
    data['company_id'] = id;
    data['company_logo'] = logo;
    data['company_phone'] = companyPhone;
    data['expected_delivery_date'] = expectedDeliveryDate;
    return data;
  }
}
