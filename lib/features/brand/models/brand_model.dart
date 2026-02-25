// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class BrandModel {
  final String id;
  final String brandName;
  final String brandImage;

  BrandModel({
    required this.id,
    required this.brandName,
    required this.brandImage,
  });

  BrandModel copyWith({
    String? id,
    String? brandName,
    String? brandImage,
  }) {
    return BrandModel(
      id: id ?? this.id,
      brandName: brandName ?? this.brandName,
      brandImage: brandImage ?? this.brandImage,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'brandName': brandName,
      'brandImage': brandImage,
    };
  }

  factory BrandModel.fromMap(Map<String, dynamic> map) {
    return BrandModel(
      id: map['id'] as String,
      brandName: map['brandName'] as String,
      brandImage: map['brandImage'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory BrandModel.fromJson(String source) =>
      BrandModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'BrandModel(id: $id, brandName: $brandName, brandImage: $brandImage)';

  @override
  bool operator ==(covariant BrandModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.brandName == brandName &&
        other.brandImage == brandImage;
  }

  @override
  int get hashCode => id.hashCode ^ brandName.hashCode ^ brandImage.hashCode;
}
