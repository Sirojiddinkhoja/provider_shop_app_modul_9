
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/widgets/products/products_card.dart';

import '../models/category_model.dart';
import '../models/product_model.dart';
import '../pages/detail/detail_page.dart';
import '../pages/home/home_provider.dart';
import '../pages/products/products_page.dart';

class CategoryView extends StatelessWidget {
  final Category category;

  const CategoryView({super.key, required this.category});

  void openDetailPage({required BuildContext context, required Product product}) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => DetailPage(product: product)));
  }

  void openProductsPage({required BuildContext context, required String id}) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => ProductsPage(categoryId: id)));
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeProvider>(context, listen: false);

    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // #title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // #name
              Text(
                "${category.icon} ${category.name}",
                style:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              // #see_all
              GestureDetector(
                onTap: () => openProductsPage(context: context, id: category.id),
                child: const Text(
                  "See all",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.blueAccent),
                ),
              ),
            ],
          ),

          // #products
          SizedBox(
            height: 325,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: homeProvider.getGridSize(category),
              itemBuilder: (context, index) {
                return AspectRatio(
                  aspectRatio: 3 / 5.2,
                  child: ProductsCard(product: category.products[index]),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}