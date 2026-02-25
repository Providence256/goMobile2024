// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class BannerModel {
  final String id;
  final String bannerImage;

  BannerModel({
    required this.id,
    required this.bannerImage,
  });

  BannerModel copyWith({
    String? id,
    String? bannerImage,
  }) {
    return BannerModel(
      id: id ?? this.id,
      bannerImage: bannerImage ?? this.bannerImage,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'bannerImage': bannerImage,
    };
  }

  factory BannerModel.fromMap(Map<String, dynamic> map) {
    return BannerModel(
      id: map['id'] as String,
      bannerImage: map['bannerImage'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory BannerModel.fromJson(String source) =>
      BannerModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'BannerModel(id: $id, bannerImage: $bannerImage)';

  @override
  bool operator ==(covariant BannerModel other) {
    if (identical(this, other)) return true;

    return other.id == id && other.bannerImage == bannerImage;
  }

  @override
  int get hashCode => id.hashCode ^ bannerImage.hashCode;
}
