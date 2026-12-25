import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/pages/products/products_grid.dart';
import 'package:provider_shop_app_modul_9/pages/products/products_provider.dart';
import 'package:provider_shop_app_modul_9/widgets/common/cart_badge_button.dart';

import '../../models/product_model.dart';
import '../detail/detail_page.dart';

class ProductsPage extends StatelessWidget {
  final String categoryId;
  const ProductsPage({super.key, required this.categoryId});

  void openDetailPage({required BuildContext context, required Product product}) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(product: product)));
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProductsProvider(categoryId: categoryId),
      builder: (context, child) {
        var productsProvider = Provider.of<ProductsProvider>(context, listen: false);

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text(productsProvider.category.name, style: const TextStyle(color: Colors.black),),
            actions:const [
              CartBadgeButton()
            ],
          ),
          body: ProductsGrid(products: productsProvider.category.products)
        );
      },
    );
  }
}