import 'package:go_mobile/features/categorie/model/categorie_model.dart';
import 'package:go_mobile/features/categorie/repository/categorie_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'categorie_provider.g.dart';

@riverpod
class CategorieNotifier extends _$CategorieNotifier {
  @override
  CategorieModel build() {
    return CategorieModel(id: '', categorieName: '', categorieImage: '');
  }

  void onCategorieNameChange(String name) {
    state = state.copyWith(categorieName: name);
  }
}

@riverpod
Stream<List<CategorieModel>> categorieListController(
    CategorieListControllerRef ref) {
  final repository = CategorieRepository();
  final response = repository.getAllCategories();

  return response;
}

@riverpod
Future<CategorieModel> categorieDetailController(
    CategorieDetailControllerRef ref, String uid) {
  final repository = CategorieRepository();

  final response = repository.getCategoryById(uid);

  return response;
}
