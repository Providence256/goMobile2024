// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categorie_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$categorieListControllerHash() =>
    r'37002cdaa903b26dee9e9f2a9c702c4a83e33b89';

/// See also [categorieListController].
@ProviderFor(categorieListController)
final categorieListControllerProvider =
    AutoDisposeStreamProvider<List<CategorieModel>>.internal(
  categorieListController,
  name: r'categorieListControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$categorieListControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CategorieListControllerRef
    = AutoDisposeStreamProviderRef<List<CategorieModel>>;
String _$categorieDetailControllerHash() =>
    r'6764de02b49aafbda24ec29582c67fb83845a6ba';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [categorieDetailController].
@ProviderFor(categorieDetailController)
const categorieDetailControllerProvider = CategorieDetailControllerFamily();

/// See also [categorieDetailController].
class CategorieDetailControllerFamily
    extends Family<AsyncValue<CategorieModel>> {
  /// See also [categorieDetailController].
  const CategorieDetailControllerFamily();

  /// See also [categorieDetailController].
  CategorieDetailControllerProvider call(
    String uid,
  ) {
    return CategorieDetailControllerProvider(
      uid,
    );
  }

  @override
  CategorieDetailControllerProvider getProviderOverride(
    covariant CategorieDetailControllerProvider provider,
  ) {
    return call(
      provider.uid,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'categorieDetailControllerProvider';
}

/// See also [categorieDetailController].
class CategorieDetailControllerProvider
    extends AutoDisposeFutureProvider<CategorieModel> {
  /// See also [categorieDetailController].
  CategorieDetailControllerProvider(
    String uid,
  ) : this._internal(
          (ref) => categorieDetailController(
            ref as CategorieDetailControllerRef,
            uid,
          ),
          from: categorieDetailControllerProvider,
          name: r'categorieDetailControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$categorieDetailControllerHash,
          dependencies: CategorieDetailControllerFamily._dependencies,
          allTransitiveDependencies:
              CategorieDetailControllerFamily._allTransitiveDependencies,
          uid: uid,
        );

  CategorieDetailControllerProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.uid,
  }) : super.internal();

  final String uid;

  @override
  Override overrideWith(
    FutureOr<CategorieModel> Function(CategorieDetailControllerRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CategorieDetailControllerProvider._internal(
        (ref) => create(ref as CategorieDetailControllerRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        uid: uid,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<CategorieModel> createElement() {
    return _CategorieDetailControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CategorieDetailControllerProvider && other.uid == uid;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, uid.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin CategorieDetailControllerRef
    on AutoDisposeFutureProviderRef<CategorieModel> {
  /// The parameter `uid` of this provider.
  String get uid;
}

class _CategorieDetailControllerProviderElement
    extends AutoDisposeFutureProviderElement<CategorieModel>
    with CategorieDetailControllerRef {
  _CategorieDetailControllerProviderElement(super.provider);

  @override
  String get uid => (origin as CategorieDetailControllerProvider).uid;
}

String _$categorieNotifierHash() => r'dfa79398264a69cbad86112cd43e897da01b950e';

/// See also [CategorieNotifier].
@ProviderFor(CategorieNotifier)
final categorieNotifierProvider =
    AutoDisposeNotifierProvider<CategorieNotifier, CategorieModel>.internal(
  CategorieNotifier.new,
  name: r'categorieNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$categorieNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CategorieNotifier = AutoDisposeNotifier<CategorieModel>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
