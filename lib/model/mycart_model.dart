import 'package:ecommerce_app/model/item_model.dart';

class MyCartModel {
  final String id;
  final ItemModel cartId;
  final ItemSize size;
  int quantity;
  

  MyCartModel({
    required this.id,
    required this.cartId,
    required this.size,
    required this.quantity,
    
  });
  MyCartModel copyWith({
    String? id,
    ItemModel? cartId,
    ItemSize? size,
    int? quantity,

  }) {
    return MyCartModel(
      id: id ?? this.id,
      cartId: cartId ?? this.cartId,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
    );
  }
  get totalprice => cartId.price * quantity;

  // MyCartModel copyWith({
  //   String? cartId,
  //   ItemSize? size,
  //   int? quantity,
  // }) {
  //   return MyCartModel(
  //     id: id,

  //     cartId: cartId ?? this.cartId,
  //     size: size ?? this.size,
  //     quantity: quantity ?? this.quantity,
  //   );
  // }

// to Map
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    result.addAll({'id': id});
    result.addAll({'cartId': cartId.toMap()});
    result.addAll({'size': size.toString()});
    result.addAll({'quantity': quantity});
    return result;
  }
  // from Map
  factory MyCartModel.fromMap(Map<String, dynamic> map) {
  return MyCartModel(
    id: map['id'] ?? '',
    cartId: ItemModel.fromMap(map['cartId'], ''),

    // حل مشكلة Bad state: No element
    size: ItemSize.values.firstWhere(
      (e) => e.toString() == (map['size'] ?? 'ItemSize.m'),
      orElse: () => ItemSize.m, // fallback آمن
    ),

    quantity: map['quantity']?.toInt() ?? 1,
  );
}
}

List<MyCartModel> cartmodel = [];
