class Page<T> {
  final List<T> items;
  final bool hasMore;

  Page({required this.items, this.hasMore = false});

  factory Page.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final items = (json['items'] as List?)?.map((e) => fromJson(e as Map<String, dynamic>)).toList() ?? [];
    return Page(items: items, hasMore: items.isNotEmpty);
  }
}
