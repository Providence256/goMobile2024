// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signin_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$signInNotifierHash() => r'63414256f23b0be844d8b3483f5ec9fc2e3d6db1';

/// See also [SignInNotifier].
@ProviderFor(SignInNotifier)
final signInNotifierProvider =
    AutoDisposeNotifierProvider<SignInNotifier, SigninState>.internal(
  SignInNotifier.new,
  name: r'signInNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$signInNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SignInNotifier = AutoDisposeNotifier<SigninState>;
String _$userDetailsControllerHash() =>
    r'4a3938264a0638329d86212d66e480daf537694f';

/// See also [UserDetailsController].
@ProviderFor(UserDetailsController)
final userDetailsControllerProvider = AutoDisposeStreamNotifierProvider<
    UserDetailsController, UserModel?>.internal(
  UserDetailsController.new,
  name: r'userDetailsControllerProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userDetailsControllerHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$UserDetailsController = AutoDisposeStreamNotifier<UserModel?>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
