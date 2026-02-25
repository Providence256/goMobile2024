import 'dart:convert';

import 'package:flutter/foundation.dart';

class ProductVariationModel {
  final double price;
  final int stock;
  final Map<String, String> attributesValues;

  ProductVariationModel({
    required this.price,
    required this.stock,
    required this.attributesValues,
  });

  ProductVariationModel copyWith({
    double? price,
    int? stock,
    Map<String, String>? attributesValues,
  }) {
    return ProductVariationModel(
      price: price ?? this.price,
      stock: stock ?? this.stock,
      attributesValues: attributesValues ?? this.attributesValues,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'price': price,
      'stock': stock,
      'attributesValues': attributesValues,
    };
  }

  factory ProductVariationModel.fromMap(Map<String, dynamic> map) {
    return ProductVariationModel(
      price: map['price'] as double,
      stock: map['stock'] as int,
      attributesValues: map['attributesValues'] != null
          ? Map<String, String>.from(
              (map['attributesValues'] as Map).map(
                (key, value) => MapEntry(
                  key.toString(),
                  value.toString(),
                ),
              ),
            )
          : {},
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductVariationModel.fromJson(String source) =>
      ProductVariationModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'ProductVariationExample(price: $price, stock: $stock, attributesValues: $attributesValues)';

  @override
  bool operator ==(covariant ProductVariationModel other) {
    if (identical(this, other)) return true;

    return other.price == price &&
        other.stock == stock &&
        mapEquals(other.attributesValues, attributesValues);
  }

  @override
  int get hashCode =>
      price.hashCode ^ stock.hashCode ^ attributesValues.hashCode;
}
