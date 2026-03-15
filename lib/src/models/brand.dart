class Brand {
  final String id;
  final String? name;
  final String? description;
  final String? imageUrl;
  final String? createdAt;

  Brand({required this.id, this.name, this.description, this.imageUrl, this.createdAt});

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json['id'] ?? '', name: json['name'], description: json['description'],
    imageUrl: json['image_url'], createdAt: json['created_at'],
  );
}
