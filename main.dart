import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(CoffeeShopAdminApp());
}

class CoffeeShopAdminApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Shop Admin',
      theme: ThemeData(
        primaryColor: Color(0xFFEF7722),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          secondary: Color(0xFFEF7722).withOpacity(0.7),
        ),
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFFEF7722),
          foregroundColor: Colors.white,
        ),
      ),
      home: MainAdminScreen(),
    );
  }
}

class MainAdminScreen extends StatefulWidget {
  @override
  _MainAdminScreenState createState() => _MainAdminScreenState();
}

class _MainAdminScreenState extends State<MainAdminScreen> {
  int _selectedIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isDrawerOpen = false;

  final List<Widget> _screens = [
    DashboardScreen(),
    MenuManagementScreen(),
    RecentOrdersScreen(),
    Container(child: Center(child: Text('Reports Screen'))), // Placeholder
    Container(child: Center(child: Text('Settings Screen'))), // Placeholder
    Container(child: Center(child: Text('Help Center'))), // Placeholder
  ];

  final List<String> _screenTitles = [
    'Dashboard',
    'Menu Management',
    'Recent Orders',
    'Reports',
    'Settings',
    'Help Center'
  ];

  @override
  void initState() {
    super.initState();
    // Listen for drawer state changes after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scaffoldKey.currentState?.addListener(() {
        setState(() {
          _isDrawerOpen = _scaffoldKey.currentState?.isDrawerOpen ?? false;
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Text(_screenTitles[_selectedIndex]),
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.account_circle),
            onPressed: () {},
          ),
        ],
      ),
      drawer: _buildNavigationDrawer(),
      body: Stack(
        children: [
          // Main content
          _screens[_selectedIndex],
          
          // Blur overlay when drawer is open
          if (_isDrawerOpen)
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
              child: Container(
                color: Colors.black.withOpacity(0.3),
                child: GestureDetector(
                  onTap: () {
                    // Close drawer when tapping on blurred background
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavigationDrawer() {
    return Drawer(
      child: Container(
        color: Colors.white,
        child: Column(
          children: [
            Container(
              height: 150,
              color: Color(0xFFEF7722),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.coffee,
                        size: 35,
                        color: Color(0xFFEF7722),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Coffee Shop Admin',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildNavItem(Icons.dashboard, 'Dashboard', 0),
                  _buildNavItem(Icons.menu_book, 'Menu Management', 1),
                  _buildNavItem(Icons.receipt, 'Recent Orders', 2),
                  Divider(),
                  _buildNavItem(Icons.analytics, 'Reports', 3),
                  _buildNavItem(Icons.settings, 'Settings', 4),
                  _buildNavItem(Icons.help, 'Help Center', 5),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
              color: Colors.grey[100],
              child: Column(
                children: [
                  Text(
                    'Rainy days ahead',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '12:16 PM',
                    style: TextStyle(
                      color: Colors.grey[800],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '9/15/2025',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String title, int index) {
    return ListTile(
      leading: Icon(icon,
          color: _selectedIndex == index ? Color(0xFFEF7722) : Colors.grey[600]),
      title: Text(title,
          style: TextStyle(
              color:
                  _selectedIndex == index ? Color(0xFFEF7722) : Colors.grey[800],
              fontWeight: _selectedIndex == index ? FontWeight.bold : null)),
      onTap: () {
        setState(() {
          _selectedIndex = index;
          _isDrawerOpen = false;
        });
        Navigator.of(context).pop();
      },
    );
  }
}

extension on ScaffoldState? {
  void addListener(Null Function() param0) {}
}

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Overview',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              _buildStatCard('Total Orders', '24', Icons.shopping_cart),
              SizedBox(width: 16),
              _buildStatCard('Revenue', '₱3,450', Icons.attach_money),
            ],
          ),
          SizedBox(height: 16),
          Row(
            children: [
              _buildStatCard('Pending Orders', '5', Icons.access_time),
              SizedBox(width: 16),
              _buildStatCard('Completed', '19', Icons.check_circle),
            ],
          ),
          SizedBox(height: 24),
          Text(
            'Recent Activity',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          _buildRecentActivityItem('New order #85849', '22:35'),
          _buildRecentActivityItem('Product "Cappuccino" updated', '21:15'),
          _buildRecentActivityItem('New order #85847', '20:48'),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Color(0xFFEF7722)),
              SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecentActivityItem(String title, String time) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Color(0xFFEF7722).withOpacity(0.2),
        child: Icon(Icons.notifications, size: 20, color: Color(0xFFEF7722)),
      ),
      title: Text(title),
      subtitle: Text(time),
    );
  }
}

class MenuManagementScreen extends StatefulWidget {
  @override
  _MenuManagementScreenState createState() => _MenuManagementScreenState();
}

class _MenuManagementScreenState extends State<MenuManagementScreen> {
  List<Product> products = [
    Product(id: '1', name: 'Espresso', price: 85.0, isAvailable: true),
    Product(id: '2', name: 'Cappuccino', price: 120.0, isAvailable: true),
    Product(id: '3', name: 'Latte', price: 130.0, isAvailable: true),
    Product(id: '4', name: 'Mocha', price: 140.0, isAvailable: false),
    Product(id: '5', name: 'Americano', price: 95.0, isAvailable: true),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              SizedBox(width: 12),
              ElevatedButton.icon(
                onPressed: () {
                  _showAddProductDialog(context);
                },
                icon: Icon(Icons.add),
                label: Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFEF7722),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductItem(
                product: product,
                onToggle: () {
                  setState(() {
                    products[index].isAvailable = !products[index].isAvailable;
                  });
                },
                onEdit: () {
                  _showEditProductDialog(context, product, index);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAddProductDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add New Product'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(labelText: 'Product Name'),
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'Price'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Add product logic here
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFEF7722),
                foregroundColor: Colors.white,
              ),
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void _showEditProductDialog(BuildContext context, Product product, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit Product'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(labelText: 'Product Name'),
                  controller: TextEditingController(text: product.name),
                ),
                TextField(
                  decoration: InputDecoration(labelText: 'Price'),
                  controller:
                      TextEditingController(text: product.price.toString()),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Edit product logic here
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFEF7722),
                foregroundColor: Colors.white,
              ),
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }
}

class Product {
  final String id;
  final String name;
  final double price;
  bool isAvailable;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.isAvailable,
  });
}

class ProductItem extends StatelessWidget {
  final Product product;
  final VoidCallback onToggle;
  final VoidCallback onEdit;

  const ProductItem({
    required this.product,
    required this.onToggle,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        title: Text(product.name),
        subtitle: Text('₱${product.price.toStringAsFixed(2)}'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                product.isAvailable ? Icons.toggle_on : Icons.toggle_off,
                color: product.isAvailable ? Color(0xFFEF7722) : Colors.grey,
              ),
              onPressed: onToggle,
            ),
            IconButton(
              icon: Icon(Icons.edit, color: Colors.grey),
              onPressed: onEdit,
            ),
          ],
        ),
      ),
    );
  }
}

