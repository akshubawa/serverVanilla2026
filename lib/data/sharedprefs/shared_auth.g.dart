// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shared_auth.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$saveUserHash() => r'3b451d55033f2a50a095cde284e9988bd719fcbd';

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

/// See also [saveUser].
@ProviderFor(saveUser)
const saveUserProvider = SaveUserFamily();

/// See also [saveUser].
class SaveUserFamily extends Family<AsyncValue<void>> {
  /// See also [saveUser].
  const SaveUserFamily();

  /// See also [saveUser].
  SaveUserProvider call(
    String currentUser,
  ) {
    return SaveUserProvider(
      currentUser,
    );
  }

  @override
  SaveUserProvider getProviderOverride(
    covariant SaveUserProvider provider,
  ) {
    return call(
      provider.currentUser,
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
  String? get name => r'saveUserProvider';
}

/// See also [saveUser].
class SaveUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [saveUser].
  SaveUserProvider(
    String currentUser,
  ) : this._internal(
          (ref) => saveUser(
            ref as SaveUserRef,
            currentUser,
          ),
          from: saveUserProvider,
          name: r'saveUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$saveUserHash,
          dependencies: SaveUserFamily._dependencies,
          allTransitiveDependencies: SaveUserFamily._allTransitiveDependencies,
          currentUser: currentUser,
        );

  SaveUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.currentUser,
  }) : super.internal();

  final String currentUser;

  @override
  Override overrideWith(
    FutureOr<void> Function(SaveUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SaveUserProvider._internal(
        (ref) => create(ref as SaveUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        currentUser: currentUser,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SaveUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SaveUserProvider && other.currentUser == currentUser;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, currentUser.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SaveUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `currentUser` of this provider.
  String get currentUser;
}

class _SaveUserProviderElement extends AutoDisposeFutureProviderElement<void>
    with SaveUserRef {
  _SaveUserProviderElement(super.provider);

  @override
  String get currentUser => (origin as SaveUserProvider).currentUser;
}

String _$saveLanguageHash() => r'43a5d131e87b84f94e1447b2f445eb6b4d54ad60';

/// See also [saveLanguage].
@ProviderFor(saveLanguage)
const saveLanguageProvider = SaveLanguageFamily();

/// See also [saveLanguage].
class SaveLanguageFamily extends Family<AsyncValue<void>> {
  /// See also [saveLanguage].
  const SaveLanguageFamily();

  /// See also [saveLanguage].
  SaveLanguageProvider call(
    Locale selectedLocale,
  ) {
    return SaveLanguageProvider(
      selectedLocale,
    );
  }

  @override
  SaveLanguageProvider getProviderOverride(
    covariant SaveLanguageProvider provider,
  ) {
    return call(
      provider.selectedLocale,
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
  String? get name => r'saveLanguageProvider';
}

/// See also [saveLanguage].
class SaveLanguageProvider extends AutoDisposeFutureProvider<void> {
  /// See also [saveLanguage].
  SaveLanguageProvider(
    Locale selectedLocale,
  ) : this._internal(
          (ref) => saveLanguage(
            ref as SaveLanguageRef,
            selectedLocale,
          ),
          from: saveLanguageProvider,
          name: r'saveLanguageProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$saveLanguageHash,
          dependencies: SaveLanguageFamily._dependencies,
          allTransitiveDependencies:
              SaveLanguageFamily._allTransitiveDependencies,
          selectedLocale: selectedLocale,
        );

  SaveLanguageProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.selectedLocale,
  }) : super.internal();

  final Locale selectedLocale;

  @override
  Override overrideWith(
    FutureOr<void> Function(SaveLanguageRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SaveLanguageProvider._internal(
        (ref) => create(ref as SaveLanguageRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        selectedLocale: selectedLocale,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SaveLanguageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SaveLanguageProvider &&
        other.selectedLocale == selectedLocale;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, selectedLocale.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SaveLanguageRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `selectedLocale` of this provider.
  Locale get selectedLocale;
}

class _SaveLanguageProviderElement
    extends AutoDisposeFutureProviderElement<void> with SaveLanguageRef {
  _SaveLanguageProviderElement(super.provider);

  @override
  Locale get selectedLocale => (origin as SaveLanguageProvider).selectedLocale;
}

String _$getLanguageHash() => r'a68f0caf37fc9fd50cff9e555d9ff96cd603f41e';

/// See also [getLanguage].
@ProviderFor(getLanguage)
final getLanguageProvider = AutoDisposeFutureProvider<Locale>.internal(
  getLanguage,
  name: r'getLanguageProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getLanguageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetLanguageRef = AutoDisposeFutureProviderRef<Locale>;
String _$saveLanguageCodeHash() => r'1135540fd5189ad0b2d031d79bb7cff7a35a53ee';

/// See also [saveLanguageCode].
@ProviderFor(saveLanguageCode)
const saveLanguageCodeProvider = SaveLanguageCodeFamily();

/// See also [saveLanguageCode].
class SaveLanguageCodeFamily extends Family<AsyncValue<void>> {
  /// See also [saveLanguageCode].
  const SaveLanguageCodeFamily();

  /// See also [saveLanguageCode].
  SaveLanguageCodeProvider call(
    String languageCode,
  ) {
    return SaveLanguageCodeProvider(
      languageCode,
    );
  }

  @override
  SaveLanguageCodeProvider getProviderOverride(
    covariant SaveLanguageCodeProvider provider,
  ) {
    return call(
      provider.languageCode,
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
  String? get name => r'saveLanguageCodeProvider';
}

/// See also [saveLanguageCode].
class SaveLanguageCodeProvider extends AutoDisposeFutureProvider<void> {
  /// See also [saveLanguageCode].
  SaveLanguageCodeProvider(
    String languageCode,
  ) : this._internal(
          (ref) => saveLanguageCode(
            ref as SaveLanguageCodeRef,
            languageCode,
          ),
          from: saveLanguageCodeProvider,
          name: r'saveLanguageCodeProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$saveLanguageCodeHash,
          dependencies: SaveLanguageCodeFamily._dependencies,
          allTransitiveDependencies:
              SaveLanguageCodeFamily._allTransitiveDependencies,
          languageCode: languageCode,
        );

  SaveLanguageCodeProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.languageCode,
  }) : super.internal();

  final String languageCode;

  @override
  Override overrideWith(
    FutureOr<void> Function(SaveLanguageCodeRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SaveLanguageCodeProvider._internal(
        (ref) => create(ref as SaveLanguageCodeRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        languageCode: languageCode,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SaveLanguageCodeProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SaveLanguageCodeProvider &&
        other.languageCode == languageCode;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, languageCode.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SaveLanguageCodeRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `languageCode` of this provider.
  String get languageCode;
}

class _SaveLanguageCodeProviderElement
    extends AutoDisposeFutureProviderElement<void> with SaveLanguageCodeRef {
  _SaveLanguageCodeProviderElement(super.provider);

  @override
  String get languageCode => (origin as SaveLanguageCodeProvider).languageCode;
}

String _$getLanguageCodeHash() => r'be958a8ea4c3d21270932ec117c32c397fd94985';

/// See also [getLanguageCode].
@ProviderFor(getLanguageCode)
final getLanguageCodeProvider = AutoDisposeFutureProvider<String>.internal(
  getLanguageCode,
  name: r'getLanguageCodeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getLanguageCodeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetLanguageCodeRef = AutoDisposeFutureProviderRef<String>;
String _$setIsAdminHash() => r'849619238e777984ff797344a7b24bf796ed54b5';

/// See also [setIsAdmin].
@ProviderFor(setIsAdmin)
const setIsAdminProvider = SetIsAdminFamily();

/// See also [setIsAdmin].
class SetIsAdminFamily extends Family<AsyncValue<void>> {
  /// See also [setIsAdmin].
  const SetIsAdminFamily();

  /// See also [setIsAdmin].
  SetIsAdminProvider call({
    required bool isAdmin,
  }) {
    return SetIsAdminProvider(
      isAdmin: isAdmin,
    );
  }

  @override
  SetIsAdminProvider getProviderOverride(
    covariant SetIsAdminProvider provider,
  ) {
    return call(
      isAdmin: provider.isAdmin,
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
  String? get name => r'setIsAdminProvider';
}

/// See also [setIsAdmin].
class SetIsAdminProvider extends AutoDisposeFutureProvider<void> {
  /// See also [setIsAdmin].
  SetIsAdminProvider({
    required bool isAdmin,
  }) : this._internal(
          (ref) => setIsAdmin(
            ref as SetIsAdminRef,
            isAdmin: isAdmin,
          ),
          from: setIsAdminProvider,
          name: r'setIsAdminProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$setIsAdminHash,
          dependencies: SetIsAdminFamily._dependencies,
          allTransitiveDependencies:
              SetIsAdminFamily._allTransitiveDependencies,
          isAdmin: isAdmin,
        );

  SetIsAdminProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.isAdmin,
  }) : super.internal();

  final bool isAdmin;

  @override
  Override overrideWith(
    FutureOr<void> Function(SetIsAdminRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SetIsAdminProvider._internal(
        (ref) => create(ref as SetIsAdminRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        isAdmin: isAdmin,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SetIsAdminProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SetIsAdminProvider && other.isAdmin == isAdmin;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, isAdmin.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SetIsAdminRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `isAdmin` of this provider.
  bool get isAdmin;
}

class _SetIsAdminProviderElement extends AutoDisposeFutureProviderElement<void>
    with SetIsAdminRef {
  _SetIsAdminProviderElement(super.provider);

  @override
  bool get isAdmin => (origin as SetIsAdminProvider).isAdmin;
}

String _$getIsAdminHash() => r'57b0d05106fb6cff674c2f43642d0f8ce678f292';

/// See also [getIsAdmin].
@ProviderFor(getIsAdmin)
final getIsAdminProvider = AutoDisposeProvider<bool>.internal(
  getIsAdmin,
  name: r'getIsAdminProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getIsAdminHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetIsAdminRef = AutoDisposeProviderRef<bool>;
String _$clearIsAdminHash() => r'e8150b4df3701bfec8790c5b65035abfb93101b7';

/// See also [clearIsAdmin].
@ProviderFor(clearIsAdmin)
final clearIsAdminProvider = AutoDisposeFutureProvider<bool>.internal(
  clearIsAdmin,
  name: r'clearIsAdminProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$clearIsAdminHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ClearIsAdminRef = AutoDisposeFutureProviderRef<bool>;
String _$getUserHash() => r'47412b07c7860f247185edf6b8ab4b4ed75fec37';

/// See also [getUser].
@ProviderFor(getUser)
final getUserProvider = AutoDisposeProvider<String>.internal(
  getUser,
  name: r'getUserProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getUserHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetUserRef = AutoDisposeProviderRef<String>;
String _$removeUserHash() => r'0947497552fa3025fe9f227e8aac01621e065e48';

/// See also [removeUser].
@ProviderFor(removeUser)
final removeUserProvider = AutoDisposeFutureProvider<bool>.internal(
  removeUser,
  name: r'removeUserProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$removeUserHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RemoveUserRef = AutoDisposeFutureProviderRef<bool>;
String _$clearUserHash() => r'1e55015c5ea6c07016cecf72261e534646bfa38c';

/// See also [clearUser].
@ProviderFor(clearUser)
final clearUserProvider = AutoDisposeFutureProvider<void>.internal(
  clearUser,
  name: r'clearUserProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$clearUserHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ClearUserRef = AutoDisposeFutureProviderRef<void>;
String _$saveUserCollectionHash() =>
    r'29c1d74f76cbf20a791156333091bea2f419de2b';

/// See also [saveUserCollection].
@ProviderFor(saveUserCollection)
const saveUserCollectionProvider = SaveUserCollectionFamily();

/// See also [saveUserCollection].
class SaveUserCollectionFamily extends Family<AsyncValue<void>> {
  /// See also [saveUserCollection].
  const SaveUserCollectionFamily();

  /// See also [saveUserCollection].
  SaveUserCollectionProvider call(
    List<String> currentUserData,
  ) {
    return SaveUserCollectionProvider(
      currentUserData,
    );
  }

  @override
  SaveUserCollectionProvider getProviderOverride(
    covariant SaveUserCollectionProvider provider,
  ) {
    return call(
      provider.currentUserData,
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
  String? get name => r'saveUserCollectionProvider';
}

/// See also [saveUserCollection].
class SaveUserCollectionProvider extends AutoDisposeFutureProvider<void> {
  /// See also [saveUserCollection].
  SaveUserCollectionProvider(
    List<String> currentUserData,
  ) : this._internal(
          (ref) => saveUserCollection(
            ref as SaveUserCollectionRef,
            currentUserData,
          ),
          from: saveUserCollectionProvider,
          name: r'saveUserCollectionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$saveUserCollectionHash,
          dependencies: SaveUserCollectionFamily._dependencies,
          allTransitiveDependencies:
              SaveUserCollectionFamily._allTransitiveDependencies,
          currentUserData: currentUserData,
        );

  SaveUserCollectionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.currentUserData,
  }) : super.internal();

  final List<String> currentUserData;

  @override
  Override overrideWith(
    FutureOr<void> Function(SaveUserCollectionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SaveUserCollectionProvider._internal(
        (ref) => create(ref as SaveUserCollectionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        currentUserData: currentUserData,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SaveUserCollectionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SaveUserCollectionProvider &&
        other.currentUserData == currentUserData;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, currentUserData.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SaveUserCollectionRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `currentUserData` of this provider.
  List<String> get currentUserData;
}

class _SaveUserCollectionProviderElement
    extends AutoDisposeFutureProviderElement<void> with SaveUserCollectionRef {
  _SaveUserCollectionProviderElement(super.provider);

  @override
  List<String> get currentUserData =>
      (origin as SaveUserCollectionProvider).currentUserData;
}

String _$getUserCollectionHash() => r'b95aa68a90ee709f735631d14a5f16f85b538e89';

/// See also [getUserCollection].
@ProviderFor(getUserCollection)
const getUserCollectionProvider = GetUserCollectionFamily();

/// See also [getUserCollection].
class GetUserCollectionFamily extends Family<List<String>> {
  /// See also [getUserCollection].
  const GetUserCollectionFamily();

  /// See also [getUserCollection].
  GetUserCollectionProvider call(
    List<String> currentUserData,
  ) {
    return GetUserCollectionProvider(
      currentUserData,
    );
  }

  @override
  GetUserCollectionProvider getProviderOverride(
    covariant GetUserCollectionProvider provider,
  ) {
    return call(
      provider.currentUserData,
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
  String? get name => r'getUserCollectionProvider';
}

/// See also [getUserCollection].
class GetUserCollectionProvider extends AutoDisposeProvider<List<String>> {
  /// See also [getUserCollection].
  GetUserCollectionProvider(
    List<String> currentUserData,
  ) : this._internal(
          (ref) => getUserCollection(
            ref as GetUserCollectionRef,
            currentUserData,
          ),
          from: getUserCollectionProvider,
          name: r'getUserCollectionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getUserCollectionHash,
          dependencies: GetUserCollectionFamily._dependencies,
          allTransitiveDependencies:
              GetUserCollectionFamily._allTransitiveDependencies,
          currentUserData: currentUserData,
        );

  GetUserCollectionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.currentUserData,
  }) : super.internal();

  final List<String> currentUserData;

  @override
  Override overrideWith(
    List<String> Function(GetUserCollectionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserCollectionProvider._internal(
        (ref) => create(ref as GetUserCollectionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        currentUserData: currentUserData,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<List<String>> createElement() {
    return _GetUserCollectionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserCollectionProvider &&
        other.currentUserData == currentUserData;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, currentUserData.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetUserCollectionRef on AutoDisposeProviderRef<List<String>> {
  /// The parameter `currentUserData` of this provider.
  List<String> get currentUserData;
}

class _GetUserCollectionProviderElement
    extends AutoDisposeProviderElement<List<String>> with GetUserCollectionRef {
  _GetUserCollectionProviderElement(super.provider);

  @override
  List<String> get currentUserData =>
      (origin as GetUserCollectionProvider).currentUserData;
}

String _$removeUserCollectionHash() =>
    r'39e423755a830d40e0745fc104b351a24c16c430';

/// See also [removeUserCollection].
@ProviderFor(removeUserCollection)
final removeUserCollectionProvider = AutoDisposeFutureProvider<bool>.internal(
  removeUserCollection,
  name: r'removeUserCollectionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$removeUserCollectionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RemoveUserCollectionRef = AutoDisposeFutureProviderRef<bool>;
String _$saveUserDataHash() => r'0e5e5dccf3e3897c8fd82ecf29bbd8a252bd64bf';

/// See also [saveUserData].
@ProviderFor(saveUserData)
const saveUserDataProvider = SaveUserDataFamily();

/// See also [saveUserData].
class SaveUserDataFamily extends Family<AsyncValue<void>> {
  /// See also [saveUserData].
  const SaveUserDataFamily();

  /// See also [saveUserData].
  SaveUserDataProvider call(
    List<String> currentUserData,
  ) {
    return SaveUserDataProvider(
      currentUserData,
    );
  }

  @override
  SaveUserDataProvider getProviderOverride(
    covariant SaveUserDataProvider provider,
  ) {
    return call(
      provider.currentUserData,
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
  String? get name => r'saveUserDataProvider';
}

/// See also [saveUserData].
class SaveUserDataProvider extends AutoDisposeFutureProvider<void> {
  /// See also [saveUserData].
  SaveUserDataProvider(
    List<String> currentUserData,
  ) : this._internal(
          (ref) => saveUserData(
            ref as SaveUserDataRef,
            currentUserData,
          ),
          from: saveUserDataProvider,
          name: r'saveUserDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$saveUserDataHash,
          dependencies: SaveUserDataFamily._dependencies,
          allTransitiveDependencies:
              SaveUserDataFamily._allTransitiveDependencies,
          currentUserData: currentUserData,
        );

  SaveUserDataProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.currentUserData,
  }) : super.internal();

  final List<String> currentUserData;

  @override
  Override overrideWith(
    FutureOr<void> Function(SaveUserDataRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SaveUserDataProvider._internal(
        (ref) => create(ref as SaveUserDataRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        currentUserData: currentUserData,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SaveUserDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SaveUserDataProvider &&
        other.currentUserData == currentUserData;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, currentUserData.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SaveUserDataRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `currentUserData` of this provider.
  List<String> get currentUserData;
}

class _SaveUserDataProviderElement
    extends AutoDisposeFutureProviderElement<void> with SaveUserDataRef {
  _SaveUserDataProviderElement(super.provider);

  @override
  List<String> get currentUserData =>
      (origin as SaveUserDataProvider).currentUserData;
}

String _$getCurrentUserDataHash() =>
    r'5a805d2e86099a40050806ac2e9a2784d1a7f21b';

/// See also [getCurrentUserData].
@ProviderFor(getCurrentUserData)
final getCurrentUserDataProvider = AutoDisposeProvider<List<String>>.internal(
  getCurrentUserData,
  name: r'getCurrentUserDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getCurrentUserDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetCurrentUserDataRef = AutoDisposeProviderRef<List<String>>;
String _$removeUserDataHash() => r'fde7b3a9f207e396489f1eb5842cfd6c65056c2f';

/// See also [removeUserData].
@ProviderFor(removeUserData)
final removeUserDataProvider = AutoDisposeFutureProvider<bool>.internal(
  removeUserData,
  name: r'removeUserDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$removeUserDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RemoveUserDataRef = AutoDisposeFutureProviderRef<bool>;
String _$setCurrentUserDataIdHash() =>
    r'0b317c4018e6c70ddd1673aa2fe9a0ffdda5f4c3';

/// See also [setCurrentUserDataId].
@ProviderFor(setCurrentUserDataId)
const setCurrentUserDataIdProvider = SetCurrentUserDataIdFamily();

/// See also [setCurrentUserDataId].
class SetCurrentUserDataIdFamily extends Family<AsyncValue<void>> {
  /// See also [setCurrentUserDataId].
  const SetCurrentUserDataIdFamily();

  /// See also [setCurrentUserDataId].
  SetCurrentUserDataIdProvider call({
    required String currentUserId,
  }) {
    return SetCurrentUserDataIdProvider(
      currentUserId: currentUserId,
    );
  }

  @override
  SetCurrentUserDataIdProvider getProviderOverride(
    covariant SetCurrentUserDataIdProvider provider,
  ) {
    return call(
      currentUserId: provider.currentUserId,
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
  String? get name => r'setCurrentUserDataIdProvider';
}

/// See also [setCurrentUserDataId].
class SetCurrentUserDataIdProvider extends AutoDisposeFutureProvider<void> {
  /// See also [setCurrentUserDataId].
  SetCurrentUserDataIdProvider({
    required String currentUserId,
  }) : this._internal(
          (ref) => setCurrentUserDataId(
            ref as SetCurrentUserDataIdRef,
            currentUserId: currentUserId,
          ),
          from: setCurrentUserDataIdProvider,
          name: r'setCurrentUserDataIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$setCurrentUserDataIdHash,
          dependencies: SetCurrentUserDataIdFamily._dependencies,
          allTransitiveDependencies:
              SetCurrentUserDataIdFamily._allTransitiveDependencies,
          currentUserId: currentUserId,
        );

  SetCurrentUserDataIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.currentUserId,
  }) : super.internal();

  final String currentUserId;

  @override
  Override overrideWith(
    FutureOr<void> Function(SetCurrentUserDataIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: SetCurrentUserDataIdProvider._internal(
        (ref) => create(ref as SetCurrentUserDataIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        currentUserId: currentUserId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _SetCurrentUserDataIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is SetCurrentUserDataIdProvider &&
        other.currentUserId == currentUserId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, currentUserId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin SetCurrentUserDataIdRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `currentUserId` of this provider.
  String get currentUserId;
}

class _SetCurrentUserDataIdProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with SetCurrentUserDataIdRef {
  _SetCurrentUserDataIdProviderElement(super.provider);

  @override
  String get currentUserId =>
      (origin as SetCurrentUserDataIdProvider).currentUserId;
}

String _$getCurrentUserDataIdHash() =>
    r'072c01a5dec532755a975835e15d9ae3369a80ee';

/// See also [getCurrentUserDataId].
@ProviderFor(getCurrentUserDataId)
final getCurrentUserDataIdProvider = AutoDisposeProvider<String>.internal(
  getCurrentUserDataId,
  name: r'getCurrentUserDataIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getCurrentUserDataIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetCurrentUserDataIdRef = AutoDisposeProviderRef<String>;
String _$removeCurrentUserDataIdHash() =>
    r'81b1ea0404dbc8c7827dd8a16f21575291f0c2d0';

/// See also [removeCurrentUserDataId].
@ProviderFor(removeCurrentUserDataId)
final removeCurrentUserDataIdProvider =
    AutoDisposeFutureProvider<bool>.internal(
  removeCurrentUserDataId,
  name: r'removeCurrentUserDataIdProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$removeCurrentUserDataIdHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RemoveCurrentUserDataIdRef = AutoDisposeFutureProviderRef<bool>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
