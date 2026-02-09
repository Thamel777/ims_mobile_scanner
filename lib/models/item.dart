class Item {
  final String id;
  final String name;
  final String sku;
  final String barcode;
  final String category;
  final int currentStock;
  final int minStock;
  final int maxStock;
  final double unitPrice;
  final String location;
  final String supplier;
  final String description;
  final DateTime lastRestocked;

  Item({
    required this.id,
    required this.name,
    required this.sku,
    required this.barcode,
    required this.category,
    required this.currentStock,
    required this.minStock,
    required this.maxStock,
    required this.unitPrice,
    required this.location,
    required this.supplier,
    required this.description,
    required this.lastRestocked,
  });

  factory Item.fromMap(String id, Map<dynamic, dynamic> data) {
    return Item(
      id: id,
      name: data['name'] as String? ?? '',
      sku: data['sku'] as String? ?? '',
      barcode: data['barcode'] as String? ?? '',
      category: data['category'] as String? ?? '',
      currentStock: (data['currentStock'] as num?)?.toInt() ?? 0,
      minStock: (data['minStock'] as num?)?.toInt() ?? 0,
      maxStock: (data['maxStock'] as num?)?.toInt() ?? 0,
      unitPrice: (data['unitPrice'] as num?)?.toDouble() ?? 0.0,
      location: data['location'] as String? ?? '',
      supplier: data['supplier'] as String? ?? '',
      description: data['description'] as String? ?? '',
      lastRestocked: data['lastRestocked'] != null
          ? DateTime.parse(data['lastRestocked'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'sku': sku,
      'barcode': barcode,
      'category': category,
      'currentStock': currentStock,
      'minStock': minStock,
      'maxStock': maxStock,
      'unitPrice': unitPrice,
      'location': location,
      'supplier': supplier,
      'description': description,
      'lastRestocked': lastRestocked.toIso8601String(),
    };
  }

  bool get isLowStock => currentStock <= minStock;

  StockUrgency get urgency {
    if (currentStock == 0) return StockUrgency.critical;
    if (currentStock <= minStock * 0.5) return StockUrgency.critical;
    if (currentStock <= minStock) return StockUrgency.medium;
    if (currentStock <= minStock * 1.5) return StockUrgency.low;
    return StockUrgency.none;
  }

  double get totalValue => currentStock * unitPrice;
}

enum StockUrgency {
  none,
  low,
  medium,
  critical,
}
