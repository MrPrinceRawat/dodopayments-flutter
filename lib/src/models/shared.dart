class BillingAddress {
  final String? city;
  final String? country;
  final String? state;
  final String? street;
  final String? zipcode;

  BillingAddress({this.city, this.country, this.state, this.street, this.zipcode});

  factory BillingAddress.fromJson(Map<String, dynamic> json) => BillingAddress(
    city: json['city'], country: json['country'], state: json['state'],
    street: json['street'], zipcode: json['zipcode']?.toString(),
  );

  Map<String, dynamic> toJson() => {
    if (city != null) 'city': city, if (country != null) 'country': country,
    if (state != null) 'state': state, if (street != null) 'street': street,
    if (zipcode != null) 'zipcode': zipcode,
  };
}

class CustomerRequest {
  final String email;
  final String? name;
  final String? customerId;
  final String? phoneNumber;

  CustomerRequest({required this.email, this.name, this.customerId, this.phoneNumber});

  Map<String, dynamic> toJson() => {
    'email': email,
    if (name != null) 'name': name,
    if (customerId != null) 'customer_id': customerId,
    if (phoneNumber != null) 'phone_number': phoneNumber,
  };
}

class CartItem {
  final String productId;
  final int quantity;
  final int? amount;

  CartItem({required this.productId, this.quantity = 1, this.amount});

  Map<String, dynamic> toJson() => {
    'product_id': productId, 'quantity': quantity,
    if (amount != null) 'amount': amount,
  };
}
