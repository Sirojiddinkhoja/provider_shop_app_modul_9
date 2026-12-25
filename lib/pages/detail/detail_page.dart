import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/widgets/common/favorite_button.dart';

import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';
import 'detail_provider.dart';

class DetailPage extends StatelessWidget {
  final Product product;

  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DetailProvider(product: product),
      builder: (context, child) {
        var detail = Provider.of<DetailProvider>(context, listen: false);
        final cart = context.read<CartProvider>();

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // #image
              Expanded(
                flex: 4,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    PageView(
                      onPageChanged: detail.onSlideImage,
                      controller: detail.pageController,
                      children: product.images.map((image) {
                        return Image(
                          image: NetworkImage(image),
                          fit: BoxFit.contain,
                        );
                      }).toList(),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 25),
                      child: Consumer<DetailProvider>(
                          builder: (context, provider, child) {
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: List.generate(
                                product.images.length,
                                    (index) {
                                  return AnimatedContainer(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 2),
                                    duration: const Duration(milliseconds: 200),
                                    height: 7.5,
                                    width: index == detail.currentIndex
                                        ? 20
                                        : 7.5,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(3.75),
                                    ),
                                  );
                                },
                              ),
                            );
                          }
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),

              // #title
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        product.title,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      FavoriteButton(
                        product: product, builder: (isFavorite) =>
                          Icon(
                            isFavorite
                                ? CupertinoIcons.heart_fill
                                : CupertinoIcons.heart,
                            color: isFavorite ? Colors.red : Colors.black,
                            size: 35,
                          ),),
                    ],
                  ),
                ),
              ),

              // #desctiption
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Description",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        product.description ?? "",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      RichText(
                        text: TextSpan(children: [
                          const TextSpan(
                              text: "Size: ",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              )),
                          TextSpan(
                            text: product.size,
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          )
                        ]),
                      ),
                    ],
                  ),
                ),
              ),

              // #quantity
              Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Quantity",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      // #buttons
                      Container(
                        height: 45,
                        width: MediaQuery
                            .of(context)
                            .size
                            .width * 1 / 3,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22.5),
                            color: Colors.grey.shade300),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // #minus
                            GestureDetector(
                              onTap: () => cart.decrementQuantity(product.id),
                              child: const Icon(CupertinoIcons.minus),
                            ),

                            // #quantity
                            Consumer<CartProvider>(
                                builder: (context, provider, child) {
                                  return Text(
                                    provider.quantityOf(product.id).toString(),
                                    style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black),
                                  );
                                }
                            ),

                            // #plus
                            GestureDetector(
                              onTap: () => cart.incrementQuantity(product),
                              child: const Icon(CupertinoIcons.plus),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 15),
                child: Divider(
                  height: 2,
                  color: Colors.black,
                ),
              ),

              // #add_to_cart
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Total price",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                          Consumer<CartProvider>(
                              builder: (context, provider, child) {
                                final total = product.finalPrice *
                                    provider.quantityOf(product.id);
                                return Flexible(
                                  child: RichText(
                                    overflow: TextOverflow.ellipsis,
                                    text: TextSpan(
                                        style: const TextStyle(
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 20),
                                        text: "$total"),
                                  ),
                                );
                              }
                          ),
                        ],
                      ),
                      Consumer<CartProvider>(
                          builder: (context, provider, child) {
                            final inCart = provider.contains(product.id);
                            return MaterialButton(
                              onPressed: () {
                                if (inCart) {
                                  provider.removeFromCart(product.id);
                                } else {
                                  provider.addToCart(product);
                                }
                              },
                              color: Colors.black,
                              height: 55,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(27.5)
                              ),
                              minWidth: MediaQuery
                                  .of(context)
                                  .size
                                  .width * 0.6,
                              child: Text(
                                "${inCart ? "Remove" : "Add"} to cart",
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white
                                ),
                              ),
                            );
                          }
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}