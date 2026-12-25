import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_shop_app_modul_9/pages/detail/detail_page.dart';
import 'package:provider_shop_app_modul_9/widgets/common/favorite_button.dart';

import '../../models/product_model.dart';
import '../../providers/cart_provider.dart';

class ProductsCard extends StatelessWidget {
  final Product product;

  const ProductsCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(padding: const .all(10),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            Expanded(flex: 16, child: _ProductImage(product: product,)),
            Expanded(flex: 4,
                child: Text(
                  "${product.title} ${product.companyName}", maxLines: 2,)),
            Expanded(flex: 4, child: _ProductPrice(product: product)),
            Expanded(flex: 4, child: _CartButton(product: product))
          ],
        ),
      ),
    );
  }
}

class _ProductPrice extends StatelessWidget {
  final Product product;

  const _ProductPrice({required this.product});

  @override
  Widget build(BuildContext context) {
    final hasDiscount = product.discount != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (hasDiscount)
          Text(
            "${product.price} sum",
            style: const TextStyle(
              fontSize: 13,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        Text(
          "${hasDiscount ? product.finalPrice : product.price} sum",
          style: TextStyle(
            fontSize: 15,
            color: hasDiscount ? Colors.red : Colors.black,
          ),
        ),
      ],
    );
  }
}

class _ProductImage extends StatelessWidget {
  final Product product;

  const _ProductImage({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.push(context, MaterialPageRoute(
              builder: (context) => DetailPage(product: product))),
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(product.images[0]),
            fit: BoxFit.contain,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.topRight,
                child: FavoriteButton(
                    product: product, builder: ((isFavorite) =>
                    Container(
                    height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: .circular(25),
                      ),
                      child: Icon(
                        isFavorite?CupertinoIcons.heart_fill:CupertinoIcons.heart,
                        color: isFavorite?Colors.red:Colors.black,
                        size: 25,
                      ),
                    ))),
              ),
            ),
            product.discount != null
                ? Expanded(
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  transform:
                  Matrix4.rotationZ(-pi / 20),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius:
                    BorderRadius.circular(7.5),
                  ),
                  child: Text(
                    "-${product.discount! * 100} %",
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}

class _CartButton extends StatelessWidget {
  final Product product;

  const _CartButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Selector<CartProvider, bool>(builder: (context, inCart, child) {
          return ElevatedButton(onPressed: () {
            final cart = context.read<CartProvider>();
            inCart ? cart.removeFromCart(product.id) : cart.addToCart(product);
          }, style: ElevatedButton.styleFrom(
              backgroundColor: inCart ? Colors.red.shade600 : Colors.green
                  .shade600,
              elevation: 0,
              minimumSize: const Size(double.infinity, 30)
          ),
            child: Text("${!inCart ? "Add" : "Remove"} to cart",
              style: const TextStyle(color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),),);
        }, selector: (context, cart) => cart.contains(product.id))
    );
  }
}

