class AddonResponse {
  final String id;
  final String? name;
  final String? currency;
  final int? price;
  final String? createdAt;
  final String? updatedAt;

  AddonResponse({required this.id, this.name, this.currency, this.price, this.createdAt, this.updatedAt});

  factory AddonResponse.fromJson(Map<String, dynamic> json) => AddonResponse(
    id: json['id'] ?? '', name: json['name'], currency: json['currency'],
    price: json['price'], createdAt: json['created_at'], updatedAt: json['updated_at'],
  );
}
