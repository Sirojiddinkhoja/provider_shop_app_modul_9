import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/pages/order/order_page.dart';
import '../../providers/cart_provider.dart';

class CartBadgeButton extends StatelessWidget {
  const CartBadgeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: GestureDetector(
        onTap: () =>
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => const OrderPage())),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.shopping_cart, color: Colors.black, size: 35),
            ),
            Container(
                height: 20,
                width: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: Colors.red, borderRadius: BorderRadius.circular(50)),
                child: Selector<CartProvider, int>(
                    builder: (context, count, child) =>
                        Text(count.toString(),
                          style: const TextStyle(color: Colors.white),),
                    selector: (context,cart)=>cart.itemCount)
            )
          ],
        ),
      ),
    );
  }
}
