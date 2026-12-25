import 'package:flutter/material.dart';
import 'package:provider_shop_app_modul_9/pages/main/main_page.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/providers/cart_provider.dart';
import 'package:provider_shop_app_modul_9/providers/favorites_provider.dart';

void main() {
  runApp(const ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=>CartProvider()),
        ChangeNotifierProvider(create: (_)=>FavoritesProvider()),
      ],
      child: MaterialApp(
        home: const MainPage(),
        routes: {
          MainPage.id: (context) => const MainPage(),
        },
      ),
    );
  }
}