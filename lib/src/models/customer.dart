class Customer {
  final String customerId;
  final String? email;
  final String? name;
  final String? phoneNumber;
  final String? businessId;
  final String? createdAt;

  Customer({required this.customerId, this.email, this.name, this.phoneNumber, this.businessId, this.createdAt});

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
    customerId: json['customer_id'] ?? '', email: json['email'], name: json['name'],
    phoneNumber: json['phone_number'], businessId: json['business_id'], createdAt: json['created_at'],
  );
}

class CustomerPortalSession {
  final String? url;
  CustomerPortalSession({this.url});
  factory CustomerPortalSession.fromJson(Map<String, dynamic> json) => CustomerPortalSession(url: json['url'] ?? json['link']);
}

class Wallet {
  final String? id;
  final String? currency;
  final int? balance;

  Wallet({this.id, this.currency, this.balance});
  factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(id: json['id'], currency: json['currency'], balance: json['balance']);
}

class WalletLedgerEntry {
  final String? id;
  final int? amount;
  final String? type;
  final String? createdAt;

  WalletLedgerEntry({this.id, this.amount, this.type, this.createdAt});
  factory WalletLedgerEntry.fromJson(Map<String, dynamic> json) => WalletLedgerEntry(
    id: json['id'], amount: json['amount'], type: json['type'], createdAt: json['created_at'],
  );
}
