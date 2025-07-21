class EzParcelTrackResponse {
  final String apiStatus;
  final String errorCode;
  final String errorRemark;
  final List<Shipment> result;

  EzParcelTrackResponse({
    required this.apiStatus,
    required this.errorCode,
    required this.errorRemark,
    required this.result,
  });

  factory EzParcelTrackResponse.fromJson(Map<String, dynamic> json) {
    return EzParcelTrackResponse(
      apiStatus: json['api_status'],
      errorCode: json['error_code'],
      errorRemark: json['error_remark'],
      result: List<Shipment>.from(
        json['result'].map((x) => Shipment.fromJson(x)),
      ),
    );
  }
}

class Shipment {
  final String latestStatus;
  final String latestUpdate;
  final String awb;
  final String sender;
  final String receiver;
  final List<ShipmentEvent> events;

  Shipment({
    required this.latestStatus,
    required this.latestUpdate,
    required this.awb,
    required this.sender,
    required this.receiver,
    required this.events,
  });

  factory Shipment.fromJson(Map<String, dynamic> json) {
    final statusList = json['status_list'] as Map<String, dynamic>;

    final sender = statusList['sender'] ?? '';
    final receiver = statusList['receiver'] ?? '';

    final events = statusList.entries.where((e) => e.key != 'sender' && e.key != 'receiver' && e.key != 'status').map((e) => ShipmentEvent.fromJson(e.value)).toList();

    return Shipment(
      latestStatus: json['latest_status'],
      latestUpdate: json['latest_update'],
      awb: json['awb'],
      sender: sender,
      receiver: receiver,
      events: events,
    );
  }
}

class ShipmentEvent {
  final String eventDate;
  final String eventTime;
  final String status;
  final String location;

  ShipmentEvent({
    required this.eventDate,
    required this.eventTime,
    required this.status,
    required this.location,
  });

  factory ShipmentEvent.fromJson(Map<String, dynamic> json) {
    return ShipmentEvent(
      eventDate: json['event_date'],
      eventTime: json['event_time'],
      status: json['status'],
      location: json['location'],
    );
  }
}
