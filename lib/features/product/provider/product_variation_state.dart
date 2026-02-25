// ignore_for_file: public_member_api_docs, sort_constructors_first
class ProductVariationState {
  final String couleur;
  final String stockage;
  final String prix;
  final String stock;

  ProductVariationState({
    required this.couleur,
    required this.stockage,
    required this.prix,
    required this.stock,
  });

  ProductVariationState copyWith({
    String? couleur,
    String? stockage,
    String? prix,
    String? stock,
  }) {
    return ProductVariationState(
      couleur: couleur ?? this.couleur,
      stockage: stockage ?? this.stockage,
      prix: prix ?? this.prix,
      stock: stock ?? this.stock,
    );
  }
}

class Variante {
  final String couleur;
  final String stockage;

  Variante({
    required this.couleur,
    required this.stockage,
  });
}
