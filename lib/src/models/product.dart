class Product {
  final String productId;
  final String? businessId;
  final String name;
  final String? description;
  final ProductPrice? price;
  final String? taxCategory;
  final String? image;
  final String? createdAt;
  final String? updatedAt;
  final bool? isRecurring;
  final bool? licenseKeyEnabled;
  final Map<String, dynamic>? metadata;

  Product({required this.productId, this.businessId, required this.name, this.description, this.price, this.taxCategory, this.image, this.createdAt, this.updatedAt, this.isRecurring, this.licenseKeyEnabled, this.metadata});

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    productId: json['product_id'] ?? '', businessId: json['business_id'], name: json['name'] ?? '',
    description: json['description'], price: json['price'] != null ? ProductPrice.fromJson(json['price']) : null,
    taxCategory: json['tax_category'], image: json['image'], createdAt: json['created_at'],
    updatedAt: json['updated_at'], isRecurring: json['is_recurring'], licenseKeyEnabled: json['license_key_enabled'],
    metadata: json['metadata'] != null ? Map<String, dynamic>.from(json['metadata']) : null,
  );
}

class ProductPrice {
  final String type;
  final int price;
  final String currency;
  final bool? taxInclusive;
  final int? discount;
  final bool? purchasingPowerParity;
  final bool? payWhatYouWant;
  final int? suggestedPrice;

  ProductPrice({required this.type, required this.price, required this.currency, this.taxInclusive, this.discount, this.purchasingPowerParity, this.payWhatYouWant, this.suggestedPrice});

  factory ProductPrice.fromJson(Map<String, dynamic> json) => ProductPrice(
    type: json['type'] ?? '', price: json['price'] ?? 0, currency: json['currency'] ?? 'USD',
    taxInclusive: json['tax_inclusive'], discount: json['discount'],
    purchasingPowerParity: json['purchasing_power_parity'], payWhatYouWant: json['pay_what_you_want'],
    suggestedPrice: json['suggested_price'],
  );

  Map<String, dynamic> toJson() => {
    'type': type, 'price': price, 'currency': currency,
    if (taxInclusive != null) 'tax_inclusive': taxInclusive,
    if (discount != null) 'discount': discount,
    if (purchasingPowerParity != null) 'purchasing_power_parity': purchasingPowerParity,
    if (payWhatYouWant != null) 'pay_what_you_want': payWhatYouWant,
    if (suggestedPrice != null) 'suggested_price': suggestedPrice,
  };
}
