// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'userdata_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$addUserDataHash() => r'277cd4ec56063a40fdbfbfd0ab6db98d65ef70b0';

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

/// See also [addUserData].
@ProviderFor(addUserData)
const addUserDataProvider = AddUserDataFamily();

/// See also [addUserData].
class AddUserDataFamily extends Family<AsyncValue<String>> {
  /// See also [addUserData].
  const AddUserDataFamily();

  /// See also [addUserData].
  AddUserDataProvider call({
    required UserData userInfo,
  }) {
    return AddUserDataProvider(
      userInfo: userInfo,
    );
  }

  @override
  AddUserDataProvider getProviderOverride(
    covariant AddUserDataProvider provider,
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
  String? get name => r'addUserDataProvider';
}

/// See also [addUserData].
class AddUserDataProvider extends AutoDisposeFutureProvider<String> {
  /// See also [addUserData].
  AddUserDataProvider({
    required UserData userInfo,
  }) : this._internal(
          (ref) => addUserData(
            ref as AddUserDataRef,
            userInfo: userInfo,
          ),
          from: addUserDataProvider,
          name: r'addUserDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addUserDataHash,
          dependencies: AddUserDataFamily._dependencies,
          allTransitiveDependencies:
              AddUserDataFamily._allTransitiveDependencies,
          userInfo: userInfo,
        );

  AddUserDataProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userInfo,
  }) : super.internal();

  final UserData userInfo;

  @override
  Override overrideWith(
    FutureOr<String> Function(AddUserDataRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddUserDataProvider._internal(
        (ref) => create(ref as AddUserDataRef),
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
  AutoDisposeFutureProviderElement<String> createElement() {
    return _AddUserDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddUserDataProvider && other.userInfo == userInfo;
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
mixin AddUserDataRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `userInfo` of this provider.
  UserData get userInfo;
}

class _AddUserDataProviderElement
    extends AutoDisposeFutureProviderElement<String> with AddUserDataRef {
  _AddUserDataProviderElement(super.provider);

  @override
  UserData get userInfo => (origin as AddUserDataProvider).userInfo;
}

String _$getUserDataHash() => r'27c6205d64def2f8b88d6982ad7dab7a64be560a';

/// See also [getUserData].
@ProviderFor(getUserData)
const getUserDataProvider = GetUserDataFamily();

/// See also [getUserData].
class GetUserDataFamily extends Family<AsyncValue<UserData?>> {
  /// See also [getUserData].
  const GetUserDataFamily();

  /// See also [getUserData].
  GetUserDataProvider call({
    required String userId,
  }) {
    return GetUserDataProvider(
      userId: userId,
    );
  }

  @override
  GetUserDataProvider getProviderOverride(
    covariant GetUserDataProvider provider,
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
  String? get name => r'getUserDataProvider';
}

/// See also [getUserData].
class GetUserDataProvider extends AutoDisposeFutureProvider<UserData?> {
  /// See also [getUserData].
  GetUserDataProvider({
    required String userId,
  }) : this._internal(
          (ref) => getUserData(
            ref as GetUserDataRef,
            userId: userId,
          ),
          from: getUserDataProvider,
          name: r'getUserDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getUserDataHash,
          dependencies: GetUserDataFamily._dependencies,
          allTransitiveDependencies:
              GetUserDataFamily._allTransitiveDependencies,
          userId: userId,
        );

  GetUserDataProvider._internal(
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
    FutureOr<UserData?> Function(GetUserDataRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserDataProvider._internal(
        (ref) => create(ref as GetUserDataRef),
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
  AutoDisposeFutureProviderElement<UserData?> createElement() {
    return _GetUserDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserDataProvider && other.userId == userId;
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
mixin GetUserDataRef on AutoDisposeFutureProviderRef<UserData?> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _GetUserDataProviderElement
    extends AutoDisposeFutureProviderElement<UserData?> with GetUserDataRef {
  _GetUserDataProviderElement(super.provider);

  @override
  String get userId => (origin as GetUserDataProvider).userId;
}

String _$updateDescriptionHash() => r'9a507dbe8da8834220005d1a5f82ecc36da041b9';

/// See also [updateDescription].
@ProviderFor(updateDescription)
const updateDescriptionProvider = UpdateDescriptionFamily();

/// See also [updateDescription].
class UpdateDescriptionFamily extends Family<AsyncValue<void>> {
  /// See also [updateDescription].
  const UpdateDescriptionFamily();

  /// See also [updateDescription].
  UpdateDescriptionProvider call({
    required String userId,
    required String description,
  }) {
    return UpdateDescriptionProvider(
      userId: userId,
      description: description,
    );
  }

  @override
  UpdateDescriptionProvider getProviderOverride(
    covariant UpdateDescriptionProvider provider,
  ) {
    return call(
      userId: provider.userId,
      description: provider.description,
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
  String? get name => r'updateDescriptionProvider';
}

/// See also [updateDescription].
class UpdateDescriptionProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateDescription].
  UpdateDescriptionProvider({
    required String userId,
    required String description,
  }) : this._internal(
          (ref) => updateDescription(
            ref as UpdateDescriptionRef,
            userId: userId,
            description: description,
          ),
          from: updateDescriptionProvider,
          name: r'updateDescriptionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateDescriptionHash,
          dependencies: UpdateDescriptionFamily._dependencies,
          allTransitiveDependencies:
              UpdateDescriptionFamily._allTransitiveDependencies,
          userId: userId,
          description: description,
        );

  UpdateDescriptionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.description,
  }) : super.internal();

  final String userId;
  final String description;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateDescriptionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateDescriptionProvider._internal(
        (ref) => create(ref as UpdateDescriptionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        description: description,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateDescriptionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateDescriptionProvider &&
        other.userId == userId &&
        other.description == description;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, description.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateDescriptionRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `description` of this provider.
  String get description;
}

class _UpdateDescriptionProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateDescriptionRef {
  _UpdateDescriptionProviderElement(super.provider);

  @override
  String get userId => (origin as UpdateDescriptionProvider).userId;
  @override
  String get description => (origin as UpdateDescriptionProvider).description;
}

String _$updateKnowledgeBaseHash() =>
    r'6645c027ae30f2e16e5eed5b1679a9ca34db541f';

/// See also [updateKnowledgeBase].
@ProviderFor(updateKnowledgeBase)
const updateKnowledgeBaseProvider = UpdateKnowledgeBaseFamily();

/// See also [updateKnowledgeBase].
class UpdateKnowledgeBaseFamily extends Family<AsyncValue<void>> {
  /// See also [updateKnowledgeBase].
  const UpdateKnowledgeBaseFamily();

  /// See also [updateKnowledgeBase].
  UpdateKnowledgeBaseProvider call({
    required String userDataId,
    required String knowledgeBase,
  }) {
    return UpdateKnowledgeBaseProvider(
      userDataId: userDataId,
      knowledgeBase: knowledgeBase,
    );
  }

  @override
  UpdateKnowledgeBaseProvider getProviderOverride(
    covariant UpdateKnowledgeBaseProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      knowledgeBase: provider.knowledgeBase,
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
  String? get name => r'updateKnowledgeBaseProvider';
}

/// See also [updateKnowledgeBase].
class UpdateKnowledgeBaseProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateKnowledgeBase].
  UpdateKnowledgeBaseProvider({
    required String userDataId,
    required String knowledgeBase,
  }) : this._internal(
          (ref) => updateKnowledgeBase(
            ref as UpdateKnowledgeBaseRef,
            userDataId: userDataId,
            knowledgeBase: knowledgeBase,
          ),
          from: updateKnowledgeBaseProvider,
          name: r'updateKnowledgeBaseProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateKnowledgeBaseHash,
          dependencies: UpdateKnowledgeBaseFamily._dependencies,
          allTransitiveDependencies:
              UpdateKnowledgeBaseFamily._allTransitiveDependencies,
          userDataId: userDataId,
          knowledgeBase: knowledgeBase,
        );

  UpdateKnowledgeBaseProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.knowledgeBase,
  }) : super.internal();

  final String userDataId;
  final String knowledgeBase;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateKnowledgeBaseRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateKnowledgeBaseProvider._internal(
        (ref) => create(ref as UpdateKnowledgeBaseRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        knowledgeBase: knowledgeBase,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateKnowledgeBaseProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateKnowledgeBaseProvider &&
        other.userDataId == userDataId &&
        other.knowledgeBase == knowledgeBase;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, knowledgeBase.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateKnowledgeBaseRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `knowledgeBase` of this provider.
  String get knowledgeBase;
}

class _UpdateKnowledgeBaseProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateKnowledgeBaseRef {
  _UpdateKnowledgeBaseProviderElement(super.provider);

  @override
  String get userDataId => (origin as UpdateKnowledgeBaseProvider).userDataId;
  @override
  String get knowledgeBase =>
      (origin as UpdateKnowledgeBaseProvider).knowledgeBase;
}

String _$updatebackStoryHash() => r'af201b5a815d1b2c485e523798bf7e31ff9faaf8';

/// See also [updatebackStory].
@ProviderFor(updatebackStory)
const updatebackStoryProvider = UpdatebackStoryFamily();

/// See also [updatebackStory].
class UpdatebackStoryFamily extends Family<AsyncValue<void>> {
  /// See also [updatebackStory].
  const UpdatebackStoryFamily();

  /// See also [updatebackStory].
  UpdatebackStoryProvider call({
    required String userId,
    required String backStory,
  }) {
    return UpdatebackStoryProvider(
      userId: userId,
      backStory: backStory,
    );
  }

  @override
  UpdatebackStoryProvider getProviderOverride(
    covariant UpdatebackStoryProvider provider,
  ) {
    return call(
      userId: provider.userId,
      backStory: provider.backStory,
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
  String? get name => r'updatebackStoryProvider';
}

/// See also [updatebackStory].
class UpdatebackStoryProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updatebackStory].
  UpdatebackStoryProvider({
    required String userId,
    required String backStory,
  }) : this._internal(
          (ref) => updatebackStory(
            ref as UpdatebackStoryRef,
            userId: userId,
            backStory: backStory,
          ),
          from: updatebackStoryProvider,
          name: r'updatebackStoryProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updatebackStoryHash,
          dependencies: UpdatebackStoryFamily._dependencies,
          allTransitiveDependencies:
              UpdatebackStoryFamily._allTransitiveDependencies,
          userId: userId,
          backStory: backStory,
        );

  UpdatebackStoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.backStory,
  }) : super.internal();

  final String userId;
  final String backStory;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdatebackStoryRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdatebackStoryProvider._internal(
        (ref) => create(ref as UpdatebackStoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        backStory: backStory,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdatebackStoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdatebackStoryProvider &&
        other.userId == userId &&
        other.backStory == backStory;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, backStory.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdatebackStoryRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `backStory` of this provider.
  String get backStory;
}

class _UpdatebackStoryProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdatebackStoryRef {
  _UpdatebackStoryProviderElement(super.provider);

  @override
  String get userId => (origin as UpdatebackStoryProvider).userId;
  @override
  String get backStory => (origin as UpdatebackStoryProvider).backStory;
}

String _$updatePersonaHash() => r'c6d027a4e2ef1d86308ecb0180c79be656728db8';

/// See also [updatePersona].
@ProviderFor(updatePersona)
const updatePersonaProvider = UpdatePersonaFamily();

/// See also [updatePersona].
class UpdatePersonaFamily extends Family<AsyncValue<void>> {
  /// See also [updatePersona].
  const UpdatePersonaFamily();

  /// See also [updatePersona].
  UpdatePersonaProvider call({
    required String userId,
    required String persona,
  }) {
    return UpdatePersonaProvider(
      userId: userId,
      persona: persona,
    );
  }

  @override
  UpdatePersonaProvider getProviderOverride(
    covariant UpdatePersonaProvider provider,
  ) {
    return call(
      userId: provider.userId,
      persona: provider.persona,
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
  String? get name => r'updatePersonaProvider';
}

/// See also [updatePersona].
class UpdatePersonaProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updatePersona].
  UpdatePersonaProvider({
    required String userId,
    required String persona,
  }) : this._internal(
          (ref) => updatePersona(
            ref as UpdatePersonaRef,
            userId: userId,
            persona: persona,
          ),
          from: updatePersonaProvider,
          name: r'updatePersonaProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updatePersonaHash,
          dependencies: UpdatePersonaFamily._dependencies,
          allTransitiveDependencies:
              UpdatePersonaFamily._allTransitiveDependencies,
          userId: userId,
          persona: persona,
        );

  UpdatePersonaProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.persona,
  }) : super.internal();

  final String userId;
  final String persona;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdatePersonaRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdatePersonaProvider._internal(
        (ref) => create(ref as UpdatePersonaRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        persona: persona,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdatePersonaProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdatePersonaProvider &&
        other.userId == userId &&
        other.persona == persona;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, persona.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdatePersonaRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `persona` of this provider.
  String get persona;
}

class _UpdatePersonaProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdatePersonaRef {
  _UpdatePersonaProviderElement(super.provider);

  @override
  String get userId => (origin as UpdatePersonaProvider).userId;
  @override
  String get persona => (origin as UpdatePersonaProvider).persona;
}

String _$updateTaglineHash() => r'1b5d1265f81f4aaa1907a2e05607a70a27c4fe37';

/// See also [updateTagline].
@ProviderFor(updateTagline)
const updateTaglineProvider = UpdateTaglineFamily();

/// See also [updateTagline].
class UpdateTaglineFamily extends Family<AsyncValue<void>> {
  /// See also [updateTagline].
  const UpdateTaglineFamily();

  /// See also [updateTagline].
  UpdateTaglineProvider call({
    required String userId,
    required String tagLine,
  }) {
    return UpdateTaglineProvider(
      userId: userId,
      tagLine: tagLine,
    );
  }

  @override
  UpdateTaglineProvider getProviderOverride(
    covariant UpdateTaglineProvider provider,
  ) {
    return call(
      userId: provider.userId,
      tagLine: provider.tagLine,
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
  String? get name => r'updateTaglineProvider';
}

/// See also [updateTagline].
class UpdateTaglineProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateTagline].
  UpdateTaglineProvider({
    required String userId,
    required String tagLine,
  }) : this._internal(
          (ref) => updateTagline(
            ref as UpdateTaglineRef,
            userId: userId,
            tagLine: tagLine,
          ),
          from: updateTaglineProvider,
          name: r'updateTaglineProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateTaglineHash,
          dependencies: UpdateTaglineFamily._dependencies,
          allTransitiveDependencies:
              UpdateTaglineFamily._allTransitiveDependencies,
          userId: userId,
          tagLine: tagLine,
        );

  UpdateTaglineProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.tagLine,
  }) : super.internal();

  final String userId;
  final String tagLine;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateTaglineRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateTaglineProvider._internal(
        (ref) => create(ref as UpdateTaglineRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        tagLine: tagLine,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateTaglineProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateTaglineProvider &&
        other.userId == userId &&
        other.tagLine == tagLine;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, tagLine.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateTaglineRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `tagLine` of this provider.
  String get tagLine;
}

class _UpdateTaglineProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateTaglineRef {
  _UpdateTaglineProviderElement(super.provider);

  @override
  String get userId => (origin as UpdateTaglineProvider).userId;
  @override
  String get tagLine => (origin as UpdateTaglineProvider).tagLine;
}

String _$getUserNamesDataHash() => r'3d4abc0a49d5103b55dca427c820928557ccdb08';

/// See also [getUserNamesData].
@ProviderFor(getUserNamesData)
const getUserNamesDataProvider = GetUserNamesDataFamily();

/// See also [getUserNamesData].
class GetUserNamesDataFamily extends Family<AsyncValue<UserData?>> {
  /// See also [getUserNamesData].
  const GetUserNamesDataFamily();

  /// See also [getUserNamesData].
  GetUserNamesDataProvider call({
    required String userName,
  }) {
    return GetUserNamesDataProvider(
      userName: userName,
    );
  }

  @override
  GetUserNamesDataProvider getProviderOverride(
    covariant GetUserNamesDataProvider provider,
  ) {
    return call(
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
  String? get name => r'getUserNamesDataProvider';
}

/// See also [getUserNamesData].
class GetUserNamesDataProvider extends AutoDisposeFutureProvider<UserData?> {
  /// See also [getUserNamesData].
  GetUserNamesDataProvider({
    required String userName,
  }) : this._internal(
          (ref) => getUserNamesData(
            ref as GetUserNamesDataRef,
            userName: userName,
          ),
          from: getUserNamesDataProvider,
          name: r'getUserNamesDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getUserNamesDataHash,
          dependencies: GetUserNamesDataFamily._dependencies,
          allTransitiveDependencies:
              GetUserNamesDataFamily._allTransitiveDependencies,
          userName: userName,
        );

  GetUserNamesDataProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userName,
  }) : super.internal();

  final String userName;

  @override
  Override overrideWith(
    FutureOr<UserData?> Function(GetUserNamesDataRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserNamesDataProvider._internal(
        (ref) => create(ref as GetUserNamesDataRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userName: userName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<UserData?> createElement() {
    return _GetUserNamesDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserNamesDataProvider && other.userName == userName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetUserNamesDataRef on AutoDisposeFutureProviderRef<UserData?> {
  /// The parameter `userName` of this provider.
  String get userName;
}

class _GetUserNamesDataProviderElement
    extends AutoDisposeFutureProviderElement<UserData?>
    with GetUserNamesDataRef {
  _GetUserNamesDataProviderElement(super.provider);

  @override
  String get userName => (origin as GetUserNamesDataProvider).userName;
}

String _$getUserDataUsingUserIdHash() =>
    r'0ff256842dd21f62ed3230e37e32a515a71e6376';

/// See also [getUserDataUsingUserId].
@ProviderFor(getUserDataUsingUserId)
const getUserDataUsingUserIdProvider = GetUserDataUsingUserIdFamily();

/// See also [getUserDataUsingUserId].
class GetUserDataUsingUserIdFamily extends Family<AsyncValue<UserData?>> {
  /// See also [getUserDataUsingUserId].
  const GetUserDataUsingUserIdFamily();

  /// See also [getUserDataUsingUserId].
  GetUserDataUsingUserIdProvider call({
    required String userId,
  }) {
    return GetUserDataUsingUserIdProvider(
      userId: userId,
    );
  }

  @override
  GetUserDataUsingUserIdProvider getProviderOverride(
    covariant GetUserDataUsingUserIdProvider provider,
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
  String? get name => r'getUserDataUsingUserIdProvider';
}

/// See also [getUserDataUsingUserId].
class GetUserDataUsingUserIdProvider
    extends AutoDisposeFutureProvider<UserData?> {
  /// See also [getUserDataUsingUserId].
  GetUserDataUsingUserIdProvider({
    required String userId,
  }) : this._internal(
          (ref) => getUserDataUsingUserId(
            ref as GetUserDataUsingUserIdRef,
            userId: userId,
          ),
          from: getUserDataUsingUserIdProvider,
          name: r'getUserDataUsingUserIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getUserDataUsingUserIdHash,
          dependencies: GetUserDataUsingUserIdFamily._dependencies,
          allTransitiveDependencies:
              GetUserDataUsingUserIdFamily._allTransitiveDependencies,
          userId: userId,
        );

  GetUserDataUsingUserIdProvider._internal(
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
    FutureOr<UserData?> Function(GetUserDataUsingUserIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserDataUsingUserIdProvider._internal(
        (ref) => create(ref as GetUserDataUsingUserIdRef),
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
  AutoDisposeFutureProviderElement<UserData?> createElement() {
    return _GetUserDataUsingUserIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserDataUsingUserIdProvider && other.userId == userId;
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
mixin GetUserDataUsingUserIdRef on AutoDisposeFutureProviderRef<UserData?> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _GetUserDataUsingUserIdProviderElement
    extends AutoDisposeFutureProviderElement<UserData?>
    with GetUserDataUsingUserIdRef {
  _GetUserDataUsingUserIdProviderElement(super.provider);

  @override
  String get userId => (origin as GetUserDataUsingUserIdProvider).userId;
}

String _$getUserDataUsingDataIdHash() =>
    r'7415fe9889a67d0f5228cba7da42531e082b777e';

/// See also [getUserDataUsingDataId].
@ProviderFor(getUserDataUsingDataId)
const getUserDataUsingDataIdProvider = GetUserDataUsingDataIdFamily();

/// See also [getUserDataUsingDataId].
class GetUserDataUsingDataIdFamily extends Family<AsyncValue<UserData?>> {
  /// See also [getUserDataUsingDataId].
  const GetUserDataUsingDataIdFamily();

  /// See also [getUserDataUsingDataId].
  GetUserDataUsingDataIdProvider call({
    required String userDataId,
  }) {
    return GetUserDataUsingDataIdProvider(
      userDataId: userDataId,
    );
  }

  @override
  GetUserDataUsingDataIdProvider getProviderOverride(
    covariant GetUserDataUsingDataIdProvider provider,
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
  String? get name => r'getUserDataUsingDataIdProvider';
}

/// See also [getUserDataUsingDataId].
class GetUserDataUsingDataIdProvider
    extends AutoDisposeFutureProvider<UserData?> {
  /// See also [getUserDataUsingDataId].
  GetUserDataUsingDataIdProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => getUserDataUsingDataId(
            ref as GetUserDataUsingDataIdRef,
            userDataId: userDataId,
          ),
          from: getUserDataUsingDataIdProvider,
          name: r'getUserDataUsingDataIdProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getUserDataUsingDataIdHash,
          dependencies: GetUserDataUsingDataIdFamily._dependencies,
          allTransitiveDependencies:
              GetUserDataUsingDataIdFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  GetUserDataUsingDataIdProvider._internal(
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
    FutureOr<UserData?> Function(GetUserDataUsingDataIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserDataUsingDataIdProvider._internal(
        (ref) => create(ref as GetUserDataUsingDataIdRef),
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
  AutoDisposeFutureProviderElement<UserData?> createElement() {
    return _GetUserDataUsingDataIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserDataUsingDataIdProvider &&
        other.userDataId == userDataId;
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
mixin GetUserDataUsingDataIdRef on AutoDisposeFutureProviderRef<UserData?> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _GetUserDataUsingDataIdProviderElement
    extends AutoDisposeFutureProviderElement<UserData?>
    with GetUserDataUsingDataIdRef {
  _GetUserDataUsingDataIdProviderElement(super.provider);

  @override
  String get userDataId =>
      (origin as GetUserDataUsingDataIdProvider).userDataId;
}

String _$updateUserDataProfileHash() =>
    r'43d4e34e5a751da88e9b5bcafd7fc7d04fb06b19';

/// See also [updateUserDataProfile].
@ProviderFor(updateUserDataProfile)
const updateUserDataProfileProvider = UpdateUserDataProfileFamily();

/// See also [updateUserDataProfile].
class UpdateUserDataProfileFamily extends Family<AsyncValue<void>> {
  /// See also [updateUserDataProfile].
  const UpdateUserDataProfileFamily();

  /// See also [updateUserDataProfile].
  UpdateUserDataProfileProvider call({
    required String userDataId,
    required String userProfileLink,
  }) {
    return UpdateUserDataProfileProvider(
      userDataId: userDataId,
      userProfileLink: userProfileLink,
    );
  }

  @override
  UpdateUserDataProfileProvider getProviderOverride(
    covariant UpdateUserDataProfileProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      userProfileLink: provider.userProfileLink,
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
  String? get name => r'updateUserDataProfileProvider';
}

/// See also [updateUserDataProfile].
class UpdateUserDataProfileProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateUserDataProfile].
  UpdateUserDataProfileProvider({
    required String userDataId,
    required String userProfileLink,
  }) : this._internal(
          (ref) => updateUserDataProfile(
            ref as UpdateUserDataProfileRef,
            userDataId: userDataId,
            userProfileLink: userProfileLink,
          ),
          from: updateUserDataProfileProvider,
          name: r'updateUserDataProfileProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateUserDataProfileHash,
          dependencies: UpdateUserDataProfileFamily._dependencies,
          allTransitiveDependencies:
              UpdateUserDataProfileFamily._allTransitiveDependencies,
          userDataId: userDataId,
          userProfileLink: userProfileLink,
        );

  UpdateUserDataProfileProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.userProfileLink,
  }) : super.internal();

  final String userDataId;
  final String userProfileLink;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateUserDataProfileRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateUserDataProfileProvider._internal(
        (ref) => create(ref as UpdateUserDataProfileRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        userProfileLink: userProfileLink,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateUserDataProfileProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateUserDataProfileProvider &&
        other.userDataId == userDataId &&
        other.userProfileLink == userProfileLink;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, userProfileLink.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateUserDataProfileRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `userProfileLink` of this provider.
  String get userProfileLink;
}

class _UpdateUserDataProfileProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with UpdateUserDataProfileRef {
  _UpdateUserDataProfileProviderElement(super.provider);

  @override
  String get userDataId => (origin as UpdateUserDataProfileProvider).userDataId;
  @override
  String get userProfileLink =>
      (origin as UpdateUserDataProfileProvider).userProfileLink;
}

String _$updateUserNameHash() => r'a6b36ecce356176f51e4c75165a46a2eb0ea5315';

/// See also [updateUserName].
@ProviderFor(updateUserName)
const updateUserNameProvider = UpdateUserNameFamily();

/// See also [updateUserName].
class UpdateUserNameFamily extends Family<AsyncValue<void>> {
  /// See also [updateUserName].
  const UpdateUserNameFamily();

  /// See also [updateUserName].
  UpdateUserNameProvider call({
    required String userdataId,
    required String userName,
  }) {
    return UpdateUserNameProvider(
      userdataId: userdataId,
      userName: userName,
    );
  }

  @override
  UpdateUserNameProvider getProviderOverride(
    covariant UpdateUserNameProvider provider,
  ) {
    return call(
      userdataId: provider.userdataId,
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
  String? get name => r'updateUserNameProvider';
}

/// See also [updateUserName].
class UpdateUserNameProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateUserName].
  UpdateUserNameProvider({
    required String userdataId,
    required String userName,
  }) : this._internal(
          (ref) => updateUserName(
            ref as UpdateUserNameRef,
            userdataId: userdataId,
            userName: userName,
          ),
          from: updateUserNameProvider,
          name: r'updateUserNameProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateUserNameHash,
          dependencies: UpdateUserNameFamily._dependencies,
          allTransitiveDependencies:
              UpdateUserNameFamily._allTransitiveDependencies,
          userdataId: userdataId,
          userName: userName,
        );

  UpdateUserNameProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userdataId,
    required this.userName,
  }) : super.internal();

  final String userdataId;
  final String userName;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateUserNameRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateUserNameProvider._internal(
        (ref) => create(ref as UpdateUserNameRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userdataId: userdataId,
        userName: userName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateUserNameProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateUserNameProvider &&
        other.userdataId == userdataId &&
        other.userName == userName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userdataId.hashCode);
    hash = _SystemHash.combine(hash, userName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateUserNameRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userdataId` of this provider.
  String get userdataId;

  /// The parameter `userName` of this provider.
  String get userName;
}

class _UpdateUserNameProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateUserNameRef {
  _UpdateUserNameProviderElement(super.provider);

  @override
  String get userdataId => (origin as UpdateUserNameProvider).userdataId;
  @override
  String get userName => (origin as UpdateUserNameProvider).userName;
}

String _$rateResponseHash() => r'647cad60fa3af26523a33af16a175b13721f1917';

/// See also [rateResponse].
@ProviderFor(rateResponse)
const rateResponseProvider = RateResponseFamily();

/// See also [rateResponse].
class RateResponseFamily extends Family<AsyncValue<void>> {
  /// See also [rateResponse].
  const RateResponseFamily();

  /// See also [rateResponse].
  RateResponseProvider call({
    required String userId,
    required String chatId,
    required double stars,
  }) {
    return RateResponseProvider(
      userId: userId,
      chatId: chatId,
      stars: stars,
    );
  }

  @override
  RateResponseProvider getProviderOverride(
    covariant RateResponseProvider provider,
  ) {
    return call(
      userId: provider.userId,
      chatId: provider.chatId,
      stars: provider.stars,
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
  String? get name => r'rateResponseProvider';
}

/// See also [rateResponse].
class RateResponseProvider extends AutoDisposeFutureProvider<void> {
  /// See also [rateResponse].
  RateResponseProvider({
    required String userId,
    required String chatId,
    required double stars,
  }) : this._internal(
          (ref) => rateResponse(
            ref as RateResponseRef,
            userId: userId,
            chatId: chatId,
            stars: stars,
          ),
          from: rateResponseProvider,
          name: r'rateResponseProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$rateResponseHash,
          dependencies: RateResponseFamily._dependencies,
          allTransitiveDependencies:
              RateResponseFamily._allTransitiveDependencies,
          userId: userId,
          chatId: chatId,
          stars: stars,
        );

  RateResponseProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.chatId,
    required this.stars,
  }) : super.internal();

  final String userId;
  final String chatId;
  final double stars;

  @override
  Override overrideWith(
    FutureOr<void> Function(RateResponseRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RateResponseProvider._internal(
        (ref) => create(ref as RateResponseRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        chatId: chatId,
        stars: stars,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _RateResponseProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RateResponseProvider &&
        other.userId == userId &&
        other.chatId == chatId &&
        other.stars == stars;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, chatId.hashCode);
    hash = _SystemHash.combine(hash, stars.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RateResponseRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `chatId` of this provider.
  String get chatId;

  /// The parameter `stars` of this provider.
  double get stars;
}

class _RateResponseProviderElement
    extends AutoDisposeFutureProviderElement<void> with RateResponseRef {
  _RateResponseProviderElement(super.provider);

  @override
  String get userId => (origin as RateResponseProvider).userId;
  @override
  String get chatId => (origin as RateResponseProvider).chatId;
  @override
  double get stars => (origin as RateResponseProvider).stars;
}

String _$getAllUserDataHash() => r'de006f269b90b6e603015eb84a31b83b825a06a8';

/// See also [getAllUserData].
@ProviderFor(getAllUserData)
final getAllUserDataProvider =
    AutoDisposeFutureProvider<List<Map<String, dynamic>>>.internal(
  getAllUserData,
  name: r'getAllUserDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getAllUserDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetAllUserDataRef
    = AutoDisposeFutureProviderRef<List<Map<String, dynamic>>>;
String _$fetchUsernamesHash() => r'5fea39d2a620ceae1b8a6e9026d1f2a77713d63c';

/// See also [fetchUsernames].
@ProviderFor(fetchUsernames)
final fetchUsernamesProvider = AutoDisposeFutureProvider<List<String>>.internal(
  fetchUsernames,
  name: r'fetchUsernamesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fetchUsernamesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FetchUsernamesRef = AutoDisposeFutureProviderRef<List<String>>;
String _$isFollowingHash() => r'8734adb0bb4ce4e7135883200b06df084582a893';

/// See also [isFollowing].
@ProviderFor(isFollowing)
const isFollowingProvider = IsFollowingFamily();

/// See also [isFollowing].
class IsFollowingFamily extends Family<AsyncValue<bool>> {
  /// See also [isFollowing].
  const IsFollowingFamily();

  /// See also [isFollowing].
  IsFollowingProvider call({
    required String userDataId,
    required String followingUserDataId,
  }) {
    return IsFollowingProvider(
      userDataId: userDataId,
      followingUserDataId: followingUserDataId,
    );
  }

  @override
  IsFollowingProvider getProviderOverride(
    covariant IsFollowingProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      followingUserDataId: provider.followingUserDataId,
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
  String? get name => r'isFollowingProvider';
}

/// See also [isFollowing].
class IsFollowingProvider extends AutoDisposeFutureProvider<bool> {
  /// See also [isFollowing].
  IsFollowingProvider({
    required String userDataId,
    required String followingUserDataId,
  }) : this._internal(
          (ref) => isFollowing(
            ref as IsFollowingRef,
            userDataId: userDataId,
            followingUserDataId: followingUserDataId,
          ),
          from: isFollowingProvider,
          name: r'isFollowingProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$isFollowingHash,
          dependencies: IsFollowingFamily._dependencies,
          allTransitiveDependencies:
              IsFollowingFamily._allTransitiveDependencies,
          userDataId: userDataId,
          followingUserDataId: followingUserDataId,
        );

  IsFollowingProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.followingUserDataId,
  }) : super.internal();

  final String userDataId;
  final String followingUserDataId;

  @override
  Override overrideWith(
    FutureOr<bool> Function(IsFollowingRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: IsFollowingProvider._internal(
        (ref) => create(ref as IsFollowingRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        followingUserDataId: followingUserDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<bool> createElement() {
    return _IsFollowingProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is IsFollowingProvider &&
        other.userDataId == userDataId &&
        other.followingUserDataId == followingUserDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, followingUserDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin IsFollowingRef on AutoDisposeFutureProviderRef<bool> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `followingUserDataId` of this provider.
  String get followingUserDataId;
}

class _IsFollowingProviderElement extends AutoDisposeFutureProviderElement<bool>
    with IsFollowingRef {
  _IsFollowingProviderElement(super.provider);

  @override
  String get userDataId => (origin as IsFollowingProvider).userDataId;
  @override
  String get followingUserDataId =>
      (origin as IsFollowingProvider).followingUserDataId;
}

String _$followUserHash() => r'e2bf6cbddc281d3ac38de9ef995da6005db5c6dd';

/// See also [followUser].
@ProviderFor(followUser)
const followUserProvider = FollowUserFamily();

/// See also [followUser].
class FollowUserFamily extends Family<AsyncValue<void>> {
  /// See also [followUser].
  const FollowUserFamily();

  /// See also [followUser].
  FollowUserProvider call({
    required String followingUserDataId,
    required String myUserDataId,
  }) {
    return FollowUserProvider(
      followingUserDataId: followingUserDataId,
      myUserDataId: myUserDataId,
    );
  }

  @override
  FollowUserProvider getProviderOverride(
    covariant FollowUserProvider provider,
  ) {
    return call(
      followingUserDataId: provider.followingUserDataId,
      myUserDataId: provider.myUserDataId,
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
  String? get name => r'followUserProvider';
}

/// See also [followUser].
class FollowUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [followUser].
  FollowUserProvider({
    required String followingUserDataId,
    required String myUserDataId,
  }) : this._internal(
          (ref) => followUser(
            ref as FollowUserRef,
            followingUserDataId: followingUserDataId,
            myUserDataId: myUserDataId,
          ),
          from: followUserProvider,
          name: r'followUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$followUserHash,
          dependencies: FollowUserFamily._dependencies,
          allTransitiveDependencies:
              FollowUserFamily._allTransitiveDependencies,
          followingUserDataId: followingUserDataId,
          myUserDataId: myUserDataId,
        );

  FollowUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.followingUserDataId,
    required this.myUserDataId,
  }) : super.internal();

  final String followingUserDataId;
  final String myUserDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(FollowUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FollowUserProvider._internal(
        (ref) => create(ref as FollowUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        followingUserDataId: followingUserDataId,
        myUserDataId: myUserDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _FollowUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FollowUserProvider &&
        other.followingUserDataId == followingUserDataId &&
        other.myUserDataId == myUserDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, followingUserDataId.hashCode);
    hash = _SystemHash.combine(hash, myUserDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FollowUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `followingUserDataId` of this provider.
  String get followingUserDataId;

  /// The parameter `myUserDataId` of this provider.
  String get myUserDataId;
}

class _FollowUserProviderElement extends AutoDisposeFutureProviderElement<void>
    with FollowUserRef {
  _FollowUserProviderElement(super.provider);

  @override
  String get followingUserDataId =>
      (origin as FollowUserProvider).followingUserDataId;
  @override
  String get myUserDataId => (origin as FollowUserProvider).myUserDataId;
}

String _$unfollowUserHash() => r'f8bd9fcbb6050f31a86832e56763f2d047ec4de3';

/// See also [unfollowUser].
@ProviderFor(unfollowUser)
const unfollowUserProvider = UnfollowUserFamily();

/// See also [unfollowUser].
class UnfollowUserFamily extends Family<AsyncValue<void>> {
  /// See also [unfollowUser].
  const UnfollowUserFamily();

  /// See also [unfollowUser].
  UnfollowUserProvider call({
    required String followingUserDataId,
    required String myUserDataId,
  }) {
    return UnfollowUserProvider(
      followingUserDataId: followingUserDataId,
      myUserDataId: myUserDataId,
    );
  }

  @override
  UnfollowUserProvider getProviderOverride(
    covariant UnfollowUserProvider provider,
  ) {
    return call(
      followingUserDataId: provider.followingUserDataId,
      myUserDataId: provider.myUserDataId,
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
  String? get name => r'unfollowUserProvider';
}

/// See also [unfollowUser].
class UnfollowUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [unfollowUser].
  UnfollowUserProvider({
    required String followingUserDataId,
    required String myUserDataId,
  }) : this._internal(
          (ref) => unfollowUser(
            ref as UnfollowUserRef,
            followingUserDataId: followingUserDataId,
            myUserDataId: myUserDataId,
          ),
          from: unfollowUserProvider,
          name: r'unfollowUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$unfollowUserHash,
          dependencies: UnfollowUserFamily._dependencies,
          allTransitiveDependencies:
              UnfollowUserFamily._allTransitiveDependencies,
          followingUserDataId: followingUserDataId,
          myUserDataId: myUserDataId,
        );

  UnfollowUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.followingUserDataId,
    required this.myUserDataId,
  }) : super.internal();

  final String followingUserDataId;
  final String myUserDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(UnfollowUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UnfollowUserProvider._internal(
        (ref) => create(ref as UnfollowUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        followingUserDataId: followingUserDataId,
        myUserDataId: myUserDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UnfollowUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UnfollowUserProvider &&
        other.followingUserDataId == followingUserDataId &&
        other.myUserDataId == myUserDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, followingUserDataId.hashCode);
    hash = _SystemHash.combine(hash, myUserDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UnfollowUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `followingUserDataId` of this provider.
  String get followingUserDataId;

  /// The parameter `myUserDataId` of this provider.
  String get myUserDataId;
}

class _UnfollowUserProviderElement
    extends AutoDisposeFutureProviderElement<void> with UnfollowUserRef {
  _UnfollowUserProviderElement(super.provider);

  @override
  String get followingUserDataId =>
      (origin as UnfollowUserProvider).followingUserDataId;
  @override
  String get myUserDataId => (origin as UnfollowUserProvider).myUserDataId;
}

String _$likedProfileHash() => r'629803ec8fb256c5963d1005a6f624cc94df5b50';

/// See also [likedProfile].
@ProviderFor(likedProfile)
const likedProfileProvider = LikedProfileFamily();

/// See also [likedProfile].
class LikedProfileFamily extends Family<AsyncValue<void>> {
  /// See also [likedProfile].
  const LikedProfileFamily();

  /// See also [likedProfile].
  LikedProfileProvider call({
    required String userDataId,
    required String otherUserDataId,
    bool superLiked = false,
    bool liked = false,
    bool disLiked = false,
  }) {
    return LikedProfileProvider(
      userDataId: userDataId,
      otherUserDataId: otherUserDataId,
      superLiked: superLiked,
      liked: liked,
      disLiked: disLiked,
    );
  }

  @override
  LikedProfileProvider getProviderOverride(
    covariant LikedProfileProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      otherUserDataId: provider.otherUserDataId,
      superLiked: provider.superLiked,
      liked: provider.liked,
      disLiked: provider.disLiked,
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
  String? get name => r'likedProfileProvider';
}

/// See also [likedProfile].
class LikedProfileProvider extends AutoDisposeFutureProvider<void> {
  /// See also [likedProfile].
  LikedProfileProvider({
    required String userDataId,
    required String otherUserDataId,
    bool superLiked = false,
    bool liked = false,
    bool disLiked = false,
  }) : this._internal(
          (ref) => likedProfile(
            ref as LikedProfileRef,
            userDataId: userDataId,
            otherUserDataId: otherUserDataId,
            superLiked: superLiked,
            liked: liked,
            disLiked: disLiked,
          ),
          from: likedProfileProvider,
          name: r'likedProfileProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$likedProfileHash,
          dependencies: LikedProfileFamily._dependencies,
          allTransitiveDependencies:
              LikedProfileFamily._allTransitiveDependencies,
          userDataId: userDataId,
          otherUserDataId: otherUserDataId,
          superLiked: superLiked,
          liked: liked,
          disLiked: disLiked,
        );

  LikedProfileProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.otherUserDataId,
    required this.superLiked,
    required this.liked,
    required this.disLiked,
  }) : super.internal();

  final String userDataId;
  final String otherUserDataId;
  final bool superLiked;
  final bool liked;
  final bool disLiked;

  @override
  Override overrideWith(
    FutureOr<void> Function(LikedProfileRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LikedProfileProvider._internal(
        (ref) => create(ref as LikedProfileRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        otherUserDataId: otherUserDataId,
        superLiked: superLiked,
        liked: liked,
        disLiked: disLiked,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _LikedProfileProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LikedProfileProvider &&
        other.userDataId == userDataId &&
        other.otherUserDataId == otherUserDataId &&
        other.superLiked == superLiked &&
        other.liked == liked &&
        other.disLiked == disLiked;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);
    hash = _SystemHash.combine(hash, superLiked.hashCode);
    hash = _SystemHash.combine(hash, liked.hashCode);
    hash = _SystemHash.combine(hash, disLiked.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin LikedProfileRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;

  /// The parameter `superLiked` of this provider.
  bool get superLiked;

  /// The parameter `liked` of this provider.
  bool get liked;

  /// The parameter `disLiked` of this provider.
  bool get disLiked;
}

class _LikedProfileProviderElement
    extends AutoDisposeFutureProviderElement<void> with LikedProfileRef {
  _LikedProfileProviderElement(super.provider);

  @override
  String get userDataId => (origin as LikedProfileProvider).userDataId;
  @override
  String get otherUserDataId =>
      (origin as LikedProfileProvider).otherUserDataId;
  @override
  bool get superLiked => (origin as LikedProfileProvider).superLiked;
  @override
  bool get liked => (origin as LikedProfileProvider).liked;
  @override
  bool get disLiked => (origin as LikedProfileProvider).disLiked;
}

String _$getLikedStatusHash() => r'4703ff15b7b3fe728e57c34f446d1c5678163e92';

/// See also [getLikedStatus].
@ProviderFor(getLikedStatus)
const getLikedStatusProvider = GetLikedStatusFamily();

/// See also [getLikedStatus].
class GetLikedStatusFamily extends Family<AsyncValue<Map<String, bool>>> {
  /// See also [getLikedStatus].
  const GetLikedStatusFamily();

  /// See also [getLikedStatus].
  GetLikedStatusProvider call({
    required String myUserDataId,
    required String otherUserDataId,
  }) {
    return GetLikedStatusProvider(
      myUserDataId: myUserDataId,
      otherUserDataId: otherUserDataId,
    );
  }

  @override
  GetLikedStatusProvider getProviderOverride(
    covariant GetLikedStatusProvider provider,
  ) {
    return call(
      myUserDataId: provider.myUserDataId,
      otherUserDataId: provider.otherUserDataId,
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
  String? get name => r'getLikedStatusProvider';
}

/// See also [getLikedStatus].
class GetLikedStatusProvider
    extends AutoDisposeFutureProvider<Map<String, bool>> {
  /// See also [getLikedStatus].
  GetLikedStatusProvider({
    required String myUserDataId,
    required String otherUserDataId,
  }) : this._internal(
          (ref) => getLikedStatus(
            ref as GetLikedStatusRef,
            myUserDataId: myUserDataId,
            otherUserDataId: otherUserDataId,
          ),
          from: getLikedStatusProvider,
          name: r'getLikedStatusProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getLikedStatusHash,
          dependencies: GetLikedStatusFamily._dependencies,
          allTransitiveDependencies:
              GetLikedStatusFamily._allTransitiveDependencies,
          myUserDataId: myUserDataId,
          otherUserDataId: otherUserDataId,
        );

  GetLikedStatusProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.myUserDataId,
    required this.otherUserDataId,
  }) : super.internal();

  final String myUserDataId;
  final String otherUserDataId;

  @override
  Override overrideWith(
    FutureOr<Map<String, bool>> Function(GetLikedStatusRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetLikedStatusProvider._internal(
        (ref) => create(ref as GetLikedStatusRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        myUserDataId: myUserDataId,
        otherUserDataId: otherUserDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<String, bool>> createElement() {
    return _GetLikedStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetLikedStatusProvider &&
        other.myUserDataId == myUserDataId &&
        other.otherUserDataId == otherUserDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, myUserDataId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetLikedStatusRef on AutoDisposeFutureProviderRef<Map<String, bool>> {
  /// The parameter `myUserDataId` of this provider.
  String get myUserDataId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;
}

class _GetLikedStatusProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, bool>>
    with GetLikedStatusRef {
  _GetLikedStatusProviderElement(super.provider);

  @override
  String get myUserDataId => (origin as GetLikedStatusProvider).myUserDataId;
  @override
  String get otherUserDataId =>
      (origin as GetLikedStatusProvider).otherUserDataId;
}

String _$deleteUserDataSubcollectionHash() =>
    r'45128e860176b8e2f93917702d98d13035364a99';

/// See also [deleteUserDataSubcollection].
@ProviderFor(deleteUserDataSubcollection)
const deleteUserDataSubcollectionProvider = DeleteUserDataSubcollectionFamily();

/// See also [deleteUserDataSubcollection].
class DeleteUserDataSubcollectionFamily extends Family<AsyncValue<void>> {
  /// See also [deleteUserDataSubcollection].
  const DeleteUserDataSubcollectionFamily();

  /// See also [deleteUserDataSubcollection].
  DeleteUserDataSubcollectionProvider call({
    required String userDataId,
    required String subCollection,
  }) {
    return DeleteUserDataSubcollectionProvider(
      userDataId: userDataId,
      subCollection: subCollection,
    );
  }

  @override
  DeleteUserDataSubcollectionProvider getProviderOverride(
    covariant DeleteUserDataSubcollectionProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      subCollection: provider.subCollection,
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
  String? get name => r'deleteUserDataSubcollectionProvider';
}

/// See also [deleteUserDataSubcollection].
class DeleteUserDataSubcollectionProvider
    extends AutoDisposeFutureProvider<void> {
  /// See also [deleteUserDataSubcollection].
  DeleteUserDataSubcollectionProvider({
    required String userDataId,
    required String subCollection,
  }) : this._internal(
          (ref) => deleteUserDataSubcollection(
            ref as DeleteUserDataSubcollectionRef,
            userDataId: userDataId,
            subCollection: subCollection,
          ),
          from: deleteUserDataSubcollectionProvider,
          name: r'deleteUserDataSubcollectionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deleteUserDataSubcollectionHash,
          dependencies: DeleteUserDataSubcollectionFamily._dependencies,
          allTransitiveDependencies:
              DeleteUserDataSubcollectionFamily._allTransitiveDependencies,
          userDataId: userDataId,
          subCollection: subCollection,
        );

  DeleteUserDataSubcollectionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.subCollection,
  }) : super.internal();

  final String userDataId;
  final String subCollection;

  @override
  Override overrideWith(
    FutureOr<void> Function(DeleteUserDataSubcollectionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeleteUserDataSubcollectionProvider._internal(
        (ref) => create(ref as DeleteUserDataSubcollectionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        subCollection: subCollection,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _DeleteUserDataSubcollectionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteUserDataSubcollectionProvider &&
        other.userDataId == userDataId &&
        other.subCollection == subCollection;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, subCollection.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DeleteUserDataSubcollectionRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `subCollection` of this provider.
  String get subCollection;
}

class _DeleteUserDataSubcollectionProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with DeleteUserDataSubcollectionRef {
  _DeleteUserDataSubcollectionProviderElement(super.provider);

  @override
  String get userDataId =>
      (origin as DeleteUserDataSubcollectionProvider).userDataId;
  @override
  String get subCollection =>
      (origin as DeleteUserDataSubcollectionProvider).subCollection;
}

String _$deleteUserDataHash() => r'5b259d5bf717bc32065e6bd70dcd0ce566d50763';

/// See also [deleteUserData].
@ProviderFor(deleteUserData)
const deleteUserDataProvider = DeleteUserDataFamily();

/// See also [deleteUserData].
class DeleteUserDataFamily extends Family<AsyncValue<void>> {
  /// See also [deleteUserData].
  const DeleteUserDataFamily();

  /// See also [deleteUserData].
  DeleteUserDataProvider call({
    required String userDataId,
  }) {
    return DeleteUserDataProvider(
      userDataId: userDataId,
    );
  }

  @override
  DeleteUserDataProvider getProviderOverride(
    covariant DeleteUserDataProvider provider,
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
  String? get name => r'deleteUserDataProvider';
}

/// See also [deleteUserData].
class DeleteUserDataProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deleteUserData].
  DeleteUserDataProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => deleteUserData(
            ref as DeleteUserDataRef,
            userDataId: userDataId,
          ),
          from: deleteUserDataProvider,
          name: r'deleteUserDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deleteUserDataHash,
          dependencies: DeleteUserDataFamily._dependencies,
          allTransitiveDependencies:
              DeleteUserDataFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  DeleteUserDataProvider._internal(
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
    FutureOr<void> Function(DeleteUserDataRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeleteUserDataProvider._internal(
        (ref) => create(ref as DeleteUserDataRef),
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
  AutoDisposeFutureProviderElement<void> createElement() {
    return _DeleteUserDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteUserDataProvider && other.userDataId == userDataId;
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
mixin DeleteUserDataRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _DeleteUserDataProviderElement
    extends AutoDisposeFutureProviderElement<void> with DeleteUserDataRef {
  _DeleteUserDataProviderElement(super.provider);

  @override
  String get userDataId => (origin as DeleteUserDataProvider).userDataId;
}

String _$streamAllUsersDataHash() =>
    r'26b62fae885d5ede89d34339ca37b805b2107b8c';

/// See also [streamAllUsersData].
@ProviderFor(streamAllUsersData)
final streamAllUsersDataProvider =
    AutoDisposeStreamProvider<List<Map<String, dynamic>>>.internal(
  streamAllUsersData,
  name: r'streamAllUsersDataProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamAllUsersDataHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamAllUsersDataRef
    = AutoDisposeStreamProviderRef<List<Map<String, dynamic>>>;
String _$streamMyUsersDataHash() => r'484224d6912fa6a3787efaa903674508c8b7779b';

/// See also [streamMyUsersData].
@ProviderFor(streamMyUsersData)
const streamMyUsersDataProvider = StreamMyUsersDataFamily();

/// See also [streamMyUsersData].
class StreamMyUsersDataFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [streamMyUsersData].
  const StreamMyUsersDataFamily();

  /// See also [streamMyUsersData].
  StreamMyUsersDataProvider call({
    required List<String> userDataList,
  }) {
    return StreamMyUsersDataProvider(
      userDataList: userDataList,
    );
  }

  @override
  StreamMyUsersDataProvider getProviderOverride(
    covariant StreamMyUsersDataProvider provider,
  ) {
    return call(
      userDataList: provider.userDataList,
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
  String? get name => r'streamMyUsersDataProvider';
}

/// See also [streamMyUsersData].
class StreamMyUsersDataProvider
    extends AutoDisposeStreamProvider<List<Map<String, dynamic>>> {
  /// See also [streamMyUsersData].
  StreamMyUsersDataProvider({
    required List<String> userDataList,
  }) : this._internal(
          (ref) => streamMyUsersData(
            ref as StreamMyUsersDataRef,
            userDataList: userDataList,
          ),
          from: streamMyUsersDataProvider,
          name: r'streamMyUsersDataProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamMyUsersDataHash,
          dependencies: StreamMyUsersDataFamily._dependencies,
          allTransitiveDependencies:
              StreamMyUsersDataFamily._allTransitiveDependencies,
          userDataList: userDataList,
        );

  StreamMyUsersDataProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataList,
  }) : super.internal();

  final List<String> userDataList;

  @override
  Override overrideWith(
    Stream<List<Map<String, dynamic>>> Function(StreamMyUsersDataRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StreamMyUsersDataProvider._internal(
        (ref) => create(ref as StreamMyUsersDataRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataList: userDataList,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<Map<String, dynamic>>> createElement() {
    return _StreamMyUsersDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamMyUsersDataProvider &&
        other.userDataList == userDataList;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataList.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StreamMyUsersDataRef
    on AutoDisposeStreamProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `userDataList` of this provider.
  List<String> get userDataList;
}

class _StreamMyUsersDataProviderElement
    extends AutoDisposeStreamProviderElement<List<Map<String, dynamic>>>
    with StreamMyUsersDataRef {
  _StreamMyUsersDataProviderElement(super.provider);

  @override
  List<String> get userDataList =>
      (origin as StreamMyUsersDataProvider).userDataList;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
