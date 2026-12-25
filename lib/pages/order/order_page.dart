import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/widgets/common/empty_state.dart';

import '../../providers/cart_provider.dart';

class OrderPage extends StatelessWidget {
  const OrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.items;

    void removeItem(BuildContext context, String productId) {
      final cart = context.read<CartProvider>();
      final removed = cart.removeFromCart(productId);
      if (removed == null) return;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
            SnackBar(content: Text("${removed.item.product.title} removed"),
              action: SnackBarAction(
                  label: "Undo", onPressed: () => cart.restore(removed)),
            )
        );
    }

    Future<void> confirmClear(BuildContext context) async {
      final cart = context.read<CartProvider>();
      if (cart.itemCount == 0) return;

      final confirmed = await showDialog<bool>(
          context: context, builder: (dialogContext) =>
          AlertDialog(
            title: const Text('Clear cart?'),
            content: const Text('All items will be removed from the cart.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Delete'),
              ),
            ],
          )
      );
      if (confirmed == true) cart.clearCart();
    }
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "Shopping Cart",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: GestureDetector(
              onTap: () => confirmClear(context),
              child: const Icon(
                CupertinoIcons.delete_simple,
                color: Colors.black,
                size: 27.5,
              ),
            ),
          )
        ],
      ),
      body: items.isEmpty ?
      const EmptyState(
        icon: CupertinoIcons.cart,
        title: 'Your cart is empty',
        subtitle: 'Add something tasty from the Home page',) :
      ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: items.length + 1,
        itemBuilder: (context, index) {
          if (index == items.length) {
            return Card(
              color: Colors.white,
              margin: const EdgeInsets.only(bottom: 15),
              child: Container(
                padding: const EdgeInsets.all(15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total: ",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),

                    Text(
                      "${cart.totalPrice} sum",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }

          final item = items[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 15),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // #image
                  Container(
                    height: 90,
                    width: 90,
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey, width: 1)),
                    child: Image(
                      fit: BoxFit.contain,
                      image: NetworkImage(item.product.images[0]),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // #details
                  SizedBox(
                    height: 90,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // #title
                        Expanded(
                          child: Text(
                            "${item.product.title} ${item.product.companyName}",
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                            maxLines: 2,
                          ),
                        ),

                        // #total
                        Expanded(
                            child: Text(
                              "${item.product.finalPrice} sum",
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600),
                            )),

                        // #quantity
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // #minus
                              GestureDetector(
                                onTap: () =>
                                    cart.decrementQuantity(item.product.id),
                                child: Container(
                                    alignment: Alignment.center,
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius:
                                        BorderRadius.circular(10)),
                                    child: const Icon(CupertinoIcons.minus)),
                              ),
                              const SizedBox(width: 10),

                              // #quantity
                              Text(
                                item.quantity.toString(),
                                style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black),
                              ),
                              const SizedBox(width: 10),

                              // #plus
                              GestureDetector(
                                onTap: () =>
                                    cart.incrementQuantity(item.product),
                                child: Container(
                                  alignment: Alignment.center,
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(10)),
                                  child: const Icon(CupertinoIcons.plus),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),

                  GestureDetector(
                    onTap: () => removeItem(context, item.product.id),
                    child: const Icon(CupertinoIcons.xmark),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}