class RecentOrdersScreen extends StatelessWidget {
  final List<Order> orders = [
    Order(
      id: '85849',
      customer: 'A. Colon Saint',
      time: '22:35',
      total: 250.0,
      items: ['Espresso', 'Croissant'],
      status: 'Completed',
    ),
    Order(
      id: '85854',
      customer: 'A. Allyn Denque',
      time: '22:31',
      total: 380.0,
      items: ['Cappuccino', 'Blueberry Muffin'],
      status: 'Preparing',
    ),
    Order(
      id: '85847',
      customer: 'EINIE BEY MANLANDT',
      time: '21:37',
      total: 450.0,
      items: ['Latte', 'Chocolate Cake'],
      status: 'Completed',
    ),
    Order(
      id: '8586',
      customer: 'Anne Genda',
      time: '21:35',
      total: 130.0,
      items: ['Americano'],
      status: 'Completed',
    ),
    Order(
      id: '85855',
      customer: 'LAURIE BAYSA',
      time: '21:03',
      total: 520.0,
      items: ['Mocha', 'Tiramisu', 'Sandwich'],
      status: 'Pending',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'All - ${orders.length} (₱${orders.fold(0.0, (sum, order) => sum + order.total).toStringAsFixed(2)})',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              Chip(
                label: Text('Filter'),
                backgroundColor: Color(0xFFEF7722).withOpacity(0.2),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return OrderItem(order: order);
            },
          ),
        ),
      ],
    );
  }
}

class Order {
  final String id;
  final String customer;
  final String time;
  final double total;
  final List<String> items;
  final String status;

  Order({
    required this.id,
    required this.customer,
    required this.time,
    required this.total,
    required this.items,
    required this.status,
  });
}

class OrderItem extends StatelessWidget {
  final Order order;

  const OrderItem({required this.order});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (order.status) {
      case 'Completed':
        statusColor = Colors.green;
        break;
      case 'Preparing':
        statusColor = Color(0xFFEF7722);
        break;
      case 'Pending':
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        title: Text('Order #${order.id} - ${order.customer}'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(order.items.join(', ')),
            SizedBox(height: 4),
            Text(
              '₱${order.total.toStringAsFixed(2)} • ${order.time}',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        trailing: Chip(
          label: Text(
            order.status,
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: statusColor,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => OrderDetailScreen(order: order),
            ),
          );
        },
      ),
    );
  }
}

class OrderDetailScreen extends StatelessWidget {
  final Order order;

  const OrderDetailScreen({required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order #${order.id}'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Customer: ${order.customer}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Order Time: ${order.time}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 16),
            Text(
              'Items:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            ...order.items.map((item) => Padding(
              padding: EdgeInsets.only(left: 16, top: 8),
              child: Text('• $item'),
            )).toList(),
            SizedBox(height: 16),
            Text(
              'Total: ₱${order.total.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: Text('Update Status'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFEF7722),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}