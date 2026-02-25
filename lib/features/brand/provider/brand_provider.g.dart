// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$brandListControllerHash() =>
    r'94501a5ef79b722f5820c3409f8bbb2e646f64b8';

/// See also [brandListController].
@ProviderFor(brandListController)
final brandListControllerProvider =
    AutoDisposeStreamProvider<List<BrandModel>>.internal(
  brandListController,
  name: r'brandListControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$brandListControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef BrandListControllerRef = AutoDisposeStreamProviderRef<List<BrandModel>>;
String _$brandDetailControllerHash() =>
    r'fcdf1ba2a7f07ecf086828f9b5933ef14237a991';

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

/// See also [brandDetailController].
@ProviderFor(brandDetailController)
const brandDetailControllerProvider = BrandDetailControllerFamily();

/// See also [brandDetailController].
class BrandDetailControllerFamily extends Family<AsyncValue<BrandModel>> {
  /// See also [brandDetailController].
  const BrandDetailControllerFamily();

  /// See also [brandDetailController].
  BrandDetailControllerProvider call(
    String uid,
  ) {
    return BrandDetailControllerProvider(
      uid,
    );
  }

  @override
  BrandDetailControllerProvider getProviderOverride(
    covariant BrandDetailControllerProvider provider,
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
  String? get name => r'brandDetailControllerProvider';
}

/// See also [brandDetailController].
class BrandDetailControllerProvider
    extends AutoDisposeFutureProvider<BrandModel> {
  /// See also [brandDetailController].
  BrandDetailControllerProvider(
    String uid,
  ) : this._internal(
          (ref) => brandDetailController(
            ref as BrandDetailControllerRef,
            uid,
          ),
          from: brandDetailControllerProvider,
          name: r'brandDetailControllerProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$brandDetailControllerHash,
          dependencies: BrandDetailControllerFamily._dependencies,
          allTransitiveDependencies:
              BrandDetailControllerFamily._allTransitiveDependencies,
          uid: uid,
        );

  BrandDetailControllerProvider._internal(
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
    FutureOr<BrandModel> Function(BrandDetailControllerRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: BrandDetailControllerProvider._internal(
        (ref) => create(ref as BrandDetailControllerRef),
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
  AutoDisposeFutureProviderElement<BrandModel> createElement() {
    return _BrandDetailControllerProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is BrandDetailControllerProvider && other.uid == uid;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, uid.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin BrandDetailControllerRef on AutoDisposeFutureProviderRef<BrandModel> {
  /// The parameter `uid` of this provider.
  String get uid;
}

class _BrandDetailControllerProviderElement
    extends AutoDisposeFutureProviderElement<BrandModel>
    with BrandDetailControllerRef {
  _BrandDetailControllerProviderElement(super.provider);

  @override
  String get uid => (origin as BrandDetailControllerProvider).uid;
}

String _$brandNotifierHash() => r'2d6331cef2a367654ce875789ab8becb4cf6d04e';

/// See also [BrandNotifier].
@ProviderFor(BrandNotifier)
final brandNotifierProvider =
    AutoDisposeNotifierProvider<BrandNotifier, BrandModel>.internal(
  BrandNotifier.new,
  name: r'brandNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$brandNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$BrandNotifier = AutoDisposeNotifier<BrandModel>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
