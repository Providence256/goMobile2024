// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:go_mobile/features/product/models/product_variation_model.dart';

class ProductModel {
  String id;
  String designation;
  String description;
  double price;
  double reduction;
  String brand;
  String categorie;
  List<String> images;
  List<ProductAttributes>? productAttributes;
  List<ProductVariationModel>? productVariations;
  int stock;
  ProductModel({
    required this.id,
    required this.designation,
    required this.description,
    required this.price,
    required this.reduction,
    required this.brand,
    required this.categorie,
    required this.images,
    this.productAttributes,
    this.productVariations,
    required this.stock,
  });

  ProductModel copyWith({
    String? id,
    String? designation,
    String? description,
    double? price,
    double? reduction,
    String? brand,
    String? categorie,
    List<String>? images,
    List<ProductAttributes>? productAttributes,
    List<ProductVariationModel>? productVariations,
    int? stock,
  }) {
    return ProductModel(
      id: id ?? this.id,
      designation: designation ?? this.designation,
      description: description ?? this.description,
      price: price ?? this.price,
      reduction: reduction ?? this.reduction,
      brand: brand ?? this.brand,
      categorie: categorie ?? this.categorie,
      images: images ?? this.images,
      productAttributes: productAttributes ?? this.productAttributes,
      productVariations: productVariations ?? this.productVariations,
      stock: stock ?? this.stock,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'designation': designation,
      'description': description,
      'price': price,
      'reduction': reduction,
      'brand': brand,
      'categorie': categorie,
      'images': images,
      'productAttributes': productAttributes?.map((x) => x.toMap()).toList(),
      'productVariations': productVariations?.map((x) => x.toMap()).toList(),
      'stock': stock,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    return ProductModel(
      id: map['id'] as String,
      designation: map['designation'] as String,
      description: map['description'] as String,
      price: map['price'] as double,
      reduction: map['reduction'] as double,
      brand: map['brand'] as String,
      categorie: map['categorie'] as String,
      images:
          List<String>.from(map['images'] as List<dynamic>), // Proper casting
      productAttributes: map['productAttributes'] != null
          ? List<ProductAttributes>.from(
              (map['productAttributes'] as List<dynamic>).map(
                  (x) => ProductAttributes.fromMap(x as Map<String, dynamic>)),
            )
          : null,
      productVariations: map['productVariations'] != null
          ? List<ProductVariationModel>.from(
              (map['productVariations'] as List<dynamic>).map((x) =>
                  ProductVariationModel.fromMap(x as Map<String, dynamic>)),
            )
          : null,
      stock: map['stock'] as int,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProductModel.fromJson(String source) =>
      ProductModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProductModel(id: $id, designation: $designation, description: $description, price: $price, reduction: $reduction, brand: $brand, categorie: $categorie, images: $images, productAttributes: $productAttributes, productVariations: $productVariations, stock: $stock)';
  }

  @override
  bool operator ==(covariant ProductModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.designation == designation &&
        other.description == description &&
        other.price == price &&
        other.reduction == reduction &&
        other.brand == brand &&
        other.categorie == categorie &&
        listEquals(other.images, images) &&
        listEquals(other.productAttributes, productAttributes) &&
        listEquals(other.productVariations, productVariations) &&
        other.stock == stock;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        designation.hashCode ^
        description.hashCode ^
        price.hashCode ^
        reduction.hashCode ^
        brand.hashCode ^
        categorie.hashCode ^
        images.hashCode ^
        productAttributes.hashCode ^
        productVariations.hashCode ^
        stock.hashCode;
  }
}

class ProductAttributes {
  String? name;
  List<String>? values;
  ProductAttributes({
    this.name,
    this.values,
  });

  ProductAttributes copyWith({
    String? name,
    List<String>? values,
  }) {
    return ProductAttributes(
      name: name ?? this.name,
      values: values ?? this.values,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'values': values,
    };
  }

  factory ProductAttributes.fromMap(Map<String, dynamic> map) {
    return ProductAttributes(
      name: map['name'] != null ? map['name'] as String : null,
      values: map['values'] != null
          ? List<String>.from(map['values'] as List)
          : null,
    );
  }
  String toJson() => json.encode(toMap());

  factory ProductAttributes.fromJson(String source) =>
      ProductAttributes.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'ProductAttributes(name: $name, values: $values)';

  @override
  bool operator ==(covariant ProductAttributes other) {
    if (identical(this, other)) return true;

    return other.name == name && listEquals(other.values, values);
  }

  @override
  int get hashCode => name.hashCode ^ values.hashCode;
}

