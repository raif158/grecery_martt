import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartItem {
  final String name;
  final String imageUrl;
  final double price;
  int quantity;

  CartItem({
    required this.name,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'imageUrl': imageUrl,
    'price': price,
    'quantity': quantity,
  };

  static CartItem fromJson(Map<String, dynamic> json) => CartItem(
    name: json['name'],
    imageUrl: json['imageUrl'],
    price: json['price'],
    quantity: json['quantity'],
  );
}

abstract class CartEvent {}

class AddToCart extends CartEvent {
  final CartItem item;
  AddToCart(this.item);
}

class RemoveFromCart extends CartEvent {
  final CartItem item;
  RemoveFromCart(this.item);
}

class ClearCart extends CartEvent {}

class LoadCartFromStorage extends CartEvent {}

class CartState {
  final List<CartItem> items;
  CartState(this.items);
}

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(CartState([])) {
    on<AddToCart>(_onAddToCart);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<ClearCart>(_onClearCart);
    on<LoadCartFromStorage>(_onLoadCart);

    add(LoadCartFromStorage()); // Load cart at startup
  }

  Future<void> _saveCartToPrefs(List<CartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encodedItems = items.map((item) => jsonEncode(item.toJson())).toList();
    await prefs.setStringList('cart_items', encodedItems);
  }

  Future<List<CartItem>> _loadCartFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final encodedItems = prefs.getStringList('cart_items') ?? [];
    return encodedItems.map((e) => CartItem.fromJson(jsonDecode(e))).toList();
  }

  Future<void> _onAddToCart(AddToCart event, Emitter<CartState> emit) async {
    final updatedItems = List<CartItem>.from(state.items);
    final index = updatedItems.indexWhere((i) => i.name == event.item.name);
    if (index >= 0) {
      updatedItems[index].quantity += 1;
    } else {
      updatedItems.add(event.item);
    }
    await _saveCartToPrefs(updatedItems);
    emit(CartState(updatedItems));
  }

  Future<void> _onRemoveFromCart(RemoveFromCart event, Emitter<CartState> emit) async {
    final updatedItems = state.items.where((i) => i.name != event.item.name).toList();
    await _saveCartToPrefs(updatedItems);
    emit(CartState(updatedItems));
  }

  Future<void> _onClearCart(ClearCart event, Emitter<CartState> emit) async {
    await _saveCartToPrefs([]);
    emit(CartState([]));
  }

  Future<void> _onLoadCart(LoadCartFromStorage event, Emitter<CartState> emit) async {
    final loadedItems = await _loadCartFromPrefs();
    emit(CartState(loadedItems));
  }
}
