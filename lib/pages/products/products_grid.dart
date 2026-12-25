import 'package:flutter/material.dart';
import 'package:provider_shop_app_modul_9/models/product_model.dart';

import '../../widgets/products/products_card.dart';

class ProductsGrid extends StatelessWidget {
  final List<Product>products;
  const ProductsGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
        childAspectRatio: 3 / 5,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) =>ProductsCard(product: products[index]),
    );
  }
}
