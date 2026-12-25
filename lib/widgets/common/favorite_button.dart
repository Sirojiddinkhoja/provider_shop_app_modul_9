import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/models/product_model.dart';
import 'package:provider_shop_app_modul_9/providers/favorites_provider.dart';

class FavoriteButton extends StatelessWidget {
  final Product product;
  final Widget Function(bool isFavorite)builder;

  const FavoriteButton(
      {super.key, required this.product, required this.builder});

  @override
  Widget build(BuildContext context) {
    return Selector<FavoritesProvider, bool>(
        selector: (context, favorites) => favorites.isFavorite(product.id),
        builder: (context,isFavorite,child)=>GestureDetector(
          onTap: ()=>context.read<FavoritesProvider>().toggleFavorite(product),
          child: builder(isFavorite),
        ));
  }
}
