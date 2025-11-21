import 'package:flutter/material.dart';

class Product {
  String nama;
  Product(this.nama); //<== construktor
}

class Keranjang extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get item => _items;
  int get n => _items.length;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  void delete(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}
