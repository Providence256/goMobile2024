// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CategorieModel {
  final String id;
  final String categorieName;
  final String categorieImage;

  CategorieModel({
    required this.id,
    required this.categorieName,
    required this.categorieImage,
  });

  CategorieModel copyWith({
    String? id,
    String? categorieName,
    String? categorieImage,
  }) {
    return CategorieModel(
      id: id ?? this.id,
      categorieName: categorieName ?? this.categorieName,
      categorieImage: categorieImage ?? this.categorieImage,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'categorieName': categorieName,
      'categorieImage': categorieImage,
    };
  }

  factory CategorieModel.fromMap(Map<String, dynamic> map) {
    return CategorieModel(
      id: map['id'] as String,
      categorieName: map['categorieName'] as String,
      categorieImage: map['categorieImage'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory CategorieModel.fromJson(String source) =>
      CategorieModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'CategorieModel(id: $id, categorieName: $categorieName, categorieImage: $categorieImage)';

  @override
  bool operator ==(covariant CategorieModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.categorieName == categorieName &&
        other.categorieImage == categorieImage;
  }

  @override
  int get hashCode =>
      id.hashCode ^ categorieName.hashCode ^ categorieImage.hashCode;
}
