# IMS Dashboard - Main Home Screen Documentation

## Overview
The main dashboard serves as the app's home base after login, providing warehouse staff and supervisors with real-time inventory insights and quick access to core features.

## Key Features

### 🎯 Implemented Features

#### 1. **Welcome Section**
- Personalized greeting with user's name (extracted from email)
- Time-based greeting (Good Morning/Afternoon/Evening)
- Current date display
- User avatar icon
- Gradient card design with professional styling

#### 2. **Live Low Stock Alerts** 🔥 (High Priority)
- **Real-time monitoring** section at the top of dashboard
- Visual urgency indicators with color coding:
  - 🔴 **Critical** (Red) - Stock critically low
  - 🟠 **Medium** (Orange) - Stock moderately low
  - 🟡 **Low** (Yellow) - Stock slightly below minimum
- Alert badge showing total count
- Each alert card displays:
  - Item name and SKU
  - Current stock vs minimum required
  - Visual urgency indicator
  - Tap to view full details
- **Empty state**: Green success card when all stock levels are normal
- **Firebase Stream Ready**: Structured for Firebase real-time updates

#### 3. **Main Action Buttons** (Large CTAs)

##### Start Scanning
- Primary blue gradient button
- Scanner icon with clear labeling
- Subtitle: "Scan items to update inventory"
- Tap to navigate to camera scanner (placeholder ready)

##### View Inventory Report
- Purple gradient button
- Inventory icon with clear labeling
- Subtitle: "Browse all items and stock levels"
- Tap to navigate to item list (placeholder ready)

#### 4. **Quick Stats Dashboard**
- Grid layout with 4 key metrics:
  - 📦 **Total Items**: 1,248
  - ⚠️ **Low Stock**: Dynamic count
  - ✅ **In Stock**: 1,184
  - 🚚 **On Order**: 61
- Color-coded icons for quick visual scanning
- Card-based design with shadows

#### 5. **Additional Features**
- Pull-to-refresh functionality
- Notifications bell icon (ready for implementation)
- Logout with confirmation dialog
- Responsive design for all screen sizes
- Professional shadows and gradients

## User Flow

```
Login Screen → Dashboard (Home)
                  │
                  ├─→ Low Stock Alert Details (Modal)
                  │     └─→ Reorder Now (Future)
                  │
                  ├─→ Start Scanning (Future)
                  │
                  ├─→ View Inventory Report (Future)
                  │
                  └─→ Logout → Login Screen
```

## Firebase Integration (Ready to Implement)

### Low Stock Alerts Stream

The dashboard is structured to easily integrate Firebase Firestore streams:

```dart
// Replace mock data with:
StreamBuilder<QuerySnapshot>(
  stream: FirebaseFirestore.instance
      .collection('inventory')
      .where('currentStock', isLessThan: 'minStock')
      .orderBy('currentStock')
      .snapshots(),
  builder: (context, snapshot) {
    if (snapshot.hasData) {
      final items = snapshot.data!.docs.map((doc) {
        return LowStockItem.fromFirestore(doc);
      }).toList();
      
      // Render alert cards
      return items.map((item) => 
        _buildLowStockAlertCard(item, theme)
      ).toList();
    }
    return CircularProgressIndicator();
  },
)
```

### Firestore Collection Structure

```json
// inventory collection
{
  "itemName": "Hydraulic Pump A-1500",
  "sku": "HYD-A1500",
  "currentStock": 3,
  "minStock": 10,
  "maxStock": 50,
  "category": "Hydraulic Parts",
  "location": "Warehouse A - Shelf 12",
  "lastUpdated": "2025-11-18T10:30:00Z",
  "supplier": "Hydraulics Inc.",
  "unitPrice": 245.99
}
```

### Auto-calculated Urgency

```dart
StockUrgency calculateUrgency(int current, int min) {
  final percentage = (current / min) * 100;
  if (percentage <= 30) return StockUrgency.critical;
  if (percentage <= 60) return StockUrgency.medium;
  return StockUrgency.low;
}
```

## Data Models

### LowStockItem
```dart
class LowStockItem {
  final String itemName;
  final int currentStock;
  final int minStock;
  final String sku;
  final StockUrgency urgency;
  
  // Factory constructor for Firebase
  factory LowStockItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return LowStockItem(
      itemName: data['itemName'],
      currentStock: data['currentStock'],
      minStock: data['minStock'],
      sku: data['sku'],
      urgency: calculateUrgency(
        data['currentStock'], 
        data['minStock']
      ),
    );
  }
}
```

### StockUrgency Enum
```dart
enum StockUrgency {
  critical,  // Red - Immediate attention needed
  medium,    // Orange - Reorder soon
  low;       // Yellow - Monitor closely
}
```

## UI Components

### Welcome Card
- **Design**: Gradient background with user info
- **Colors**: Primary blue gradient
- **Content**: 
  - Time-based greeting
  - User name (from email)
  - Current date
  - User avatar icon

### Low Stock Alert Card
- **Design**: White card with colored border
- **Tap Action**: Opens detailed modal
- **Visual Indicators**:
  - Colored icon based on urgency
  - Stock level with arrow-down icon
  - SKU and item name
  - Chevron for navigation hint

### Alert Details Modal
- **Design**: Bottom sheet modal
- **Content**:
  - Full item details
  - SKU, current stock, minimum required
  - Stock shortage calculation
  - Urgency level
  - "Reorder Now" button (CTA)

