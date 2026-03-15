class LicenseKey {
  final String id;
  final String? key;
  final String? status;
  final int? activationsLimit;
  final int? activations;
  final String? customerId;
  final String? productId;
  final String? expiresAt;
  final String? createdAt;

  LicenseKey({required this.id, this.key, this.status, this.activationsLimit, this.activations, this.customerId, this.productId, this.expiresAt, this.createdAt});

  factory LicenseKey.fromJson(Map<String, dynamic> json) => LicenseKey(
    id: json['id'] ?? '', key: json['key'], status: json['status'],
    activationsLimit: json['activations_limit'], activations: json['activations'],
    customerId: json['customer_id'], productId: json['product_id'],
    expiresAt: json['expires_at'], createdAt: json['created_at'],
  );
}

class LicenseKeyInstance {
  final String id;
  final String? licenseKeyId;
  final String? name;
  final String? createdAt;

  LicenseKeyInstance({required this.id, this.licenseKeyId, this.name, this.createdAt});

  factory LicenseKeyInstance.fromJson(Map<String, dynamic> json) => LicenseKeyInstance(
    id: json['id'] ?? '', licenseKeyId: json['license_key_id'], name: json['name'], createdAt: json['created_at'],
  );
}

class LicenseActivateResponse {
  final String? key;
  final String? instanceId;
  LicenseActivateResponse({this.key, this.instanceId});
  factory LicenseActivateResponse.fromJson(Map<String, dynamic> json) => LicenseActivateResponse(key: json['key'], instanceId: json['instance_id']);
}

class LicenseValidateResponse {
  final bool valid;
  final String? status;
  LicenseValidateResponse({required this.valid, this.status});
  factory LicenseValidateResponse.fromJson(Map<String, dynamic> json) => LicenseValidateResponse(valid: json['valid'] ?? false, status: json['status']);
}
