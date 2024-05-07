class BusinessPlanBody {
  String? businessPlan;
  String? storeId;
  String? packageId;
  String? payment;

  BusinessPlanBody({this.businessPlan, this.storeId, this.packageId, this.payment});

  BusinessPlanBody.fromJson(Map<String, dynamic> json) {
    businessPlan = json['business_plan'];
    storeId = json['store_id'];
    packageId = json['package_id'];
    payment = json['payment'];
  }

  Map<String, String?> toJson() {
    final Map<String, String?> data = <String, String?>{};
    data['business_plan'] = businessPlan;
    data['store_id'] = storeId;
    data['package_id'] = packageId;
    data['payment'] = payment;
    return data;
  }
}
