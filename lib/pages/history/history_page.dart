import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/pages/products/products_grid.dart';
import 'package:provider_shop_app_modul_9/providers/favorites_provider.dart';
import 'package:provider_shop_app_modul_9/widgets/common/empty_state.dart';

import '../../widgets/common/cart_badge_button.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context
        .watch<FavoritesProvider>()
        .favorites;
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: const Text("History", style: TextStyle(color: Colors.black)),
          actions: const[
            CartBadgeButton()
          ],
        ),
        body: favorites.isEmpty ?
        const EmptyState(icon: CupertinoIcons.heart, title: 'No favorites yet',
          subtitle: 'Tap the heart on any product to see it here',) :
        ProductsGrid(products: favorites)
    );
  }
}