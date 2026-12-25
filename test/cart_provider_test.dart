import 'package:flutter_test/flutter_test.dart';
import 'package:provider_shop_app_modul_9/models/product_model.dart';
import 'package:provider_shop_app_modul_9/providers/cart_provider.dart';

Product product(String id, {num price = 1000, double? discount}) => Product(
      id: id,
      price: price,
      discount: discount,
      title: 'Test $id',
      categoryId: '01',
      images: const [],
      createdDate: '',
      size: '1',
    );

void main() {
  late CartProvider cart;
  setUp(() => cart = CartProvider());

  test('total uses discount and quantity', () {
    final apple = product('1', price: 12000, discount: 0.15);
    cart.incrementQuantity(apple);
    cart.incrementQuantity(apple);
    expect(cart.totalPrice, 20400);
    expect(cart.itemCount, 1);
  });

  test('removes an item with quantity 2 completely', () {
    final pear = product('2');
    cart.incrementQuantity(pear);
    cart.incrementQuantity(pear);
    cart.removeFromCart(pear.id);
    expect(cart.items, isEmpty);
    expect(cart.totalPrice, 0);
  });

  test('restore returns the item to the same position', () {
    cart.addToCart(product('1'));
    cart.addToCart(product('2'));
    final removed = cart.removeFromCart('1');
    cart.restore(removed!);
    expect(cart.items.map((item) => item.product.id), ['1', '2']);
  });

  test('addToCart does not create duplicates', () {
    cart.addToCart(product('1'));
    cart.addToCart(product('1'));
    expect(cart.itemCount, 1);
  });

  test('decrement at quantity 1 removes the item', () {
    cart.addToCart(product('1'));
    cart.decrementQuantity('1');
    expect(cart.items, isEmpty);
  });
}
