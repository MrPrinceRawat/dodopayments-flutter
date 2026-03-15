enum Currency { USD, EUR, GBP, INR, JPY, CNY, BRL, CAD, AUD, SGD, AED }

enum SubscriptionStatus { pending, active, on_hold, cancelled, failed, expired }

enum IntentStatus { pending, succeeded, failed, processing, cancelled, requires_action, requires_capture }

enum DisputeStatus { dispute_opened, dispute_expired, dispute_accepted, dispute_cancelled, dispute_challenged, dispute_won, dispute_lost }

enum DisputeStage { pre_dispute, dispute, pre_arbitration }

enum RefundStatus { succeeded, failed, pending, review }

enum PaymentRefundStatus { partial, full }

enum LicenseKeyStatus { active, expired, disabled }

enum DiscountType { percentage }

enum TimeInterval { Day, Week, Month, Year }

enum Conjunction { and, or }

enum FilterOperator { eq, neq, gt, gte, lt, lte, contains }

extension EnumFromString on String {
  T toEnum<T>(List<T> values) {
    return values.firstWhere(
      (e) => e.toString().split('.').last == this || e.toString().split('.').last == toLowerCase(),
      orElse: () => values.first,
    );
  }
}
