import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/widgets/common/cart_badge_button.dart';
import '../../view/category_view.dart';
import 'home_provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HomeProvider(),
      builder: (context, widget) {
        var homeProvider = Provider.of<HomeProvider>(context, listen: false);
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Text("Home", style: TextStyle(color: Colors.black)),
            actions: const[
              CartBadgeButton()
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: homeProvider.categories.length,
            shrinkWrap: true,
            itemBuilder: (_, index) {
              return CategoryView(category: homeProvider.categories[index]);
            },
          ),
        );
      },
    );
  }
}
