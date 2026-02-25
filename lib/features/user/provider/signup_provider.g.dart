// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signup_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userListControllerHash() =>
    r'df872524e9180d85cc698b3979a86eaefade829f';

/// See also [userListController].
@ProviderFor(userListController)
final userListControllerProvider =
    AutoDisposeStreamProvider<List<UserModel>>.internal(
  userListController,
  name: r'userListControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userListControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UserListControllerRef = AutoDisposeStreamProviderRef<List<UserModel>>;
String _$signupNotifierHash() => r'7f8844595bcacace708e906e10ea22ea658ad433';

/// See also [SignupNotifier].
@ProviderFor(SignupNotifier)
final signupNotifierProvider =
    AutoDisposeNotifierProvider<SignupNotifier, SignupState>.internal(
  SignupNotifier.new,
  name: r'signupNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$signupNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SignupNotifier = AutoDisposeNotifier<SignupState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
