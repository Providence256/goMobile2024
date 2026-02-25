import 'package:go_mobile/features/product/models/product_model.dart';
import 'package:go_mobile/features/product/repository/product_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'single_product_provider.g.dart';

class SingleProductState {
  final String id;
  final ProductModel? product;
  final bool isLoading;

  SingleProductState({
    required this.id,
    this.product,
    this.isLoading = true,
  });

  SingleProductState copyWith({
    String? id,
    ProductModel? product,
    bool? isLoading,
  }) {
    return SingleProductState(
      id: id ?? this.id,
      product: product ?? this.product,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
class SingleProduct extends _$SingleProduct {
  @override
  SingleProductState build(String productId) {
    state = SingleProductState(id: productId);
    loadProduct();
    return state;
  }

  ProductModel _newEmptyProduct() {
    return ProductModel(
      id: 'new',
      designation: '',
      description: '',
      price: 0,
      reduction: 0,
      brand: '',
      categorie: '',
      images: [],
      stock: 0,
      productAttributes: [],
      productVariations: [],
    );
  }

  Future<void> loadProduct() async {
    try {
      if (state.id == 'new') {
        state = state.copyWith(
          isLoading: false,
          product: _newEmptyProduct(),
        );

        return;
      }

      final repository = ProductRepository();
      final product = await repository.getProductById(state.id);

      state = state.copyWith(
        isLoading: false,
        product: product,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
      );
    }
  }
}
