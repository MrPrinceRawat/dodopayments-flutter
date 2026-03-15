class Meter {
  final String id;
  final String? name;
  final String? eventName;
  final String? aggregation;
  final String? createdAt;

  Meter({required this.id, this.name, this.eventName, this.aggregation, this.createdAt});

  factory Meter.fromJson(Map<String, dynamic> json) => Meter(
    id: json['id'] ?? '', name: json['name'], eventName: json['event_name'],
    aggregation: json['aggregation'], createdAt: json['created_at'],
  );
}

class Event {
  final String? eventId;
  final String? meterId;
  final String? customerId;
  final String? subscriptionId;
  final double? value;
  final String? timestamp;

  Event({this.eventId, this.meterId, this.customerId, this.subscriptionId, this.value, this.timestamp});

  factory Event.fromJson(Map<String, dynamic> json) => Event(
    eventId: json['event_id'], meterId: json['meter_id'], customerId: json['customer_id'],
    subscriptionId: json['subscription_id'], value: (json['value'] as num?)?.toDouble(), timestamp: json['timestamp'],
  );
}

class UsageEventIngestResponse {
  final List<String>? eventIds;
  UsageEventIngestResponse({this.eventIds});
  factory UsageEventIngestResponse.fromJson(Map<String, dynamic> json) => UsageEventIngestResponse(
    eventIds: (json['event_ids'] as List?)?.cast<String>(),
  );
}
