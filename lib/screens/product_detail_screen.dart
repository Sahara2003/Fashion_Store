import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/firebase_service.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {
  int quantity = 1;

  String selectedSize = 'M';

  final List<String> sizes = [
    'S',
    'M',
    'L',
    'XL',
  ];

  Map<String, dynamic>? productData;

  bool isLoading = true;

  String? error;

  final Color gold = const Color(0xFFC8A96A);

  @override
  void initState() {
    super.initState();
    loadProduct();
  }

  Future<void> loadProduct() async {
    try {
      final doc =
          await FirebaseService.getProduct(
        widget.productId,
      );

      if (!doc.exists || doc.data() == null) {
        setState(() {
          error = "Product not found";
          isLoading = false;
        });

        return;
      }

      setState(() {
        productData =
            doc.data() as Map<String, dynamic>;

        isLoading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  void addToCart() {
    if (productData == null) return;

    final product = Product(
      id: widget.productId,
      name: productData!['name'] ?? '',
      price:
          (productData!['price'] ?? 0).toDouble(),
      imageUrl:
          productData!['imageUrl'] ?? '',
      category:
          productData!['category'] ?? '',
      description:
          productData!['description'] ?? '',
      rating:
          (productData!['rating'] ?? 0)
              .toDouble(),
      reviews:
          productData!['reviews'] ?? 0,
    );

    final cartProvider =
        Provider.of<CartProvider>(
      context,
      listen: false,
    );

    for (int i = 0; i < quantity; i++) {
      cartProvider.addToCart(product);
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          '$quantity item(s) added to cart',
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (error != null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(error!),
        ),
      );
    }

    final data = productData!;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        iconTheme:
            const IconThemeData(
          color: Colors.black,
        ),

        title: Text(
          data['name'] ?? '',
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [
            // PRODUCT IMAGE
            Container(
              width: double.infinity,
              height: 350,
              color: Colors.grey.shade100,

              child:
                  data['imageUrl']
                          .toString()
                          .startsWith(
                            'http',
                          )
                      ? Image.network(
                          data['imageUrl'],
                          fit: BoxFit.cover,

                          errorBuilder:
                              (
                                context,
                                error,
                                stackTrace,
                              ) {
                            return const Icon(
                              Icons.image,
                              size: 80,
                            );
                          },
                        )
                      : Image.asset(
                          data['imageUrl'],
                          fit: BoxFit.cover,

                          errorBuilder:
                              (
                                context,
                                error,
                                stackTrace,
                              ) {
                            return const Icon(
                              Icons.image,
                              size: 80,
                            );
                          },
                        ),
            ),

            Padding(
              padding:
                  const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  // NAME
                  Text(
                    data['name'] ?? '',

                    style:
                        const TextStyle(
                      fontSize: 24,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  // PRICE
                  Text(
                    '\$${(data['price'] ?? 0).toDouble().toStringAsFixed(2)}',

                    style: TextStyle(
                      fontSize: 24,
                      color: gold,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  // RATING
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color:
                            Colors.amber,
                      ),

                      const SizedBox(
                        width: 5,
                      ),

                      Text(
                        '${data['rating'] ?? 0}',
                      ),

                      const SizedBox(
                        width: 10,
                      ),

                      Text(
                        '(${data['reviews'] ?? 0} reviews)',
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 25,
                  ),

                  // SIZE
                  const Text(
                    "Select Size",

                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Row(
                    children:
                        sizes.map((size) {
                      final selected =
                          selectedSize ==
                              size;

                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedSize =
                                size;
                          });
                        },

                        child: Container(
                          margin:
                              const EdgeInsets.only(
                            right: 10,
                          ),

                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),

                          decoration:
                              BoxDecoration(
                            color:
                                selected
                                    ? gold
                                    : Colors
                                        .white,

                            border:
                                Border.all(
                              color:
                                  Colors.grey,
                            ),

                            borderRadius:
                                BorderRadius.circular(
                              10,
                            ),
                          ),

                          child: Text(
                            size,

                            style:
                                TextStyle(
                              color:
                                  selected
                                      ? Colors
                                          .white
                                      : Colors
                                          .black,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(
                    height: 25,
                  ),

                  // QUANTITY
                  const Text(
                    "Quantity",

                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          if (quantity >
                              1) {
                            setState(() {
                              quantity--;
                            });
                          }
                        },

                        icon: const Icon(
                          Icons.remove_circle_outline,
                        ),
                      ),

                      Text(
                        quantity.toString(),

                        style:
                            const TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },

                        icon: const Icon(
                          Icons.add_circle_outline,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 25,
                  ),

                  // DESCRIPTION
                  const Text(
                    "Description",

                    style: TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  Text(
                    data['description'] ??
                        '',
                    style:
                        const TextStyle(
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(
                    height: 35,
                  ),

                  // BUTTON
                  SizedBox(
                    width:
                        double.infinity,
                    height: 55,

                    child:
                        ElevatedButton(
                      onPressed:
                          addToCart,

                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor:
                            gold,
                      ),

                      child: const Text(
                        "ADD TO CART",

                        style: TextStyle(
                          color:
                              Colors.black,
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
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
}