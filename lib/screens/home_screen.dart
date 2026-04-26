import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';
import 'product_detail_screen.dart';  
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  
  final List<Widget> _screens = [
    HomeContent(),
    CartScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFC8A96A),
        unselectedItemColor: const Color(0xFF777777),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  @override
  _HomeContentState createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent> {
  List<Product> allProducts = [];
  List<Product> filteredProducts = [];
  String selectedCategory = 'All';
  String _searchQuery = '';
  
  final TextEditingController _searchController = TextEditingController();
  
  final List<String> categories = ['All', 'Women', 'Men', 'Accessories', 'Footwear'];

  final Color softBeige = const Color(0xFFF5F1EB);
  final Color white = const Color(0xFFFFFFFF);
  final Color lightGray = const Color(0xFFEAEAEA);
  final Color black = const Color(0xFF0F0F0F);
  final Color darkGray = const Color(0xFF2E2E2E);
  final Color gray = const Color(0xFF777777);
  final Color gold = const Color(0xFFC8A96A);
  final Color darkGold = const Color(0xFFB8860B);
  final Color borderGray = const Color(0xFFCCCCCC);

  @override
  void initState() {
    super.initState();
    allProducts = Product.getMockProducts();
    filteredProducts = allProducts;
  }

  void filterByCategory(String category) {
    setState(() {
      selectedCategory = category;
      if (category == 'All') {
        filteredProducts = allProducts;
      } else {
        filteredProducts = allProducts.where((product) => product.category == category).toList();
      }
    });
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Women': return Icons.female;
      case 'Men': return Icons.male;
      case 'Accessories': return Icons.watch;
      case 'Footwear': return Icons.shopping_bag;
      default: return Icons.dashboard;
    }
  }
  
  String _getCategoryImagePath(String category) {
    switch (category) {
      case 'Women': return 'assets/images/categories/women.jpg';
      case 'Men': return 'assets/images/categories/men.jpg';
      case 'Accessories': return 'assets/images/categories/accessories.jpg';
      case 'Footwear': return 'assets/images/categories/footwear.jpg';
      default: return 'assets/images/categories/women.jpg';
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Product> featuredProducts = allProducts.take(4).toList();
    
    bool isCategorySelected = selectedCategory != 'All';
    bool isSearching = _searchQuery.isNotEmpty;
    List<Product> searchResults = isSearching ? filteredProducts : [];
    List<Product> categoryProducts = isCategorySelected ? filteredProducts : [];

    return Container(
      color: softBeige,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              margin: const EdgeInsets.only(top: 20, bottom: 15),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.white.withOpacity(0.95),
                      softBeige,
                      Colors.white.withOpacity(0.95),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(color: gold.withOpacity(0.2), blurRadius: 20, spreadRadius: 3, offset: Offset(-15, 0)),
                    BoxShadow(color: gold.withOpacity(0.2), blurRadius: 20, spreadRadius: 3, offset: Offset(15, 0)),
                    BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15, spreadRadius: 2, offset: Offset(0, 8)),
                    BoxShadow(color: gold.withOpacity(0.08), blurRadius: 10, spreadRadius: 1, offset: Offset(0, -3)),
                  ],
                  border: Border.all(color: gold.withOpacity(0.2), width: 0.5),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(child: Container(height: 1.5, decoration: BoxDecoration(gradient: LinearGradient(colors: [gold, darkGold, gold.withOpacity(0.3)], begin: Alignment.centerRight, end: Alignment.centerLeft), borderRadius: BorderRadius.horizontal(left: Radius.circular(2))))),
                        Container(margin: EdgeInsets.symmetric(horizontal: 6), child: Icon(Icons.star, size: 12, color: gold)),
                        Expanded(child: Container(height: 1.5, decoration: BoxDecoration(gradient: LinearGradient(colors: [gold.withOpacity(0.3), darkGold, gold], begin: Alignment.centerLeft, end: Alignment.centerRight), borderRadius: BorderRadius.horizontal(right: Radius.circular(2))))),
                      ],
                    ),
                    const SizedBox(height: 15),
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(colors: [darkGold, gold, const Color(0xFFFFD700), darkGold], begin: Alignment.topLeft, end: Alignment.bottomRight).createShader(bounds),
                      child: Text('TREND', textAlign: TextAlign.center, style: TextStyle(fontSize: 38, fontWeight: FontWeight.w900, letterSpacing: 8, color: darkGold, shadows: [Shadow(blurRadius: 15, color: Colors.black.withOpacity(0.3), offset: Offset(2, 2)), Shadow(blurRadius: 10, color: gold.withOpacity(0.5), offset: Offset(0, 0))])),
                    ),
                    const SizedBox(height: 6),
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(colors: [darkGold, gold, darkGold], begin: Alignment.topLeft, end: Alignment.bottomRight).createShader(bounds),
                      child: Text('L A B', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: 12, color: darkGold, shadows: [Shadow(blurRadius: 8, color: Colors.black.withOpacity(0.2), offset: Offset(1, 1))])),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: Container(height: 1.5, decoration: BoxDecoration(gradient: LinearGradient(colors: [gold, darkGold, gold.withOpacity(0.3)], begin: Alignment.centerRight, end: Alignment.centerLeft), borderRadius: BorderRadius.horizontal(left: Radius.circular(2))))),
                        Container(margin: EdgeInsets.symmetric(horizontal: 6), child: Icon(Icons.star, size: 12, color: gold)),
                        Expanded(child: Container(height: 1.5, decoration: BoxDecoration(gradient: LinearGradient(colors: [gold.withOpacity(0.3), darkGold, gold], begin: Alignment.centerLeft, end: Alignment.centerRight), borderRadius: BorderRadius.horizontal(right: Radius.circular(2))))),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                      decoration: BoxDecoration(gradient: LinearGradient(colors: [gold.withOpacity(0.15), gold.withOpacity(0.08)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(25), border: Border.all(color: gold.withOpacity(0.4), width: 0.6), boxShadow: [BoxShadow(color: gold.withOpacity(0.2), blurRadius: 6, spreadRadius: 1, offset: Offset(0, 2))]),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.star, size: 10, color: gold), SizedBox(width: 6), Text('PREMIUM COLLECTION', style: TextStyle(fontSize: 8, fontWeight: FontWeight.w600, letterSpacing: 2, color: gold)), SizedBox(width: 6), Icon(Icons.star, size: 10, color: gold)]),
                    ),
                  ],
                ),
              ),
            ),
            
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(color: white, borderRadius: BorderRadius.circular(30), boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.15), blurRadius: 10, offset: Offset(0, 4))]),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search products...',
                    hintStyle: TextStyle(color: Colors.grey.shade500),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: gold),
                    suffixIcon: _searchQuery.isNotEmpty ? IconButton(icon: Icon(Icons.clear, color: Colors.grey), onPressed: () { setState(() { _searchController.clear(); _searchQuery = ''; filteredProducts = allProducts; }); }) : null,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _searchQuery = value;
                      if (value.isEmpty) {
                        filteredProducts = allProducts;
                      } else {
                        filteredProducts = allProducts.where((product) => product.name.toLowerCase().contains(value.toLowerCase())).toList();
                      }
                    });
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Search Results Grid
            if (isSearching) ...[
              if (searchResults.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [Icon(Icons.search, size: 20, color: gold), SizedBox(width: 8), Text('Search Results', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: black)), SizedBox(width: 8), Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(20)), child: Text('${searchResults.length}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: black)))]),
                      Container(width: 40, height: 3, color: gold, margin: const EdgeInsets.only(top: 5)),
                    ],
                  ),
                ),
                const SizedBox(height: 15),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 320, // Increased for bigger image
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: searchResults.length,
                  itemBuilder: (context, index) => _buildProductCard(searchResults[index]),
                ),
                const SizedBox(height: 20),
                Divider(color: lightGray, thickness: 1),
              ] else ...[
                Padding(padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30), child: Center(child: Column(children: [Icon(Icons.search_off, size: 60, color: Colors.grey.shade400), SizedBox(height: 10), Text('No products found', style: TextStyle(fontSize: 16, color: Colors.grey.shade500))]))),
              ],
            ],
            
            // Categories Section
            if (!isSearching) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Categories', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: black)), Container(width: 40, height: 3, color: gold, margin: const EdgeInsets.only(top: 5))]),
              ),
              const SizedBox(height: 15),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final isSelected = selectedCategory == category;
                    return GestureDetector(
                      onTap: () => filterByCategory(category),
                      child: Container(
                        width: 80,
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(color: isSelected ? Colors.grey.shade200 : white, borderRadius: BorderRadius.circular(12), border: Border.all(color: isSelected ? Colors.grey.shade300 : borderGray, width: 1), boxShadow: isSelected ? [BoxShadow(color: Colors.grey.withOpacity(0.3), blurRadius: 8, offset: Offset(0, 4))] : []),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          ClipOval(child: category == 'All' ? Icon(_getCategoryIcon(category), size: 35, color: isSelected ? Colors.grey.shade700 : gold) : Image.asset(_getCategoryImagePath(category), width: 70, height: 70, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Icon(_getCategoryIcon(category), size: 35, color: isSelected ? Colors.grey.shade700 : gold))),
                          const SizedBox(height: 8),
                          Text(category, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: isSelected ? Colors.grey.shade700 : darkGray)),
                        ]),
                      ),
                    );
                  },
                ),
              ),
            ],
            
            // Category Products Grid
            if (!isSearching && isCategorySelected && categoryProducts.isNotEmpty) ...[
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('$selectedCategory Products', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: black)), Container(width: 40, height: 3, color: gold, margin: const EdgeInsets.only(top: 5))]),
              ),
              const SizedBox(height: 15),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 320,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: categoryProducts.length,
                itemBuilder: (context, index) => _buildProductCard(categoryProducts[index]),
              ),
            ],
            
            // Featured Products Grid
            if (!isSearching) ...[
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Featured Products', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: black)), Container(width: 40, height: 3, color: gold, margin: const EdgeInsets.only(top: 5))]),
              ),
              const SizedBox(height: 15),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 320,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: featuredProducts.length,
                itemBuilder: (context, index) => _buildProductCard(featuredProducts[index]),
              ),
            ],
            
            // All Products Grid
            if (!isSearching && !isCategorySelected) ...[
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('All Products', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: black)), Container(width: 40, height: 3, color: gold, margin: const EdgeInsets.only(top: 5))]),
              ),
              const SizedBox(height: 15),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 320,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: filteredProducts.length,
                itemBuilder: (context, index) => _buildProductCard(filteredProducts[index]),
              ),
            ],
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
  
  Widget _buildProductCard(Product product) {
    return Container(
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image - MUCH BIGGER (220 height)
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailScreen(product: product),
                ),
              );
            },
            child: Container(
              width: double.infinity,
              height: 220, // Increased from 190 to 220
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                color: softBeige,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  product.imageUrl,
                  width: double.infinity,
                  height: 220, // Increased from 190 to 220
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: softBeige,
                      child: Center(
                        child: Icon(Icons.image_not_supported, size: 60, color: gray),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          // Product Details
          Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, size: 12, color: Colors.amber),
                    SizedBox(width: 3),
                    Text(
                      product.rating.toString(),
                      style: TextStyle(fontSize: 11, color: darkGray),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '(${product.reviews})',
                      style: TextStyle(fontSize: 9, color: gray),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: gold,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Provider.of<CartProvider>(context, listen: false).addToCart(product);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Added!'),
                            backgroundColor: gold,
                            duration: Duration(seconds: 1),
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [gold, gold.withOpacity(0.8)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Text(
                          'Add',
                          style: TextStyle(
                            color: black,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}