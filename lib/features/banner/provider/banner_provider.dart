import 'package:go_mobile/features/banner/models/banner_model.dart';
import 'package:go_mobile/features/banner/repository/banner_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'banner_provider.g.dart';

@riverpod
Stream<List<BannerModel>> bannerListController(BannerListControllerRef ref) {
  final repository = BannerRepo();
  final response = repository.getAllBanners();

  return response;
}