### Action Buttons
- **Design**: Large gradient cards (100px height)
- **Layout**: Icon + Title + Subtitle + Arrow
- **Gradients**:
  - Scanner: Blue gradient
  - Inventory: Purple gradient
- **Touch Feedback**: Material ripple effect

### Quick Stats Cards
- **Design**: White cards in 2x2 grid
- **Content**: Icon + Value + Label
- **Colors**: Unique color per metric

## Current Mock Data

```dart
// Example low stock items
[
  {
    "itemName": "Hydraulic Pump A-1500",
    "currentStock": 3,
    "minStock": 10,
    "sku": "HYD-A1500",
    "urgency": "critical"
  },
  {
    "itemName": "Safety Valve SV-200",
    "currentStock": 8,
    "minStock": 15,
    "sku": "SAF-SV200",
    "urgency": "low"
  },
  {
    "itemName": "Bearing Kit BK-750",
    "currentStock": 5,
    "minStock": 20,
    "sku": "BRG-BK750",
    "urgency": "medium"
  }
]
```

## Testing the Dashboard

### Test Flow
1. **Login**: Use `temp@example.com` / `Temp@123`
2. **Verify**: User name shows as "Temp" in welcome card
3. **Check Alerts**: See 3 mock low stock alerts
4. **Tap Alert**: View detailed modal with item info
5. **Tap Scanner**: See "coming soon" message
6. **Tap Inventory**: See "coming soon" message
7. **Pull Down**: Trigger refresh with feedback
8. **Tap Logout**: Confirm and return to login

### Visual Checks
- [ ] Welcome card shows correct greeting based on time
- [ ] User name displays correctly
- [ ] Alert count badge shows "3"
- [ ] Alert cards have correct color coding
- [ ] Action buttons are large and clear
- [ ] Quick stats display correctly
- [ ] All tap targets are responsive
- [ ] Logout requires confirmation

## Customization

### Change Color Theme
Edit `main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: Colors.teal, // Your color
  primary: Colors.teal,
),
```

### Modify Mock Data
Edit `home_screen.dart` line ~22:
```dart
final List<LowStockItem> _lowStockItems = [
  // Add or modify items here
];
```

### Adjust Alert Thresholds
Modify urgency calculation logic based on your business rules:
```dart
// Example: More strict thresholds
if (current <= min * 0.2) return critical;
if (current <= min * 0.5) return medium;
```

## Responsive Design

### Mobile (< 600px)
- Single column layout
- Full-width cards
- Stack all elements vertically
- Touch-optimized spacing

### Tablet (600px - 900px)
- Same layout with more padding
- Larger touch targets
- More whitespace

### Desktop (> 900px)
- Consider multi-column layout (future)
- Side navigation panel (future)

## Accessibility Features

- ✅ Semantic widget structure
- ✅ Clear icon meanings
- ✅ Sufficient color contrast (WCAG AA)
- ✅ Touch targets ≥ 48px
- ✅ Descriptive tooltips
- ✅ Clear visual hierarchy
- ✅ Screen reader friendly

## Performance Optimizations

### Implemented
- Efficient ListView for alerts
- Optimized card rendering
- Minimal rebuilds with StatefulWidget
- Proper disposal of resources

### Future Improvements
- Pagination for large alert lists
- Image caching for item photos
- Local cache for offline mode
- Background sync with Firebase

## Next Steps for Production

### 1. Firebase Setup
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Initialize Firebase
firebase init

# Add FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase for Flutter
flutterfire configure
```

### 2. Update Dependencies
```yaml
# pubspec.yaml
dependencies:
  cloud_firestore: ^5.5.0
  firebase_messaging: ^15.1.5  # For push notifications
```

### 3. Implement Real-time Alerts
Replace mock data with Firebase stream in `home_screen.dart`

### 4. Add Push Notifications
Configure Firebase Cloud Messaging for real-time alerts when items go low

### 5. Create Scanner Screen
Integrate barcode/QR scanner using `mobile_scanner` package

### 6. Build Inventory List
Create filterable, searchable inventory list screen

### 7. Add Analytics
Track user interactions with Firebase Analytics

## File Structure

```
lib/
├── main.dart
└── screens/
    ├── login_screen.dart
    ├── home_screen.dart          # ⭐ Main Dashboard
    ├── scanner_screen.dart       # TODO
    └── inventory_screen.dart     # TODO
```

## Known Limitations

- Mock data instead of Firebase (ready to integrate)
- Scanner navigation placeholder
- Inventory navigation placeholder
- Static quick stats (need Firebase aggregation)
- No offline mode yet
- No push notifications yet

## Security Considerations

- User authentication verified before access
- Logout confirmation prevents accidental logouts
- Ready for role-based access control (staff vs supervisor)
- Secure session management with Firebase Auth

## Color Palette

```dart
// Alert Urgency Colors
Critical:  #D32F2F (Red 700)
Medium:    #F57C00 (Orange 700)
Low:       #FBC02D (Yellow 700)
Success:   #388E3C (Green 700)

// Action Buttons
Scanner:   #1976D2 (Blue Primary)
Inventory: #7B1FA2 (Purple 600)

// Stats
Blue:      #2196F3
Orange:    #FF9800
Green:     #4CAF50
Purple:    #9C27B0
```

## Support Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Firestore Streams](https://firebase.google.com/docs/firestore/query-data/listen)
- [Material Design 3](https://m3.material.io)
- [FlutterFire Documentation](https://firebase.flutter.dev)

---

**Version**: 1.0.0  
**Last Updated**: November 18, 2025  
**Status**: ✅ Ready for Firebase Integration
