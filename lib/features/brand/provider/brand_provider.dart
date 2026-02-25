import 'package:go_mobile/features/brand/models/brand_model.dart';
import 'package:go_mobile/features/brand/repository/brand_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'brand_provider.g.dart';

@riverpod
class BrandNotifier extends _$BrandNotifier {
  @override
  BrandModel build() {
    return BrandModel(id: '', brandName: '', brandImage: '');
  }

  void onBrandNameChange(String name) {
    state = state.copyWith(brandName: name);
  }
}

@riverpod
Stream<List<BrandModel>> brandListController(BrandListControllerRef ref) {
  final repository = BrandRepository();
  final response = repository.getAllBrands();

  return response;
}

@riverpod
Future<BrandModel> brandDetailController(
    BrandDetailControllerRef ref, String uid) {
  final repository = BrandRepository();
  final response = repository.getBrandById(uid);

  return response;
}
