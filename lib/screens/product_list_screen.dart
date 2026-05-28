import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/firebase_service.dart';

class ProductListScreen extends StatelessWidget {

  final String? categoryFilter;

  const ProductListScreen({
    super.key,
    this.categoryFilter,
  });

  @override
  Widget build(BuildContext context) {

    Stream<QuerySnapshot> productsStream;

    if (categoryFilter != null) {
      productsStream =
          FirebaseService.getProductsByCategory(
        categoryFilter!,
      );
    } else {
      productsStream =
          FirebaseService.getProducts();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: productsStream,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {

            return Center(
              child: Text(
                snapshot.error.toString(),
              ),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {

            return const Center(
              child: Text("No Products Found"),
            );
          }

          final products =
              snapshot.data!.docs;

          return ListView.builder(
            itemCount: products.length,

            itemBuilder: (context, index) {

              final product =
                  products[index];

              final data =
                  product.data()
                      as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  leading: data["image"] != null
                      ? Image.network(
                          data["image"],
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.image),

                  title: Text(
                    data["name"] ?? "",
                  ),

                  subtitle: Text(
                    "\$${data["price"] ?? ""}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}