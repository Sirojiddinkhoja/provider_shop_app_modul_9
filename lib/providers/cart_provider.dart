import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product_model.dart';

/// Removed item and its position, needed for "Undo".
typedef RemovedCartItem = ({CartItem item, int index});

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  /// Number of positions (shown on the cart badge).
  int get itemCount => _items.length;

  double get totalPrice =>
      _items.fold<double>(0, (sum, item) => sum + item.totalPrice);

  int _indexOf(String productId) =>
      _items.indexWhere((item) => item.product.id == productId);

  bool contains(String productId) => _indexOf(productId) != -1;

  int quantityOf(String productId) {
    final index = _indexOf(productId);
    return index == -1 ? 0 : _items[index].quantity;
  }

  void addToCart(Product product) {
    if (contains(product.id)) return;
    _items.add(CartItem(product: product));
    notifyListeners();
  }

  void incrementQuantity(Product product) {
    final index = _indexOf(product.id);
    if (index == -1) {
      addToCart(product);
      return;
    }
    _items[index] = _items[index].copyWith(quantity: _items[index].quantity + 1);
    notifyListeners();
  }

  void decrementQuantity(String productId) {
    final index = _indexOf(productId);
    if (index == -1) return;
    if (_items[index].quantity == 1) {
      _items.removeAt(index);
    } else {
      _items[index] =
          _items[index].copyWith(quantity: _items[index].quantity - 1);
    }
    notifyListeners();
  }

  RemovedCartItem? removeFromCart(String productId) {
    final index = _indexOf(productId);
    if (index == -1) return null;
    final item = _items.removeAt(index);
    notifyListeners();
    return (item: item, index: index);
  }

  void restore(RemovedCartItem removed) {
    if (contains(removed.item.product.id)) return;
    final index = removed.index.clamp(0, _items.length);
    _items.insert(index, removed.item);
    notifyListeners();
  }

  void clearCart() {
    if (_items.isEmpty) return;
    _items.clear();
    notifyListeners();
  }
}
