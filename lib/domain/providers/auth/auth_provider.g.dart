// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$loginUserHash() => r'ffad4be9693dde60a42b0c4f9020d760b4440c67';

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

/// See also [loginUser].
@ProviderFor(loginUser)
const loginUserProvider = LoginUserFamily();

/// See also [loginUser].
class LoginUserFamily extends Family<AsyncValue<void>> {
  /// See also [loginUser].
  const LoginUserFamily();

  /// See also [loginUser].
  LoginUserProvider call({
    required Auth userInfo,
  }) {
    return LoginUserProvider(
      userInfo: userInfo,
    );
  }

  @override
  LoginUserProvider getProviderOverride(
    covariant LoginUserProvider provider,
  ) {
    return call(
      userInfo: provider.userInfo,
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
  String? get name => r'loginUserProvider';
}

/// See also [loginUser].
class LoginUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [loginUser].
  LoginUserProvider({
    required Auth userInfo,
  }) : this._internal(
          (ref) => loginUser(
            ref as LoginUserRef,
            userInfo: userInfo,
          ),
          from: loginUserProvider,
          name: r'loginUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$loginUserHash,
          dependencies: LoginUserFamily._dependencies,
          allTransitiveDependencies: LoginUserFamily._allTransitiveDependencies,
          userInfo: userInfo,
        );

  LoginUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userInfo,
  }) : super.internal();

  final Auth userInfo;

  @override
  Override overrideWith(
    FutureOr<void> Function(LoginUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LoginUserProvider._internal(
        (ref) => create(ref as LoginUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userInfo: userInfo,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _LoginUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LoginUserProvider && other.userInfo == userInfo;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userInfo.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin LoginUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userInfo` of this provider.
  Auth get userInfo;
}

class _LoginUserProviderElement extends AutoDisposeFutureProviderElement<void>
    with LoginUserRef {
  _LoginUserProviderElement(super.provider);

  @override
  Auth get userInfo => (origin as LoginUserProvider).userInfo;
}

String _$signUpUserHash() => r'2eef364e143dbc51aff8737fec53ff0ca84f5686';

/// See also [signUpUser].
@ProviderFor(signUpUser)
const signUpUserProvider = SignUpUserFamily();

/// See also [signUpUser].
class SignUpUserFamily extends Family<AsyncValue<void>> {
  /// See also [signUpUser].
  const SignUpUserFamily();

  /// See also [signUpUser].
  SignUpUserProvider call({
    required Auth userInfo,
  }) {
    return SignUpUserProvider(
      userInfo: userInfo,
    );
  }

  @override
  SignUpUserProvider getProviderOverride(
    covariant SignUpUserProvider provider,
  ) {
    return call(
      userInfo: provider.userInfo,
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
  String? get name => r'signUpUserProvider';
}

/// See also [signUpUser].
class SignUpUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [signUpUser].
  SignUpUserProvider({
    required Auth userInfo,
  }) : this._internal(
          (ref) => signUpUser(
            ref as SignUpUserRef,
            userInfo: userInfo,
          ),
          from: signUpUserProvider,
          name: r'signUpUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$signUpUserHash,
          dependencies: SignUpUserFamily._dependencies,
          allTransitiveDependencies:
              SignUpUserFamily._allTransitiveDependencies,
          userInfo: userInfo,
        );

  SignUpUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userInfo,
  }) : super.internal();

  final Auth userInfo;

  @override
  Override overrideWith(
    FutureOr<void> Function(SignUpUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SignUpUserProvider._internal(
        (ref) => create(ref as SignUpUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userInfo: userInfo,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SignUpUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SignUpUserProvider && other.userInfo == userInfo;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userInfo.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SignUpUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userInfo` of this provider.
  Auth get userInfo;
}

class _SignUpUserProviderElement extends AutoDisposeFutureProviderElement<void>
    with SignUpUserRef {
  _SignUpUserProviderElement(super.provider);

  @override
  Auth get userInfo => (origin as SignUpUserProvider).userInfo;
}

String _$googleSignInHash() => r'2cc9eb8bc975f5c0cc6a97c76b931bacff1d791c';

/// See also [googleSignIn].
@ProviderFor(googleSignIn)
final googleSignInProvider = AutoDisposeFutureProvider<User?>.internal(
  googleSignIn,
  name: r'googleSignInProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$googleSignInHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GoogleSignInRef = AutoDisposeFutureProviderRef<User?>;
String _$signUpAnonymouslyHash() => r'1c7b505c25473511534a2c88895d162678b123ca';

/// See also [signUpAnonymously].
@ProviderFor(signUpAnonymously)
final signUpAnonymouslyProvider = AutoDisposeFutureProvider<User>.internal(
  signUpAnonymously,
  name: r'signUpAnonymouslyProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$signUpAnonymouslyHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SignUpAnonymouslyRef = AutoDisposeFutureProviderRef<User>;
String _$signOutHash() => r'4b4ce016ca8d25c7c9cd0cb3e727c235bf22742a';

/// See also [signOut].
@ProviderFor(signOut)
final signOutProvider = AutoDisposeFutureProvider<void>.internal(
  signOut,
  name: r'signOutProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$signOutHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef SignOutRef = AutoDisposeFutureProviderRef<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
