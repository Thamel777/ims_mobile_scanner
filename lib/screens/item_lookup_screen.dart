import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'scanner_screen.dart';

class ItemLookupScreen extends StatefulWidget {
  final String scannedCode;

  const ItemLookupScreen({
    super.key,
    required this.scannedCode,
  });

  @override
  State<ItemLookupScreen> createState() => _ItemLookupScreenState();
}

class _ItemLookupScreenState extends State<ItemLookupScreen> {
  bool _isLoading = true;
  ItemData? _itemData;

  @override
  void initState() {
    super.initState();
    _loadItemData();
  }

  Future<void> _loadItemData() async {
    // Simulate API call or Firebase query
    await Future.delayed(const Duration(seconds: 2));

    // Mock data - In production, fetch from Firebase/API using widget.scannedCode
    setState(() {
      _itemData = ItemData(
        name: 'Hydraulic Pump A-1500',
        sku: widget.scannedCode,
        barcode: widget.scannedCode,
        category: 'Hydraulic Parts',
        currentStock: 8,
        minStock: 10,
        maxStock: 50,
        location: 'Warehouse A - Shelf 12',
        unitPrice: 245.99,
        supplier: 'Hydraulics Inc.',
        description:
            'High-performance hydraulic pump suitable for industrial applications. Features durable construction and reliable operation.',
        lastRestocked: DateTime.now().subtract(const Duration(days: 15)),
      );
      _isLoading = false;
    });
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text('Copied: $text'),
          ],
        ),
        backgroundColor: Colors.green[700],
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _scanAgain() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const ScannerScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Item Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: _scanAgain,
            tooltip: 'Scan Another',
          ),
        ],
      ),
      body: _isLoading ? _buildLoadingView() : _buildItemDetails(theme),
    );
  }

  Widget _buildLoadingView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 24),
          Text(
            'Loading item details...',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.grey[600],
                ),
          ),
          const SizedBox(height: 12),
          Text(
            'Code: ${widget.scannedCode}',
            style: TextStyle(
              color: Colors.grey[500],
              fontFamily: 'monospace',
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemDetails(ThemeData theme) {
    if (_itemData == null) {
      return _buildNotFoundView();
    }

    final stockPercentage = (_itemData!.currentStock / _itemData!.maxStock);
    final isLowStock = _itemData!.currentStock < _itemData!.minStock;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Success banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green[200]!),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green[700], size: 32),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Item Found',
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Scanned: ${widget.scannedCode}',
                        style: TextStyle(
                          color: Colors.green[600],
                          fontSize: 12,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Item name and category
          Text(
            _itemData!.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _itemData!.category,
                  style: TextStyle(
                    color: theme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Stock status card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isLowStock ? Colors.red[50] : Colors.green[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isLowStock ? Colors.red[200]! : Colors.green[200]!,
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Current Stock',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${_itemData!.currentStock} units',
                          style: TextStyle(
                            color: isLowStock
                                ? Colors.red[700]
                                : Colors.green[700],
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      isLowStock ? Icons.warning_amber : Icons.check_circle,
                      color:
                          isLowStock ? Colors.red[700] : Colors.green[700],
                      size: 48,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: stockPercentage,
                    minHeight: 8,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isLowStock ? Colors.red[700]! : Colors.green[700]!,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Min: ${_itemData!.minStock}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      'Max: ${_itemData!.maxStock}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Item details
          _buildSectionTitle('Item Information'),
          const SizedBox(height: 12),
          _buildDetailCard([
            _buildDetailRow(
              icon: Icons.numbers,
              label: 'SKU',
              value: _itemData!.sku,
              onTap: () => _copyToClipboard(_itemData!.sku),
            ),
            const Divider(height: 1),
            _buildDetailRow(
              icon: Icons.qr_code,
              label: 'Barcode',
              value: _itemData!.barcode,
              onTap: () => _copyToClipboard(_itemData!.barcode),
            ),
            const Divider(height: 1),
            _buildDetailRow(
              icon: Icons.location_on_outlined,
              label: 'Location',
              value: _itemData!.location,
            ),
            const Divider(height: 1),
            _buildDetailRow(
              icon: Icons.attach_money,
              label: 'Unit Price',
              value: '\$${_itemData!.unitPrice.toStringAsFixed(2)}',
            ),
            const Divider(height: 1),
            _buildDetailRow(
              icon: Icons.business,
              label: 'Supplier',
              value: _itemData!.supplier,
            ),
            const Divider(height: 1),
            _buildDetailRow(
              icon: Icons.calendar_today,
              label: 'Last Restocked',
              value: _formatDate(_itemData!.lastRestocked),
            ),
          ]),
          const SizedBox(height: 24),

          // Description
          _buildSectionTitle('Description'),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey[200]!),
            ),
            child: Text(
              _itemData!.description,
              style: TextStyle(
                color: Colors.grey[700],
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _scanAgain,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: const Text('Scan Another'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: BorderSide(color: theme.primaryColor),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Navigate to update stock screen
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Update stock feature coming soon'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Update Stock'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: theme.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNotFoundView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off,
              color: Colors.grey[400],
              size: 80,
            ),
            const SizedBox(height: 24),
            Text(
              'Item Not Found',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'The scanned code "${widget.scannedCode}" was not found in the inventory.',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _scanAgain,
              icon: const Icon(Icons.qr_code_scanner),
              label: const Text('Scan Another Item'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDetailCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(children: children),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, size: 20, color: Colors.grey[600]),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(
                Icons.content_copy,
                size: 16,
                color: Colors.grey[400],
              ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}

// Data model for item
class ItemData {
  final String name;
  final String sku;
  final String barcode;
  final String category;
  final int currentStock;
  final int minStock;
  final int maxStock;
  final String location;
  final double unitPrice;
  final String supplier;
  final String description;
  final DateTime lastRestocked;

  ItemData({
    required this.name,
    required this.sku,
    required this.barcode,
    required this.category,
    required this.currentStock,
    required this.minStock,
    required this.maxStock,
    required this.location,
    required this.unitPrice,
    required this.supplier,
    required this.description,
    required this.lastRestocked,
  });

  // Factory constructor for Firebase/API
  factory ItemData.fromJson(Map<String, dynamic> json) {
    return ItemData(
      name: json['name'] as String,
      sku: json['sku'] as String,
      barcode: json['barcode'] as String,
      category: json['category'] as String,
      currentStock: json['currentStock'] as int,
      minStock: json['minStock'] as int,
      maxStock: json['maxStock'] as int,
      location: json['location'] as String,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      supplier: json['supplier'] as String,
      description: json['description'] as String,
      lastRestocked: DateTime.parse(json['lastRestocked'] as String),
    );
  }
}
