// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$productListControllerHash() =>
    r'9ccf788d97b9c9a87c11b0e75432cb8ef000263d';

/// See also [productListController].
@ProviderFor(productListController)
final productListControllerProvider =
    AutoDisposeStreamProvider<List<ProductModel>>.internal(
  productListController,
  name: r'productListControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$productListControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef ProductListControllerRef
    = AutoDisposeStreamProviderRef<List<ProductModel>>;
String _$getProductByIdHash() => r'f0a444d56f30dd39d01f994c7ab16d75ea39de8f';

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

/// See also [getProductById].
@ProviderFor(getProductById)
const getProductByIdProvider = GetProductByIdFamily();

/// See also [getProductById].
class GetProductByIdFamily extends Family<AsyncValue<ProductModel>> {
  /// See also [getProductById].
  const GetProductByIdFamily();

  /// See also [getProductById].
  GetProductByIdProvider call(
    String productId,
  ) {
    return GetProductByIdProvider(
      productId,
    );
  }

  @override
  GetProductByIdProvider getProviderOverride(
    covariant GetProductByIdProvider provider,
  ) {
    return call(
      provider.productId,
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
  String? get name => r'getProductByIdProvider';
}

/// See also [getProductById].
class GetProductByIdProvider extends AutoDisposeFutureProvider<ProductModel> {
  /// See also [getProductById].
  GetProductByIdProvider(
    String productId,
  ) : this._internal(
          (ref) => getProductById(
            ref as GetProductByIdRef,
            productId,
          ),
          from: getProductByIdProvider,
          name: r'getProductByIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getProductByIdHash,
          dependencies: GetProductByIdFamily._dependencies,
          allTransitiveDependencies:
              GetProductByIdFamily._allTransitiveDependencies,
          productId: productId,
        );

  GetProductByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.productId,
  }) : super.internal();

  final String productId;

  @override
  Override overrideWith(
    FutureOr<ProductModel> Function(GetProductByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetProductByIdProvider._internal(
        (ref) => create(ref as GetProductByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        productId: productId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ProductModel> createElement() {
    return _GetProductByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetProductByIdProvider && other.productId == productId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, productId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetProductByIdRef on AutoDisposeFutureProviderRef<ProductModel> {
  /// The parameter `productId` of this provider.
  String get productId;
}

class _GetProductByIdProviderElement
    extends AutoDisposeFutureProviderElement<ProductModel>
    with GetProductByIdRef {
  _GetProductByIdProviderElement(super.provider);

  @override
  String get productId => (origin as GetProductByIdProvider).productId;
}

String _$getProductListByCategoryHash() =>
    r'869e0e012a687208f8e0e6ddb67db23a2852b53f';

/// See also [getProductListByCategory].
@ProviderFor(getProductListByCategory)
const getProductListByCategoryProvider = GetProductListByCategoryFamily();

/// See also [getProductListByCategory].
class GetProductListByCategoryFamily
    extends Family<AsyncValue<List<ProductModel>>> {
  /// See also [getProductListByCategory].
  const GetProductListByCategoryFamily();

  /// See also [getProductListByCategory].
  GetProductListByCategoryProvider call(
    String categorieName,
  ) {
    return GetProductListByCategoryProvider(
      categorieName,
    );
  }

  @override
  GetProductListByCategoryProvider getProviderOverride(
    covariant GetProductListByCategoryProvider provider,
  ) {
    return call(
      provider.categorieName,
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
  String? get name => r'getProductListByCategoryProvider';
}

/// See also [getProductListByCategory].
class GetProductListByCategoryProvider
    extends AutoDisposeFutureProvider<List<ProductModel>> {
  /// See also [getProductListByCategory].
  GetProductListByCategoryProvider(
    String categorieName,
  ) : this._internal(
          (ref) => getProductListByCategory(
            ref as GetProductListByCategoryRef,
            categorieName,
          ),
          from: getProductListByCategoryProvider,
          name: r'getProductListByCategoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getProductListByCategoryHash,
          dependencies: GetProductListByCategoryFamily._dependencies,
          allTransitiveDependencies:
              GetProductListByCategoryFamily._allTransitiveDependencies,
          categorieName: categorieName,
        );

  GetProductListByCategoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categorieName,
  }) : super.internal();

  final String categorieName;

  @override
  Override overrideWith(
    FutureOr<List<ProductModel>> Function(GetProductListByCategoryRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetProductListByCategoryProvider._internal(
        (ref) => create(ref as GetProductListByCategoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categorieName: categorieName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ProductModel>> createElement() {
    return _GetProductListByCategoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetProductListByCategoryProvider &&
        other.categorieName == categorieName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categorieName.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetProductListByCategoryRef
    on AutoDisposeFutureProviderRef<List<ProductModel>> {
  /// The parameter `categorieName` of this provider.
  String get categorieName;
}

class _GetProductListByCategoryProviderElement
    extends AutoDisposeFutureProviderElement<List<ProductModel>>
    with GetProductListByCategoryRef {
  _GetProductListByCategoryProviderElement(super.provider);

  @override
  String get categorieName =>
      (origin as GetProductListByCategoryProvider).categorieName;
}

String _$getProductListByBrandHash() =>
    r'2233b7e56cd0ab41ed54a4559580b1fb49443e7f';

/// See also [getProductListByBrand].
@ProviderFor(getProductListByBrand)
const getProductListByBrandProvider = GetProductListByBrandFamily();

/// See also [getProductListByBrand].
class GetProductListByBrandFamily
    extends Family<AsyncValue<List<ProductModel>>> {
  /// See also [getProductListByBrand].
  const GetProductListByBrandFamily();

  /// See also [getProductListByBrand].
  GetProductListByBrandProvider call(
    String brandName,
  ) {
    return GetProductListByBrandProvider(
      brandName,
    );
  }

  @override
  GetProductListByBrandProvider getProviderOverride(
    covariant GetProductListByBrandProvider provider,
  ) {
    return call(
      provider.brandName,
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
  String? get name => r'getProductListByBrandProvider';
}

/// See also [getProductListByBrand].
class GetProductListByBrandProvider
    extends AutoDisposeFutureProvider<List<ProductModel>> {
  /// See also [getProductListByBrand].
  GetProductListByBrandProvider(
    String brandName,
  ) : this._internal(
          (ref) => getProductListByBrand(
            ref as GetProductListByBrandRef,
            brandName,
          ),
          from: getProductListByBrandProvider,
          name: r'getProductListByBrandProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getProductListByBrandHash,
          dependencies: GetProductListByBrandFamily._dependencies,
          allTransitiveDependencies:
              GetProductListByBrandFamily._allTransitiveDependencies,
          brandName: brandName,
        );

  GetProductListByBrandProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.brandName,
  }) : super.internal();

  final String brandName;

  @override
  Override overrideWith(
    FutureOr<List<ProductModel>> Function(GetProductListByBrandRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetProductListByBrandProvider._internal(
        (ref) => create(ref as GetProductListByBrandRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        brandName: brandName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ProductModel>> createElement() {
    return _GetProductListByBrandProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetProductListByBrandProvider &&
        other.brandName == brandName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, brandName.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetProductListByBrandRef
    on AutoDisposeFutureProviderRef<List<ProductModel>> {
  /// The parameter `brandName` of this provider.
  String get brandName;
}

class _GetProductListByBrandProviderElement
    extends AutoDisposeFutureProviderElement<List<ProductModel>>
    with GetProductListByBrandRef {
  _GetProductListByBrandProviderElement(super.provider);

  @override
  String get brandName => (origin as GetProductListByBrandProvider).brandName;
}

String _$attributTypeHash() => r'7b7091435563207df9210de1d5daed30b9a9668f';

/// See also [AttributType].
@ProviderFor(AttributType)
final attributTypeProvider =
    AutoDisposeNotifierProvider<AttributType, List<ProductAttributes>>.internal(
  AttributType.new,
  name: r'attributTypeProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$attributTypeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AttributType = AutoDisposeNotifier<List<ProductAttributes>>;
String _$storageNotifierHash() => r'd4b00169a783a466a6cc769bd6284823c44e2a78';

/// See also [StorageNotifier].
@ProviderFor(StorageNotifier)
final storageNotifierProvider =
    AutoDisposeNotifierProvider<StorageNotifier, List<String>>.internal(
  StorageNotifier.new,
  name: r'storageNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$storageNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$StorageNotifier = AutoDisposeNotifier<List<String>>;
String _$colorNotifierHash() => r'06bd5b6f005d6a533d46a2280f7bdf92efc787ee';

/// See also [ColorNotifier].
@ProviderFor(ColorNotifier)
final colorNotifierProvider =
    AutoDisposeNotifierProvider<ColorNotifier, List<Color>>.internal(
  ColorNotifier.new,
  name: r'colorNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$colorNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ColorNotifier = AutoDisposeNotifier<List<Color>>;
String _$productVariationHash() => r'3370dbac2815d7147153c523e10d690ef95c7b9f';

/// See also [ProductVariation].
@ProviderFor(ProductVariation)
final productVariationProvider = AutoDisposeNotifierProvider<ProductVariation,
    List<ProductVariationModel>>.internal(
  ProductVariation.new,
  name: r'productVariationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$productVariationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ProductVariation = AutoDisposeNotifier<List<ProductVariationModel>>;
String _$addProductNotifierHash() =>
    r'a0ddf4d29b5404bd61a1ebf890cf4072474e8215';

abstract class _$AddProductNotifier
    extends BuildlessAutoDisposeNotifier<ProductModel> {
  late final ProductModel product;

  ProductModel build(
    ProductModel product,
  );
}

/// See also [AddProductNotifier].
@ProviderFor(AddProductNotifier)
const addProductNotifierProvider = AddProductNotifierFamily();

/// See also [AddProductNotifier].
class AddProductNotifierFamily extends Family<ProductModel> {
  /// See also [AddProductNotifier].
  const AddProductNotifierFamily();

  /// See also [AddProductNotifier].
  AddProductNotifierProvider call(
    ProductModel product,
  ) {
    return AddProductNotifierProvider(
      product,
    );
  }

  @override
  AddProductNotifierProvider getProviderOverride(
    covariant AddProductNotifierProvider provider,
  ) {
    return call(
      provider.product,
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
  String? get name => r'addProductNotifierProvider';
}

/// See also [AddProductNotifier].
class AddProductNotifierProvider
    extends AutoDisposeNotifierProviderImpl<AddProductNotifier, ProductModel> {
  /// See also [AddProductNotifier].
  AddProductNotifierProvider(
    ProductModel product,
  ) : this._internal(
          () => AddProductNotifier()..product = product,
          from: addProductNotifierProvider,
          name: r'addProductNotifierProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addProductNotifierHash,
          dependencies: AddProductNotifierFamily._dependencies,
          allTransitiveDependencies:
              AddProductNotifierFamily._allTransitiveDependencies,
          product: product,
        );

  AddProductNotifierProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.product,
  }) : super.internal();

  final ProductModel product;

  @override
  ProductModel runNotifierBuild(
    covariant AddProductNotifier notifier,
  ) {
    return notifier.build(
      product,
    );
  }

  @override
  Override overrideWith(AddProductNotifier Function() create) {
    return ProviderOverride(
      origin: this,
      override: AddProductNotifierProvider._internal(
        () => create()..product = product,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        product: product,
      ),
    );
  }

  @override
  AutoDisposeNotifierProviderElement<AddProductNotifier, ProductModel>
      createElement() {
    return _AddProductNotifierProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddProductNotifierProvider && other.product == product;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, product.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin AddProductNotifierRef on AutoDisposeNotifierProviderRef<ProductModel> {
  /// The parameter `product` of this provider.
  ProductModel get product;
}

class _AddProductNotifierProviderElement
    extends AutoDisposeNotifierProviderElement<AddProductNotifier, ProductModel>
    with AddProductNotifierRef {
  _AddProductNotifierProviderElement(super.provider);

  @override
  ProductModel get product => (origin as AddProductNotifierProvider).product;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
