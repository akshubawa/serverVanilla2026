// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$checkAdminUserHash() => r'aea261fac107b0d13272461f6fca2cdeef3397fd';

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

/// See also [checkAdminUser].
@ProviderFor(checkAdminUser)
const checkAdminUserProvider = CheckAdminUserFamily();

/// See also [checkAdminUser].
class CheckAdminUserFamily extends Family<AsyncValue<bool>> {
  /// See also [checkAdminUser].
  const CheckAdminUserFamily();

  /// See also [checkAdminUser].
  CheckAdminUserProvider call({
    required String userId,
  }) {
    return CheckAdminUserProvider(
      userId: userId,
    );
  }

  @override
  CheckAdminUserProvider getProviderOverride(
    covariant CheckAdminUserProvider provider,
  ) {
    return call(
      userId: provider.userId,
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
  String? get name => r'checkAdminUserProvider';
}

/// See also [checkAdminUser].
class CheckAdminUserProvider extends AutoDisposeFutureProvider<bool> {
  /// See also [checkAdminUser].
  CheckAdminUserProvider({
    required String userId,
  }) : this._internal(
          (ref) => checkAdminUser(
            ref as CheckAdminUserRef,
            userId: userId,
          ),
          from: checkAdminUserProvider,
          name: r'checkAdminUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$checkAdminUserHash,
          dependencies: CheckAdminUserFamily._dependencies,
          allTransitiveDependencies:
              CheckAdminUserFamily._allTransitiveDependencies,
          userId: userId,
        );

  CheckAdminUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  Override overrideWith(
    FutureOr<bool> Function(CheckAdminUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CheckAdminUserProvider._internal(
        (ref) => create(ref as CheckAdminUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<bool> createElement() {
    return _CheckAdminUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckAdminUserProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CheckAdminUserRef on AutoDisposeFutureProviderRef<bool> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _CheckAdminUserProviderElement
    extends AutoDisposeFutureProviderElement<bool> with CheckAdminUserRef {
  _CheckAdminUserProviderElement(super.provider);

  @override
  String get userId => (origin as CheckAdminUserProvider).userId;
}

String _$checkIsOpenAiHash() => r'e31d61f7c0fc2c305a1a69c9ef61f7a50bfb1a12';

/// See also [checkIsOpenAi].
@ProviderFor(checkIsOpenAi)
final checkIsOpenAiProvider = AutoDisposeFutureProvider<bool>.internal(
  checkIsOpenAi,
  name: r'checkIsOpenAiProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$checkIsOpenAiHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CheckIsOpenAiRef = AutoDisposeFutureProviderRef<bool>;
String _$checkHomeUserHash() => r'd980d21cb3c2d6cf5da23cde2aaa1c9319252153';

/// See also [checkHomeUser].
@ProviderFor(checkHomeUser)
const checkHomeUserProvider = CheckHomeUserFamily();

/// See also [checkHomeUser].
class CheckHomeUserFamily extends Family<AsyncValue<bool>> {
  /// See also [checkHomeUser].
  const CheckHomeUserFamily();

  /// See also [checkHomeUser].
  CheckHomeUserProvider call({
    required String userId,
  }) {
    return CheckHomeUserProvider(
      userId: userId,
    );
  }

  @override
  CheckHomeUserProvider getProviderOverride(
    covariant CheckHomeUserProvider provider,
  ) {
    return call(
      userId: provider.userId,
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
  String? get name => r'checkHomeUserProvider';
}

/// See also [checkHomeUser].
class CheckHomeUserProvider extends AutoDisposeFutureProvider<bool> {
  /// See also [checkHomeUser].
  CheckHomeUserProvider({
    required String userId,
  }) : this._internal(
          (ref) => checkHomeUser(
            ref as CheckHomeUserRef,
            userId: userId,
          ),
          from: checkHomeUserProvider,
          name: r'checkHomeUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$checkHomeUserHash,
          dependencies: CheckHomeUserFamily._dependencies,
          allTransitiveDependencies:
              CheckHomeUserFamily._allTransitiveDependencies,
          userId: userId,
        );

  CheckHomeUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  Override overrideWith(
    FutureOr<bool> Function(CheckHomeUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CheckHomeUserProvider._internal(
        (ref) => create(ref as CheckHomeUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<bool> createElement() {
    return _CheckHomeUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckHomeUserProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CheckHomeUserRef on AutoDisposeFutureProviderRef<bool> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _CheckHomeUserProviderElement
    extends AutoDisposeFutureProviderElement<bool> with CheckHomeUserRef {
  _CheckHomeUserProviderElement(super.provider);

  @override
  String get userId => (origin as CheckHomeUserProvider).userId;
}

String _$checkHomeUserDataHash() => r'8410b6015abdf3c727492433be847c3aaa7a6071';

/// See also [checkHomeUserData].
@ProviderFor(checkHomeUserData)
const checkHomeUserDataProvider = CheckHomeUserDataFamily();

/// See also [checkHomeUserData].
class CheckHomeUserDataFamily extends Family<AsyncValue<bool>> {
  /// See also [checkHomeUserData].
  const CheckHomeUserDataFamily();

  /// See also [checkHomeUserData].
  CheckHomeUserDataProvider call({
    required String userDataId,
  }) {
    return CheckHomeUserDataProvider(
      userDataId: userDataId,
    );
  }

  @override
  CheckHomeUserDataProvider getProviderOverride(
    covariant CheckHomeUserDataProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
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
  String? get name => r'checkHomeUserDataProvider';
}

/// See also [checkHomeUserData].
class CheckHomeUserDataProvider extends AutoDisposeFutureProvider<bool> {
  /// See also [checkHomeUserData].
  CheckHomeUserDataProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => checkHomeUserData(
            ref as CheckHomeUserDataRef,
            userDataId: userDataId,
          ),
          from: checkHomeUserDataProvider,
          name: r'checkHomeUserDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$checkHomeUserDataHash,
          dependencies: CheckHomeUserDataFamily._dependencies,
          allTransitiveDependencies:
              CheckHomeUserDataFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  CheckHomeUserDataProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
  }) : super.internal();

  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<bool> Function(CheckHomeUserDataRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: CheckHomeUserDataProvider._internal(
        (ref) => create(ref as CheckHomeUserDataRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<bool> createElement() {
    return _CheckHomeUserDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is CheckHomeUserDataProvider && other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin CheckHomeUserDataRef on AutoDisposeFutureProviderRef<bool> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _CheckHomeUserDataProviderElement
    extends AutoDisposeFutureProviderElement<bool> with CheckHomeUserDataRef {
  _CheckHomeUserDataProviderElement(super.provider);

  @override
  String get userDataId => (origin as CheckHomeUserDataProvider).userDataId;
}

String _$removeUserIdFromAdminUserHash() =>
    r'ba4e00cd4c615d572881cd7413e71fd0906d560b';

/// See also [removeUserIdFromAdminUser].
@ProviderFor(removeUserIdFromAdminUser)
const removeUserIdFromAdminUserProvider = RemoveUserIdFromAdminUserFamily();

/// See also [removeUserIdFromAdminUser].
class RemoveUserIdFromAdminUserFamily extends Family<AsyncValue<void>> {
  /// See also [removeUserIdFromAdminUser].
  const RemoveUserIdFromAdminUserFamily();

  /// See also [removeUserIdFromAdminUser].
  RemoveUserIdFromAdminUserProvider call({
    required String removeUserId,
  }) {
    return RemoveUserIdFromAdminUserProvider(
      removeUserId: removeUserId,
    );
  }

  @override
  RemoveUserIdFromAdminUserProvider getProviderOverride(
    covariant RemoveUserIdFromAdminUserProvider provider,
  ) {
    return call(
      removeUserId: provider.removeUserId,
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
  String? get name => r'removeUserIdFromAdminUserProvider';
}

/// See also [removeUserIdFromAdminUser].
class RemoveUserIdFromAdminUserProvider
    extends AutoDisposeFutureProvider<void> {
  /// See also [removeUserIdFromAdminUser].
  RemoveUserIdFromAdminUserProvider({
    required String removeUserId,
  }) : this._internal(
          (ref) => removeUserIdFromAdminUser(
            ref as RemoveUserIdFromAdminUserRef,
            removeUserId: removeUserId,
          ),
          from: removeUserIdFromAdminUserProvider,
          name: r'removeUserIdFromAdminUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$removeUserIdFromAdminUserHash,
          dependencies: RemoveUserIdFromAdminUserFamily._dependencies,
          allTransitiveDependencies:
              RemoveUserIdFromAdminUserFamily._allTransitiveDependencies,
          removeUserId: removeUserId,
        );

  RemoveUserIdFromAdminUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.removeUserId,
  }) : super.internal();

  final String removeUserId;

  @override
  Override overrideWith(
    FutureOr<void> Function(RemoveUserIdFromAdminUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RemoveUserIdFromAdminUserProvider._internal(
        (ref) => create(ref as RemoveUserIdFromAdminUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        removeUserId: removeUserId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _RemoveUserIdFromAdminUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RemoveUserIdFromAdminUserProvider &&
        other.removeUserId == removeUserId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, removeUserId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RemoveUserIdFromAdminUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `removeUserId` of this provider.
  String get removeUserId;
}

class _RemoveUserIdFromAdminUserProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with RemoveUserIdFromAdminUserRef {
  _RemoveUserIdFromAdminUserProviderElement(super.provider);

  @override
  String get removeUserId =>
      (origin as RemoveUserIdFromAdminUserProvider).removeUserId;
}

String _$getHomeUserDataIdHash() => r'0ff7c2618d79b41f96fa6d8dc0826876c2a5ff57';

/// See also [getHomeUserDataId].
@ProviderFor(getHomeUserDataId)
final getHomeUserDataIdProvider = AutoDisposeFutureProvider<String>.internal(
  getHomeUserDataId,
  name: r'getHomeUserDataIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getHomeUserDataIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetHomeUserDataIdRef = AutoDisposeFutureProviderRef<String>;
String _$getUserTypesFromSettingsHash() =>
    r'a57a8faceadd3bf4f2f174eac407222969575f40';

/// See also [getUserTypesFromSettings].
@ProviderFor(getUserTypesFromSettings)
final getUserTypesFromSettingsProvider =
    AutoDisposeFutureProvider<List<String>>.internal(
  getUserTypesFromSettings,
  name: r'getUserTypesFromSettingsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getUserTypesFromSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetUserTypesFromSettingsRef
    = AutoDisposeFutureProviderRef<List<String>>;
String _$addUserIdToAdminUserHash() =>
    r'bd76007e2b8b6a864fb95a4a869e904451df6ab3';

/// See also [addUserIdToAdminUser].
@ProviderFor(addUserIdToAdminUser)
const addUserIdToAdminUserProvider = AddUserIdToAdminUserFamily();

/// See also [addUserIdToAdminUser].
class AddUserIdToAdminUserFamily extends Family<AsyncValue<void>> {
  /// See also [addUserIdToAdminUser].
  const AddUserIdToAdminUserFamily();

  /// See also [addUserIdToAdminUser].
  AddUserIdToAdminUserProvider call({
    required String userId,
  }) {
    return AddUserIdToAdminUserProvider(
      userId: userId,
    );
  }

  @override
  AddUserIdToAdminUserProvider getProviderOverride(
    covariant AddUserIdToAdminUserProvider provider,
  ) {
    return call(
      userId: provider.userId,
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
  String? get name => r'addUserIdToAdminUserProvider';
}

/// See also [addUserIdToAdminUser].
class AddUserIdToAdminUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [addUserIdToAdminUser].
  AddUserIdToAdminUserProvider({
    required String userId,
  }) : this._internal(
          (ref) => addUserIdToAdminUser(
            ref as AddUserIdToAdminUserRef,
            userId: userId,
          ),
          from: addUserIdToAdminUserProvider,
          name: r'addUserIdToAdminUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addUserIdToAdminUserHash,
          dependencies: AddUserIdToAdminUserFamily._dependencies,
          allTransitiveDependencies:
              AddUserIdToAdminUserFamily._allTransitiveDependencies,
          userId: userId,
        );

  AddUserIdToAdminUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  Override overrideWith(
    FutureOr<void> Function(AddUserIdToAdminUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddUserIdToAdminUserProvider._internal(
        (ref) => create(ref as AddUserIdToAdminUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _AddUserIdToAdminUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddUserIdToAdminUserProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddUserIdToAdminUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _AddUserIdToAdminUserProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with AddUserIdToAdminUserRef {
  _AddUserIdToAdminUserProviderElement(super.provider);

  @override
  String get userId => (origin as AddUserIdToAdminUserProvider).userId;
}

String _$updateHomeUserHash() => r'ed2a539b06e369b2f8a13d0aabfb23ba50a08882';

/// See also [updateHomeUser].
@ProviderFor(updateHomeUser)
const updateHomeUserProvider = UpdateHomeUserFamily();

/// See also [updateHomeUser].
class UpdateHomeUserFamily extends Family<AsyncValue<void>> {
  /// See also [updateHomeUser].
  const UpdateHomeUserFamily();

  /// See also [updateHomeUser].
  UpdateHomeUserProvider call({
    required String userId,
  }) {
    return UpdateHomeUserProvider(
      userId: userId,
    );
  }

  @override
  UpdateHomeUserProvider getProviderOverride(
    covariant UpdateHomeUserProvider provider,
  ) {
    return call(
      userId: provider.userId,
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
  String? get name => r'updateHomeUserProvider';
}

/// See also [updateHomeUser].
class UpdateHomeUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateHomeUser].
  UpdateHomeUserProvider({
    required String userId,
  }) : this._internal(
          (ref) => updateHomeUser(
            ref as UpdateHomeUserRef,
            userId: userId,
          ),
          from: updateHomeUserProvider,
          name: r'updateHomeUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateHomeUserHash,
          dependencies: UpdateHomeUserFamily._dependencies,
          allTransitiveDependencies:
              UpdateHomeUserFamily._allTransitiveDependencies,
          userId: userId,
        );

  UpdateHomeUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
  }) : super.internal();

  final String userId;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateHomeUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateHomeUserProvider._internal(
        (ref) => create(ref as UpdateHomeUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateHomeUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateHomeUserProvider && other.userId == userId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateHomeUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _UpdateHomeUserProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateHomeUserRef {
  _UpdateHomeUserProviderElement(super.provider);

  @override
  String get userId => (origin as UpdateHomeUserProvider).userId;
}

String _$updateHomeUserDataIdHash() =>
    r'0c9efe424e54ce16403ee7e2e500b0551c5fef87';

/// See also [updateHomeUserDataId].
@ProviderFor(updateHomeUserDataId)
const updateHomeUserDataIdProvider = UpdateHomeUserDataIdFamily();

/// See also [updateHomeUserDataId].
class UpdateHomeUserDataIdFamily extends Family<AsyncValue<void>> {
  /// See also [updateHomeUserDataId].
  const UpdateHomeUserDataIdFamily();

  /// See also [updateHomeUserDataId].
  UpdateHomeUserDataIdProvider call({
    required String userId,
    required String userDataId,
    required String userName,
  }) {
    return UpdateHomeUserDataIdProvider(
      userId: userId,
      userDataId: userDataId,
      userName: userName,
    );
  }

  @override
  UpdateHomeUserDataIdProvider getProviderOverride(
    covariant UpdateHomeUserDataIdProvider provider,
  ) {
    return call(
      userId: provider.userId,
      userDataId: provider.userDataId,
      userName: provider.userName,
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
  String? get name => r'updateHomeUserDataIdProvider';
}

/// See also [updateHomeUserDataId].
class UpdateHomeUserDataIdProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateHomeUserDataId].
  UpdateHomeUserDataIdProvider({
    required String userId,
    required String userDataId,
    required String userName,
  }) : this._internal(
          (ref) => updateHomeUserDataId(
            ref as UpdateHomeUserDataIdRef,
            userId: userId,
            userDataId: userDataId,
            userName: userName,
          ),
          from: updateHomeUserDataIdProvider,
          name: r'updateHomeUserDataIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateHomeUserDataIdHash,
          dependencies: UpdateHomeUserDataIdFamily._dependencies,
          allTransitiveDependencies:
              UpdateHomeUserDataIdFamily._allTransitiveDependencies,
          userId: userId,
          userDataId: userDataId,
          userName: userName,
        );

  UpdateHomeUserDataIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.userDataId,
    required this.userName,
  }) : super.internal();

  final String userId;
  final String userDataId;
  final String userName;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateHomeUserDataIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateHomeUserDataIdProvider._internal(
        (ref) => create(ref as UpdateHomeUserDataIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        userDataId: userDataId,
        userName: userName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateHomeUserDataIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateHomeUserDataIdProvider &&
        other.userId == userId &&
        other.userDataId == userDataId &&
        other.userName == userName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, userName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateHomeUserDataIdRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `userName` of this provider.
  String get userName;
}

class _UpdateHomeUserDataIdProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with UpdateHomeUserDataIdRef {
  _UpdateHomeUserDataIdProviderElement(super.provider);

  @override
  String get userId => (origin as UpdateHomeUserDataIdProvider).userId;
  @override
  String get userDataId => (origin as UpdateHomeUserDataIdProvider).userDataId;
  @override
  String get userName => (origin as UpdateHomeUserDataIdProvider).userName;
}

String _$streamFeaturedDataHash() =>
    r'43cd5760a48b5ce38cf49cfb8e49ffd87796db1d';

/// See also [streamFeaturedData].
@ProviderFor(streamFeaturedData)
final streamFeaturedDataProvider = AutoDisposeStreamProvider<dynamic>.internal(
  streamFeaturedData,
  name: r'streamFeaturedDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamFeaturedDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamFeaturedDataRef = AutoDisposeStreamProviderRef<dynamic>;
String _$streamCategoryDataHash() =>
    r'669ab50d36a93265954c0d8887f5ee47a786bcfe';

/// See also [streamCategoryData].
@ProviderFor(streamCategoryData)
final streamCategoryDataProvider = AutoDisposeStreamProvider<dynamic>.internal(
  streamCategoryData,
  name: r'streamCategoryDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamCategoryDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamCategoryDataRef = AutoDisposeStreamProviderRef<dynamic>;
String _$streamTrySayingDataHash() =>
    r'79c160b496509065105b89af3a426ff5c14546d2';

/// See also [streamTrySayingData].
@ProviderFor(streamTrySayingData)
final streamTrySayingDataProvider = AutoDisposeStreamProvider<dynamic>.internal(
  streamTrySayingData,
  name: r'streamTrySayingDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamTrySayingDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamTrySayingDataRef = AutoDisposeStreamProviderRef<dynamic>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
