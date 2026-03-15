class WebhookDetails {
  final String id;
  final String? url;
  final List<String>? events;
  final bool? active;
  final String? createdAt;

  WebhookDetails({required this.id, this.url, this.events, this.active, this.createdAt});

  factory WebhookDetails.fromJson(Map<String, dynamic> json) => WebhookDetails(
    id: json['id'] ?? '', url: json['url'], events: (json['events'] as List?)?.cast<String>(),
    active: json['active'], createdAt: json['created_at'],
  );
}
