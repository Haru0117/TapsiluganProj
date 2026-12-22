class OrderLineItem {
  final String mealId;
  final String mealName;
  final double unitPrice;
  final double unitCost;
  final int quantity;

  const OrderLineItem({
    required this.mealId,
    required this.mealName,
    required this.unitPrice,
    required this.unitCost,
    required this.quantity,
  });

  double get lineTotal => unitPrice * quantity;
  double get lineCost => unitCost * quantity;

  OrderLineItem copyWith({
    String? mealId,
    String? mealName,
    double? unitPrice,
    double? unitCost,
    int? quantity,
  }) {
    return OrderLineItem(
      mealId: mealId ?? this.mealId,
      mealName: mealName ?? this.mealName,
      unitPrice: unitPrice ?? this.unitPrice,
      unitCost: unitCost ?? this.unitCost,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() => {
        'mealId': mealId,
        'mealName': mealName,
        'unitPrice': unitPrice,
        'unitCost': unitCost,
        'quantity': quantity,
      };

  factory OrderLineItem.fromJson(Map<String, dynamic> json) {
    return OrderLineItem(
      mealId: json['mealId'] as String,
      mealName: json['mealName'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      unitCost: (json['unitCost'] as num).toDouble(),
      quantity: (json['quantity'] as num).toInt(),
    );
  }
}

class CompletedOrder {
  final String id;
  final DateTime createdAt;
  final List<OrderLineItem> items;
  final double totalAmount;
  final double totalCost;
  final double? amountReceived;
  final double? changeGiven;

  const CompletedOrder({
    required this.id,
    required this.createdAt,
    required this.items,
    required this.totalAmount,
    required this.totalCost,
    this.amountReceived,
    this.changeGiven,
  });

  int get totalItemCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get profit => totalAmount - totalCost;

  Map<String, dynamic> toJson() => {
        'id': id,
        'createdAt': createdAt.toIso8601String(),
        'items': items.map((e) => e.toJson()).toList(),
        'totalAmount': totalAmount,
        'totalCost': totalCost,
        'amountReceived': amountReceived,
        'changeGiven': changeGiven,
      };

  factory CompletedOrder.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'] as List<dynamic>? ?? const [];
    return CompletedOrder(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      items: rawItems
          .map((e) => OrderLineItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      totalCost: (json['totalCost'] as num).toDouble(),
      amountReceived: (json['amountReceived'] as num?)?.toDouble(),
      changeGiven: (json['changeGiven'] as num?)?.toDouble(),
    );
  }
}
