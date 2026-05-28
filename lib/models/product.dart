class Product {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final String category;
  final String description;
  final double rating;
  final int reviews;
  

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.description,
    required this.rating,
    required this.reviews,
  });

  static List<Product> getMockProducts() {
    return [
      // ========== WOMEN PRODUCTS (4 products) ==========
      Product(
        id: 'w1',
        name: 'Elegant Summer Dress',
        price: 49.99,
        imageUrl: 'assets/images/products/dress.jpg',
        category: 'Women',
        description: 'Beautiful floral summer dress perfect for beach parties.',
        rating: 4.8,
        reviews: 234,
      ),
      Product(
        id: 'w2',
        name: 'Designer Handbag',
        price: 89.99,
        imageUrl: 'assets/images/products/handbag.jpg',
        category: 'Women',
        description: 'Stylish leather handbag with multiple compartments.',
        rating: 4.9,
        reviews: 456,
      ),
      Product(
        id: 'w3',
        name: 'Traditional Silk Saree',
        price: 149.99,
        imageUrl: 'assets/images/products/saree.jpg',
        category: 'Women',
        description: 'Beautiful silk saree with elegant border design.',
        rating: 4.9,
        reviews: 189,
      ),
      Product(
        id: 'w4',
        name: 'Women Blazer',
        price: 129.99,
        imageUrl: 'assets/images/products/blazer.jpg',
        category: 'Women',
        description: 'Elegant women blazer for office wear.',
        rating: 4.7,
        reviews: 156,
      ),
      
      // ========== MEN PRODUCTS (4 products) ==========
      Product(
        id: 'm1',
        name: 'Casual Men Shirt',
        price: 39.99,
        imageUrl: 'assets/images/products/shirt.jpg',
        category: 'Men',
        description: 'Comfortable cotton shirt for everyday wear.',
        rating: 4.5,
        reviews: 189,
      ),
      Product(
        id: 'm2',
        name: 'Winter Jacket',
        price: 129.99,
        imageUrl: 'assets/images/products/jacket.jpg',
        category: 'Men',
        description: 'Warm winter jacket with fleece lining.',
        rating: 4.6,
        reviews: 178,
      ),
      Product(
        id: 'm3',
        name: 'Men Jeans',
        price: 59.99,
        imageUrl: 'assets/images/products/menjeans.jpg',
        category: 'Men',
        description: 'Comfortable slim fit jeans.',
        rating: 4.5,
        reviews: 234,
      ),
      Product(
        id: 'm4',
        name: 'Men T-Shirt',
        price: 29.99,
        imageUrl: 'assets/images/products/tshirt.jpg',
        category: 'Men',
        description: 'Premium cotton round neck t-shirt.',
        rating: 4.4,
        reviews: 567,
      ),
      
      // ========== ACCESSORIES PRODUCTS (4 products) ==========
      Product(
        id: 'a1',
        name: 'Luxury Watch',
        price: 199.99,
        imageUrl: 'assets/images/products/watch.jpg',
        category: 'Accessories',
        description: 'Elegant luxury watch with leather strap.',
        rating: 4.9,
        reviews: 567,
      ),
      Product(
        id: 'a2',
        name: 'Leather Belt',
        price: 34.99,
        imageUrl: 'assets/images/products/belt.jpg',
        category: 'Accessories',
        description: 'Genuine leather belt with metal buckle.',
        rating: 4.5,
        reviews: 145,
      ),
      Product(
        id: 'a3',
        name: 'Gold Necklace',
        price: 149.99,
        imageUrl: 'assets/images/products/necklace.jpg',
        category: 'Accessories',
        description: 'Beautiful gold-plated necklace with pendant.',
        rating: 4.8,
        reviews: 234,
      ),
      Product(
        id: 'a4',
        name: 'Designer Sunglasses',
        price: 79.99,
        imageUrl: 'assets/images/products/sunglasses.jpg',
        category: 'Accessories',
        description: 'UV protection sunglasses with stylish frame.',
        rating: 4.7,
        reviews: 189,
      ),
      
      // ========== FOOTWEAR PRODUCTS (4 products) ==========
      Product(
        id: 'f1',
        name: 'Sports Shoes',
        price: 79.99,
        imageUrl: 'assets/images/products/sportsshoes.jpg',
        category: 'Footwear',
        description: 'Comfortable running shoes with excellent cushioning.',
        rating: 4.7,
        reviews: 321,
      ),
      Product(
        id: 'f2',
        name: 'Casual Sneakers',
        price: 59.99,
        imageUrl: 'assets/images/products/sneakers.jpg',
        category: 'Footwear',
        description: 'Comfortable casual sneakers for daily wear.',
        rating: 4.6,
        reviews: 289,
      ),
      Product(
        id: 'f3',
        name: 'Men Formal Shoes',
        price: 99.99,
        imageUrl: 'assets/images/products/menshoes.jpg',
        category: 'Footwear',
        description: 'Elegant formal shoes for business and events.',
        rating: 4.7,
        reviews: 198,
      ),
      Product(
        id: 'f4',
        name: 'Women Boots',
        price: 89.99,
        imageUrl: 'assets/images/products/boots.jpg',
        category: 'Footwear',
        description: 'Stylish women boots for winter.',
        rating: 4.7,
        reviews: 234,
      ),
    ];
  }
}