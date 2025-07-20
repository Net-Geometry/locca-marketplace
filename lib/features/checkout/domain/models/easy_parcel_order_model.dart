class EasyParcelOrderModel {
  final double weight;
  final String content;
  final int value;
  final String serviceId;

  final String pickName;
  final String pickContact;
  final String pickAddr1;
  final String pickCity;
  final String pickState;
  final String pickCode;
  final String pickCountry;

  final String sendName;
  final String sendContact;
  final String sendAddr1;
  final String sendCity;
  final String sendState;
  final String sendCode;
  final String sendCountry;

  final String collectDate;
  final bool sms;
  final String sendEmail;

  EasyParcelOrderModel({
    required this.weight,
    required this.content,
    required this.value,
    required this.serviceId,
    required this.pickName,
    required this.pickContact,
    required this.pickAddr1,
    required this.pickCity,
    required this.pickState,
    required this.pickCode,
    required this.pickCountry,
    required this.sendName,
    required this.sendContact,
    required this.sendAddr1,
    required this.sendCity,
    required this.sendState,
    required this.sendCode,
    required this.sendCountry,
    required this.collectDate,
    required this.sms,
    required this.sendEmail,
  });

  factory EasyParcelOrderModel.fromJson(Map<String, dynamic> json) {
    return EasyParcelOrderModel(
      weight: (json['weight'] as num).toDouble(),
      content: json['content'] ?? '',
      value: json['value'] ?? 0,
      serviceId: json['service_id'] ?? '',
      pickName: json['pick_name'] ?? '',
      pickContact: json['pick_contact'] ?? '',
      pickAddr1: json['pick_addr1'] ?? '',
      pickCity: json['pick_city'] ?? '',
      pickState: json['pick_state'] ?? '',
      pickCode: json['pick_code'] ?? '',
      pickCountry: json['pick_country'] ?? '',
      sendName: json['send_name'] ?? '',
      sendContact: json['send_contact'] ?? '',
      sendAddr1: json['send_addr1'] ?? '',
      sendCity: json['send_city'] ?? '',
      sendState: json['send_state'] ?? '',
      sendCode: json['send_code'] ?? '',
      sendCountry: json['send_country'] ?? '',
      collectDate: json['collect_date'] ?? '',
      sms: json['sms'] ?? false,
      sendEmail: json['send_email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'weight': weight,
      'content': content,
      'value': value,
      'service_id': serviceId,
      'pick_name': pickName,
      'pick_contact': pickContact,
      'pick_addr1': pickAddr1,
      'pick_city': pickCity,
      'pick_state': pickState,
      'pick_code': pickCode,
      'pick_country': pickCountry,
      'send_name': sendName,
      'send_contact': sendContact,
      'send_addr1': sendAddr1,
      'send_city': sendCity,
      'send_state': sendState,
      'send_code': sendCode,
      'send_country': sendCountry,
      'collect_date': collectDate,
      'sms': sms,
      'send_email': sendEmail,
    };
  }
}