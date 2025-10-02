import 'package:flutter/material.dart';

void main() {
  runApp(const PharmacyApp());
}

class PharmacyApp extends StatelessWidget {
  const PharmacyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Prakriti Medical Hall",
      theme: ThemeData(
        primaryColor: const Color(0xFF00B4D8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00B4D8),
        ),
      ),
      home: const PharmacyHome(),
    );
  }
}

class PharmacyHome extends StatefulWidget {
  const PharmacyHome({super.key});

  @override
  State<PharmacyHome> createState() => _PharmacyHomeState();
}

class _PharmacyHomeState extends State<PharmacyHome> {
  int cartCount = 0;
  String selectedCategory = 'All Products';

  final List<Map<String, dynamic>> categories = [
    {'name': 'All Products', 'icon': Icons.medication, 'color': Colors.blue},
    {'name': 'Pain Relief', 'icon': Icons.healing, 'color': Colors.red},
    {'name': 'Vitamins', 'icon': Icons.vaccines, 'color': Colors.orange},
    {'name': 'Cold & Flu', 'icon': Icons.air, 'color': Colors.teal},
    {'name': 'Diabetes', 'icon': Icons.water_drop, 'color': Colors.purple},
    {'name': 'Heart Care', 'icon': Icons.favorite, 'color': Colors.pink},
    {'name': 'Digestion', 'icon': Icons.food_bank, 'color': Colors.green},
    {'name': 'First Aid', 'icon': Icons.medical_services, 'color': Colors.red.shade700},
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Paracetamol 500mg',
      'category': 'Pain Relief',
      'price': 45,
      'mrp': 60,
      'type': 'Tablets',
      'quantity': '10 tablets',
      'prescription': false,
      'discount': 25,
    },
    {
      'name': 'Ibuprofen 400mg',
      'category': 'Pain Relief',
      'price': 85,
      'mrp': 110,
      'type': 'Tablets',
      'quantity': '15 tablets',
      'prescription': false,
      'discount': 23,
    },
    {
      'name': 'Vitamin D3 60K',
      'category': 'Vitamins',
      'price': 125,
      'mrp': 150,
      'type': 'Capsules',
      'quantity': '4 capsules',
      'prescription': false,
      'discount': 17,
    },
    {
      'name': 'Multivitamin Complex',
      'category': 'Vitamins',
      'price': 295,
      'mrp': 350,
      'type': 'Tablets',
      'quantity': '30 tablets',
      'prescription': false,
      'discount': 16,
    },
    {
      'name': 'Cetirizine 10mg',
      'category': 'Cold & Flu',
      'price': 35,
      'mrp': 50,
      'type': 'Tablets',
      'quantity': '10 tablets',
      'prescription': false,
      'discount': 30,
    },
    {
      'name': 'Cough Syrup',
      'category': 'Cold & Flu',
      'price': 95,
      'mrp': 120,
      'type': 'Syrup',
      'quantity': '100ml',
      'prescription': false,
      'discount': 21,
    },
    {
      'name': 'Metformin 500mg',
      'category': 'Diabetes',
      'price': 145,
      'mrp': 180,
      'type': 'Tablets',
      'quantity': '30 tablets',
      'prescription': true,
      'discount': 19,
    },
    {
      'name': 'Glucometer Strips',
      'category': 'Diabetes',
      'price': 425,
      'mrp': 500,
      'type': 'Strips',
      'quantity': '50 strips',
      'prescription': false,
      'discount': 15,
    },
    {
      'name': 'Aspirin 75mg',
      'category': 'Heart Care',
      'price': 55,
      'mrp': 75,
      'type': 'Tablets',
      'quantity': '14 tablets',
      'prescription': true,
      'discount': 27,
    },
    {
      'name': 'Omega-3 Fish Oil',
      'category': 'Heart Care',
      'price': 395,
      'mrp': 475,
      'type': 'Capsules',
      'quantity': '60 capsules',
      'prescription': false,
      'discount': 17,
    },
    {
      'name': 'Antacid Suspension',
      'category': 'Digestion',
      'price': 75,
      'mrp': 95,
      'type': 'Suspension',
      'quantity': '200ml',
      'prescription': false,
      'discount': 21,
    },
    {
      'name': 'Probiotic Capsules',
      'category': 'Digestion',
      'price': 285,
      'mrp': 340,
      'type': 'Capsules',
      'quantity': '30 capsules',
      'prescription': false,
      'discount': 16,
    },
    {
      'name': 'Bandage Roll',
      'category': 'First Aid',
      'price': 45,
      'mrp': 60,
      'type': 'Roll',
      'quantity': '5m',
      'prescription': false,
      'discount': 25,
    },
    {
      'name': 'Antiseptic Cream',
      'category': 'First Aid',
      'price': 85,
      'mrp': 105,
      'type': 'Cream',
      'quantity': '30g',
      'prescription': false,
      'discount': 19,
    },
  ];

  List<Map<String, dynamic>> get filteredProducts {
    if (selectedCategory == 'All Products') {
      return products;
    }
    return products.where((p) => p['category'] == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          final isTablet = constraints.maxWidth >= 600 && constraints.maxWidth < 1024;
          
          return Column(
            children: [
              _buildHeader(context, isMobile, isTablet),
              _buildCategories(isMobile),
              Expanded(
                child: _buildProductGrid(isMobile, isTablet),
              ),
            ],
          );
        },
      ),
      // Mobile Bottom Navigation
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              selectedItemColor: const Color(0xFF00B4D8),
              unselectedItemColor: Colors.grey,
              currentIndex: 0,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.category),
                  label: 'Categories',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.upload_file),
                  label: 'Upload Rx',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'Account',
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile, bool isTablet) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFF00B4D8), const Color(0xFF0077B6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
      child: Column(
        children: [
          // Top Row
          Row(
            children: [
              if (isMobile)
                IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white),
                  onPressed: () {},
                )
              else
                const Icon(Icons.local_pharmacy, color: Colors.white, size: 32),
              SizedBox(width: isMobile ? 8 : 12),
              Expanded(
                child: Text(
                  isMobile ? "Prakriti Medical Hall" : "Prakriti Medical Hall",
                  style: TextStyle(
                    fontSize: isMobile ? 18 : 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              if (!isMobile) ...[
                ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade600,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                        horizontal: isTablet ? 12 : 16, 
                        vertical: isTablet ? 10 : 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  icon: Icon(Icons.upload_file, size: isTablet ? 16 : 18),
                  label: Text(
                    isTablet ? "Upload Rx" : "Upload Prescription",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.person_outline,
                      color: Colors.white, size: 20),
                  label: const Text(
                    "Sign In",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
              const SizedBox(width: 8),
              Stack(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart,
                        color: Colors.white, size: 28),
                  ),
                  if (cartCount > 0)
                    Positioned(
                      right: 4,
                      top: 4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 18,
                          minHeight: 18,
                        ),
                        child: Text(
                          '$cartCount',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
          SizedBox(height: isMobile ? 12 : 16),
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: isMobile 
                    ? "Search medicines..." 
                    : "Search for medicines, health products...",
                hintStyle: TextStyle(fontSize: isMobile ? 14 : 16),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF00B4D8)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 16 : 20, 
                    vertical: isMobile ? 12 : 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories(bool isMobile) {
    return Container(
      height: isMobile ? 90 : 100,
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 1),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 12 : 16, 
            vertical: isMobile ? 8 : 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedCategory == cat['name'];
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = cat['name'];
              });
            },
            child: Container(
              width: isMobile ? 90 : 120,
              margin: EdgeInsets.only(right: isMobile ? 8 : 12),
              decoration: BoxDecoration(
                color: isSelected
                    ? cat['color'].withOpacity(0.15)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? cat['color'] : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    cat['icon'],
                    color: isSelected ? cat['color'] : Colors.grey.shade600,
                    size: isMobile ? 24 : 32,
                  ),
                  SizedBox(height: isMobile ? 4 : 8),
                  Text(
                    cat['name'],
                    style: TextStyle(
                      fontSize: isMobile ? 10 : 11,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.w500,
                      color: isSelected ? cat['color'] : Colors.grey.shade700,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductGrid(bool isMobile, bool isTablet) {
    int crossAxisCount = 4;
    if (isMobile) {
      crossAxisCount = 2;
    } else if (isTablet) {
      crossAxisCount = 3;
    }

    return Padding(
      padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            selectedCategory,
            style: TextStyle(
              fontSize: isMobile ? 18 : 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '${filteredProducts.length} products available',
            style: TextStyle(
              fontSize: isMobile ? 12 : 14,
              color: Colors.grey.shade600,
            ),
          ),
          SizedBox(height: isMobile ? 12 : 16),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                childAspectRatio: isMobile ? 0.65 : 0.7,
                crossAxisSpacing: isMobile ? 12 : 16,
                mainAxisSpacing: isMobile ? 12 : 16,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return MedicineCard(
                  product: product,
                  isMobile: isMobile,
                  onAddToCart: () {
                    setState(() {
                      cartCount++;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${product['name']} added to cart!'),
                        duration: const Duration(seconds: 1),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MedicineCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final bool isMobile;
  final VoidCallback onAddToCart;

  const MedicineCard({
    super.key,
    required this.product,
    required this.isMobile,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image & Badge
          Stack(
            children: [
              Container(
                height: isMobile ? 100 : 140,
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Center(
                  child: Icon(Icons.medication,
                      size: isMobile ? 40 : 60, color: Colors.blue.shade300),
                ),
              ),
              if (product['discount'] > 0)
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 6 : 8, 
                        vertical: isMobile ? 3 : 4),
                    decoration: BoxDecoration(
                      color: Colors.green.shade500,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${product['discount']}% OFF',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isMobile ? 9 : 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              if (product['prescription'])
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    padding: EdgeInsets.all(isMobile ? 4 : 6),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.description,
                        size: isMobile ? 12 : 16, color: Colors.red.shade700),
                  ),
                ),
            ],
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.all(isMobile ? 8 : 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    style: TextStyle(
                      fontSize: isMobile ? 12 : 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: isMobile ? 3 : 4),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 6 : 8, 
                        vertical: isMobile ? 2 : 3),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${product['type']} • ${product['quantity']}',
                      style: TextStyle(
                        fontSize: isMobile ? 9 : 11,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Text(
                        '₹${product['price']}',
                        style: TextStyle(
                          fontSize: isMobile ? 14 : 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF00B4D8),
                        ),
                      ),
                      SizedBox(width: isMobile ? 4 : 6),
                      Text(
                        '₹${product['mrp']}',
                        style: TextStyle(
                          fontSize: isMobile ? 10 : 12,
                          color: Colors.grey.shade500,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: isMobile ? 6 : 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: onAddToCart,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00B4D8),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: isMobile ? 8 : 10),
                      ),
                      child: Text(
                        'ADD TO CART',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: isMobile ? 10 : 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}