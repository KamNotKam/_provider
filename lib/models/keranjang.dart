import 'package:flutter/material.dart';
import 'package:_provider/models/product.dart';

class Keranjang extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;
  int get totalItem => _items.length;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  void hapusItem(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }
}
