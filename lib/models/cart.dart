// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';
import 'package:velocity_x/velocity_x.dart';

import 'package:flutter_application_1/core/store.dart';
import 'package:flutter_application_1/models/catalog.dart';

class CartModel {
  //catalog fields
  late CatalogModel _catalog;

  //collection of ids store id of each element
  final List<int> _itemIds = [];

  //getter for catalog
  CatalogModel get catalog => _catalog;

  // setter for catalog
  set catalog(CatalogModel newCatalog) {
    assert(newCatalog != null);
    _catalog = newCatalog;
  }

  // get items in the cart
  List<Item> get items => _itemIds.map((id) => _catalog.getById(id)).toList();

  // get total price
  num get totalPrice =>
      items.fold(0, (total, current) => total + current.price);

  //add items
  void add(Item item) {
    _itemIds.add(item.id);
  }

  // remove item
  void remove(Item item) {
    _itemIds.remove(item.id);
  }
}

class RemoveMutation extends VxMutation<MyStore> {
  final Item item;
  RemoveMutation(this.item);

  @override
  perform() {
    (store as MyStore).cart.remove(item); 
  }
}


class AddMutation extends VxMutation<MyStore> {
  final Item item;
  AddMutation(this.item);

  @override
  perform() {
    (store as MyStore).cart.add(item); 
  }
}
