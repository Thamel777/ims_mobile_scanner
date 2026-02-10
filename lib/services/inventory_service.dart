import 'package:firebase_database/firebase_database.dart';
import '../models/item.dart';

class InventoryService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  /// Get a stream of all inventory items
  Stream<List<Item>> getInventoryStream() {
    return _database.child('inventory').limitToFirst(500).onValue.map((event) {
      final List<Item> items = [];

      if (event.snapshot.value != null) {
        final data = event.snapshot.value as Map<dynamic, dynamic>;

        data.forEach((key, value) {
          if (value is Map) {
            items.add(Item.fromMap(key as String, value));
          }
        });

        // Sort by name
        items.sort((a, b) => a.name.compareTo(b.name));
      }

      return items;
    });
  }

  /// Get a single inventory item by ID
  Future<Item?> getItem(String id) async {
    final snapshot = await _database.child('inventory/$id').get();

    if (snapshot.exists && snapshot.value != null) {
      return Item.fromMap(id, snapshot.value as Map<dynamic, dynamic>);
    }

    return null;
  }

  /// Search for an item by barcode
  Future<Item?> getItemByBarcode(String barcode) async {
    try {
      // Try indexed query first
      final snapshot = await _database
          .child('inventory')
          .orderByChild('barcode')
          .equalTo(barcode)
          .limitToFirst(1)
          .get();

      if (snapshot.exists && snapshot.value != null) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        final entry = data.entries.first;
        return Item.fromMap(
          entry.key as String,
          entry.value as Map<dynamic, dynamic>,
        );
      }

      return null;
    } catch (e) {
      // Fallback: If index not defined, fetch all and search manually
      print('Index query failed, using fallback search: $e');
      return await _getItemByBarcodeManual(barcode);
    }
  }

  /// Manual search fallback (when Firebase index is not configured)
  Future<Item?> _getItemByBarcodeManual(String barcode) async {
    final snapshot = await _database
        .child('inventory')
        .limitToFirst(1000)
        .get();

    if (snapshot.exists && snapshot.value != null) {
      final data = snapshot.value as Map<dynamic, dynamic>;

      for (var entry in data.entries) {
        if (entry.value is Map) {
          final itemData = entry.value as Map<dynamic, dynamic>;
          if (itemData['barcode'] == barcode) {
            return Item.fromMap(entry.key as String, itemData);
          }
        }
      }
    }

    return null;
  }

  /// Search for an item by SKU
  Future<Item?> getItemBySku(String sku) async {
    try {
      final snapshot = await _database
          .child('inventory')
          .orderByChild('sku')
          .equalTo(sku)
          .limitToFirst(1)
          .get();

      if (snapshot.exists && snapshot.value != null) {
        final data = snapshot.value as Map<dynamic, dynamic>;
        final entry = data.entries.first;
        return Item.fromMap(
          entry.key as String,
          entry.value as Map<dynamic, dynamic>,
        );
      }

      return null;
    } catch (e) {
      // Fallback: If index not defined, fetch all and search manually
      print('Index query failed for SKU, using fallback search: $e');
      return await _getItemBySkuManual(sku);
    }
  }

  /// Manual SKU search fallback (when Firebase index is not configured)
  Future<Item?> _getItemBySkuManual(String sku) async {
    final snapshot = await _database
        .child('inventory')
        .limitToFirst(1000)
        .get();

    if (snapshot.exists && snapshot.value != null) {
      final data = snapshot.value as Map<dynamic, dynamic>;

      for (var entry in data.entries) {
        if (entry.value is Map) {
          final itemData = entry.value as Map<dynamic, dynamic>;
          if (itemData['sku'] == sku) {
            return Item.fromMap(entry.key as String, itemData);
          }
        }
      }
    }

    return null;
  }

  /// Get low stock items
  Stream<List<Item>> getLowStockItemsStream() {
    return getInventoryStream().map((items) {
      return items.where((item) => item.isLowStock).toList();
    });
  }

  /// Update item stock quantity
  Future<void> updateStock(String itemId, int newStock) async {
    await _database.child('inventory/$itemId').update({
      'currentStock': newStock,
      'lastRestocked': DateTime.now().toIso8601String(),
    });
  }

  /// Add a new item to inventory
  Future<String> addItem(Item item) async {
    final newRef = _database.child('inventory').push();
    await newRef.set(item.toMap());
    return newRef.key!;
  }

  /// Update an existing item
  Future<void> updateItem(String itemId, Item item) async {
    try {
      print('📝 Updating item at path: inventory/$itemId');
      print('📦 Data to save: ${item.toMap()}');

      final ref = _database.child('inventory/$itemId');
      await ref.set(item.toMap());

      print('✅ Firebase update completed successfully');
    } catch (e, stackTrace) {
      print('❌ Error updating item in Firebase: $e');
      print('Stack trace: $stackTrace');
      rethrow;
    }
  }

  /// Delete an item
  Future<void> deleteItem(String itemId) async {
    await _database.child('inventory/$itemId').remove();
  }

  /// Get inventory statistics
  Future<Map<String, dynamic>> getStatistics() async {
    final snapshot = await _database.child('inventory').get();

    if (!snapshot.exists || snapshot.value == null) {
      return {'totalItems': 0, 'lowStockCount': 0, 'totalValue': 0.0};
    }

    final data = snapshot.value as Map<dynamic, dynamic>;
    final items = <Item>[];

    data.forEach((key, value) {
      if (value is Map) {
        items.add(Item.fromMap(key as String, value));
      }
    });

    final lowStockItems = items.where((item) => item.isLowStock).length;
    final totalValue = items.fold<double>(
      0.0,
      (sum, item) => sum + item.totalValue,
    );

    return {
      'totalItems': items.length,
      'lowStockCount': lowStockItems,
      'totalValue': totalValue,
    };
  }
}
