import 'package:flutter/material.dart';
import '../themes/vendor_theme.dart';
// Note: You would import your specific screen widgets here
// import 'screens/dashboard_screen.dart';
// import 'screens/orders_screen.dart';
// import 'screens/inventory_screen.dart';
// import 'screens/profile_screen.dart';

class VendorMainShell extends StatefulWidget {
  const VendorMainShell({super.key});

  @override
  State<VendorMainShell> createState() => _VendorMainShellState();
}

class _VendorMainShellState extends State<VendorMainShell> {
  int _selectedIndex = 0;
  bool _isStoreOpen = true;

  // Navigation logic
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Define the titles for each section
  final List<String> _titles = [
    'Business Overview',
    'Active Orders',
    'Product Catalog',
    'Store Settings'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _titles[_selectedIndex],
              style: const TextStyle(
                color: FairDropColors.deepCharcoal,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Text(
              "Organic Garden Store", // Mock Store Name
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          // Store Status Toggle
          Row(
            children: [
              Text(
                _isStoreOpen ? "OPEN" : "CLOSED",
                style: TextStyle(
                  color: _isStoreOpen ? FairDropColors.secondaryGreen : Colors.red,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Switch.adaptive(
                value: _isStoreOpen,
                activeColor: FairDropColors.secondaryGreen,
                onChanged: (value) {
                  setState(() => _isStoreOpen = value);
                  // Trigger API call to update store status here
                },
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          _PlaceholderView(icon: Icons.analytics_rounded, label: "Dashboard Content"),
          _PlaceholderView(icon: Icons.receipt_long_rounded, label: "Orders List"),
          _PlaceholderView(icon: Icons.inventory_2_rounded, label: "Inventory Management"),
          _PlaceholderView(icon: Icons.person_rounded, label: "Account & Profile"),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              activeIcon: Icon(Icons.grid_view_sharp),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              activeIcon: Icon(Icons.shopping_bag_rounded),
              label: 'Orders',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.layers_outlined),
              activeIcon: Icon(Icons.layers_rounded),
              label: 'Inventory',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.store_outlined),
              activeIcon: Icon(Icons.store_rounded),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: FairDropColors.primaryOrange,
          unselectedItemColor: Colors.grey[400],
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          elevation: 0,
        ),
      ),
    );
  }
}

// Simple placeholder widget for missing views
class _PlaceholderView extends StatelessWidget {
  final IconData icon;
  final String label;
  const _PlaceholderView({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            label,
            style: TextStyle(color: Colors.grey[500], fontSize: 16),
          ),
        ],
      ),
    );
  }
}