import 'package:flutter/foundation.dart';
import 'package:provider_shop_app_modul_9/models/product_model.dart';

class FavoritesProvider extends ChangeNotifier{
  final Map<String,Product>_items={};

  bool isFavorite(String productId)=>_items.containsKey(productId);
  List<Product> get favorites =>List.unmodifiable(_items.values);
  void toggleFavorite(Product product){
    if(_items.containsKey(product.id)){
      _items.remove(product.id);
    }
    else{
      _items[product.id]=product;
    }
    notifyListeners();
  }
}