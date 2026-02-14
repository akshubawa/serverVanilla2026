// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_users.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$addUserHash() => r'f44c1129d50fdb22089a3dc6ad6bc0a340d7efbb';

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

/// See also [addUser].
@ProviderFor(addUser)
const addUserProvider = AddUserFamily();

/// See also [addUser].
class AddUserFamily extends Family<AsyncValue<void>> {
  /// See also [addUser].
  const AddUserFamily();

  /// See also [addUser].
  AddUserProvider call({
    required UserModel userInfo,
  }) {
    return AddUserProvider(
      userInfo: userInfo,
    );
  }

  @override
  AddUserProvider getProviderOverride(
    covariant AddUserProvider provider,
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
  String? get name => r'addUserProvider';
}

/// See also [addUser].
class AddUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [addUser].
  AddUserProvider({
    required UserModel userInfo,
  }) : this._internal(
          (ref) => addUser(
            ref as AddUserRef,
            userInfo: userInfo,
          ),
          from: addUserProvider,
          name: r'addUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addUserHash,
          dependencies: AddUserFamily._dependencies,
          allTransitiveDependencies: AddUserFamily._allTransitiveDependencies,
          userInfo: userInfo,
        );

  AddUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userInfo,
  }) : super.internal();

  final UserModel userInfo;

  @override
  Override overrideWith(
    FutureOr<void> Function(AddUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddUserProvider._internal(
        (ref) => create(ref as AddUserRef),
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
    return _AddUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddUserProvider && other.userInfo == userInfo;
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
mixin AddUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userInfo` of this provider.
  UserModel get userInfo;
}

class _AddUserProviderElement extends AutoDisposeFutureProviderElement<void>
    with AddUserRef {
  _AddUserProviderElement(super.provider);

  @override
  UserModel get userInfo => (origin as AddUserProvider).userInfo;
}

String _$updateUserFollowersHash() =>
    r'0a1d25e9072d684e429cbe20cef79fb595bbcdcf';

/// See also [updateUserFollowers].
@ProviderFor(updateUserFollowers)
const updateUserFollowersProvider = UpdateUserFollowersFamily();

/// See also [updateUserFollowers].
class UpdateUserFollowersFamily extends Family<AsyncValue<void>> {
  /// See also [updateUserFollowers].
  const UpdateUserFollowersFamily();

  /// See also [updateUserFollowers].
  UpdateUserFollowersProvider call({
    required String visitorId,
    required String myUserId,
  }) {
    return UpdateUserFollowersProvider(
      visitorId: visitorId,
      myUserId: myUserId,
    );
  }

  @override
  UpdateUserFollowersProvider getProviderOverride(
    covariant UpdateUserFollowersProvider provider,
  ) {
    return call(
      visitorId: provider.visitorId,
      myUserId: provider.myUserId,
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
  String? get name => r'updateUserFollowersProvider';
}

/// See also [updateUserFollowers].
class UpdateUserFollowersProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateUserFollowers].
  UpdateUserFollowersProvider({
    required String visitorId,
    required String myUserId,
  }) : this._internal(
          (ref) => updateUserFollowers(
            ref as UpdateUserFollowersRef,
            visitorId: visitorId,
            myUserId: myUserId,
          ),
          from: updateUserFollowersProvider,
          name: r'updateUserFollowersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateUserFollowersHash,
          dependencies: UpdateUserFollowersFamily._dependencies,
          allTransitiveDependencies:
              UpdateUserFollowersFamily._allTransitiveDependencies,
          visitorId: visitorId,
          myUserId: myUserId,
        );

  UpdateUserFollowersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.visitorId,
    required this.myUserId,
  }) : super.internal();

  final String visitorId;
  final String myUserId;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateUserFollowersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateUserFollowersProvider._internal(
        (ref) => create(ref as UpdateUserFollowersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        visitorId: visitorId,
        myUserId: myUserId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateUserFollowersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateUserFollowersProvider &&
        other.visitorId == visitorId &&
        other.myUserId == myUserId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, visitorId.hashCode);
    hash = _SystemHash.combine(hash, myUserId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateUserFollowersRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `visitorId` of this provider.
  String get visitorId;

  /// The parameter `myUserId` of this provider.
  String get myUserId;
}

class _UpdateUserFollowersProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateUserFollowersRef {
  _UpdateUserFollowersProviderElement(super.provider);

  @override
  String get visitorId => (origin as UpdateUserFollowersProvider).visitorId;
  @override
  String get myUserId => (origin as UpdateUserFollowersProvider).myUserId;
}

String _$allUsersFutureHash() => r'e921f2ca320e1947da356e30581d60e47764ba18';

/// See also [allUsersFuture].
@ProviderFor(allUsersFuture)
final allUsersFutureProvider =
    AutoDisposeFutureProvider<List<Map<String, dynamic>>>.internal(
  allUsersFuture,
  name: r'allUsersFutureProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$allUsersFutureHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllUsersFutureRef
    = AutoDisposeFutureProviderRef<List<Map<String, dynamic>>>;
String _$updateUserProfileHash() => r'f0faa616e440318a7a0ac2ddf99eef2525f4e4e2';

/// See also [updateUserProfile].
@ProviderFor(updateUserProfile)
const updateUserProfileProvider = UpdateUserProfileFamily();

/// See also [updateUserProfile].
class UpdateUserProfileFamily extends Family<AsyncValue<void>> {
  /// See also [updateUserProfile].
  const UpdateUserProfileFamily();

  /// See also [updateUserProfile].
  UpdateUserProfileProvider call({
    required String? uid,
    required String profileUrl,
  }) {
    return UpdateUserProfileProvider(
      uid: uid,
      profileUrl: profileUrl,
    );
  }

  @override
  UpdateUserProfileProvider getProviderOverride(
    covariant UpdateUserProfileProvider provider,
  ) {
    return call(
      uid: provider.uid,
      profileUrl: provider.profileUrl,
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
  String? get name => r'updateUserProfileProvider';
}

/// See also [updateUserProfile].
class UpdateUserProfileProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateUserProfile].
  UpdateUserProfileProvider({
    required String? uid,
    required String profileUrl,
  }) : this._internal(
          (ref) => updateUserProfile(
            ref as UpdateUserProfileRef,
            uid: uid,
            profileUrl: profileUrl,
          ),
          from: updateUserProfileProvider,
          name: r'updateUserProfileProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateUserProfileHash,
          dependencies: UpdateUserProfileFamily._dependencies,
          allTransitiveDependencies:
              UpdateUserProfileFamily._allTransitiveDependencies,
          uid: uid,
          profileUrl: profileUrl,
        );

  UpdateUserProfileProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.uid,
    required this.profileUrl,
  }) : super.internal();

  final String? uid;
  final String profileUrl;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateUserProfileRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateUserProfileProvider._internal(
        (ref) => create(ref as UpdateUserProfileRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        uid: uid,
        profileUrl: profileUrl,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateUserProfileProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateUserProfileProvider &&
        other.uid == uid &&
        other.profileUrl == profileUrl;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, uid.hashCode);
    hash = _SystemHash.combine(hash, profileUrl.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateUserProfileRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `uid` of this provider.
  String? get uid;

  /// The parameter `profileUrl` of this provider.
  String get profileUrl;
}

class _UpdateUserProfileProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateUserProfileRef {
  _UpdateUserProfileProviderElement(super.provider);

  @override
  String? get uid => (origin as UpdateUserProfileProvider).uid;
  @override
  String get profileUrl => (origin as UpdateUserProfileProvider).profileUrl;
}

String _$updatePageHash() => r'a69a430d0585bb5c423b6d0447c764cef2cb887c';

/// See also [updatePage].
@ProviderFor(updatePage)
const updatePageProvider = UpdatePageFamily();

/// See also [updatePage].
class UpdatePageFamily extends Family<AsyncValue<void>> {
  /// See also [updatePage].
  const UpdatePageFamily();

  /// See also [updatePage].
  UpdatePageProvider call({
    required String? uid,
    required String pageId,
  }) {
    return UpdatePageProvider(
      uid: uid,
      pageId: pageId,
    );
  }

  @override
  UpdatePageProvider getProviderOverride(
    covariant UpdatePageProvider provider,
  ) {
    return call(
      uid: provider.uid,
      pageId: provider.pageId,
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
  String? get name => r'updatePageProvider';
}

/// See also [updatePage].
class UpdatePageProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updatePage].
  UpdatePageProvider({
    required String? uid,
    required String pageId,
  }) : this._internal(
          (ref) => updatePage(
            ref as UpdatePageRef,
            uid: uid,
            pageId: pageId,
          ),
          from: updatePageProvider,
          name: r'updatePageProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updatePageHash,
          dependencies: UpdatePageFamily._dependencies,
          allTransitiveDependencies:
              UpdatePageFamily._allTransitiveDependencies,
          uid: uid,
          pageId: pageId,
        );

  UpdatePageProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.uid,
    required this.pageId,
  }) : super.internal();

  final String? uid;
  final String pageId;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdatePageRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdatePageProvider._internal(
        (ref) => create(ref as UpdatePageRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        uid: uid,
        pageId: pageId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdatePageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdatePageProvider &&
        other.uid == uid &&
        other.pageId == pageId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, uid.hashCode);
    hash = _SystemHash.combine(hash, pageId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdatePageRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `uid` of this provider.
  String? get uid;

  /// The parameter `pageId` of this provider.
  String get pageId;
}

class _UpdatePageProviderElement extends AutoDisposeFutureProviderElement<void>
    with UpdatePageRef {
  _UpdatePageProviderElement(super.provider);

  @override
  String? get uid => (origin as UpdatePageProvider).uid;
  @override
  String get pageId => (origin as UpdatePageProvider).pageId;
}

String _$updateBioHash() => r'2f131ddcf34cc5153de0ebffaf2271a6745d669f';

/// See also [updateBio].
@ProviderFor(updateBio)
const updateBioProvider = UpdateBioFamily();

/// See also [updateBio].
class UpdateBioFamily extends Family<AsyncValue<void>> {
  /// See also [updateBio].
  const UpdateBioFamily();

  /// See also [updateBio].
  UpdateBioProvider call({
    required String? uid,
    required String bio,
  }) {
    return UpdateBioProvider(
      uid: uid,
      bio: bio,
    );
  }

  @override
  UpdateBioProvider getProviderOverride(
    covariant UpdateBioProvider provider,
  ) {
    return call(
      uid: provider.uid,
      bio: provider.bio,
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
  String? get name => r'updateBioProvider';
}

/// See also [updateBio].
class UpdateBioProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateBio].
  UpdateBioProvider({
    required String? uid,
    required String bio,
  }) : this._internal(
          (ref) => updateBio(
            ref as UpdateBioRef,
            uid: uid,
            bio: bio,
          ),
          from: updateBioProvider,
          name: r'updateBioProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateBioHash,
          dependencies: UpdateBioFamily._dependencies,
          allTransitiveDependencies: UpdateBioFamily._allTransitiveDependencies,
          uid: uid,
          bio: bio,
        );

  UpdateBioProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.uid,
    required this.bio,
  }) : super.internal();

  final String? uid;
  final String bio;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateBioRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateBioProvider._internal(
        (ref) => create(ref as UpdateBioRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        uid: uid,
        bio: bio,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateBioProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateBioProvider && other.uid == uid && other.bio == bio;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, uid.hashCode);
    hash = _SystemHash.combine(hash, bio.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateBioRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `uid` of this provider.
  String? get uid;

  /// The parameter `bio` of this provider.
  String get bio;
}

class _UpdateBioProviderElement extends AutoDisposeFutureProviderElement<void>
    with UpdateBioRef {
  _UpdateBioProviderElement(super.provider);

  @override
  String? get uid => (origin as UpdateBioProvider).uid;
  @override
  String get bio => (origin as UpdateBioProvider).bio;
}

String _$streamAllUsersHash() => r'6186afd7d03691a00272ba6a9a32b7583b09de8c';

/// See also [streamAllUsers].
@ProviderFor(streamAllUsers)
final streamAllUsersProvider =
    AutoDisposeStreamProvider<List<Map<String, dynamic>>>.internal(
  streamAllUsers,
  name: r'streamAllUsersProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamAllUsersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamAllUsersRef
    = AutoDisposeStreamProviderRef<List<Map<String, dynamic>>>;
String _$streamUserBioHash() => r'85499e3895472425545e83dca8cf760673b0e0b8';

/// See also [streamUserBio].
@ProviderFor(streamUserBio)
const streamUserBioProvider = StreamUserBioFamily();

/// See also [streamUserBio].
class StreamUserBioFamily extends Family<AsyncValue<String>> {
  /// See also [streamUserBio].
  const StreamUserBioFamily();

  /// See also [streamUserBio].
  StreamUserBioProvider call({
    required String userId,
  }) {
    return StreamUserBioProvider(
      userId: userId,
    );
  }

  @override
  StreamUserBioProvider getProviderOverride(
    covariant StreamUserBioProvider provider,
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
  String? get name => r'streamUserBioProvider';
}

/// See also [streamUserBio].
class StreamUserBioProvider extends AutoDisposeStreamProvider<String> {
  /// See also [streamUserBio].
  StreamUserBioProvider({
    required String userId,
  }) : this._internal(
          (ref) => streamUserBio(
            ref as StreamUserBioRef,
            userId: userId,
          ),
          from: streamUserBioProvider,
          name: r'streamUserBioProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamUserBioHash,
          dependencies: StreamUserBioFamily._dependencies,
          allTransitiveDependencies:
              StreamUserBioFamily._allTransitiveDependencies,
          userId: userId,
        );

  StreamUserBioProvider._internal(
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
    Stream<String> Function(StreamUserBioRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StreamUserBioProvider._internal(
        (ref) => create(ref as StreamUserBioRef),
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
  AutoDisposeStreamProviderElement<String> createElement() {
    return _StreamUserBioProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamUserBioProvider && other.userId == userId;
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
mixin StreamUserBioRef on AutoDisposeStreamProviderRef<String> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _StreamUserBioProviderElement
    extends AutoDisposeStreamProviderElement<String> with StreamUserBioRef {
  _StreamUserBioProviderElement(super.provider);

  @override
  String get userId => (origin as StreamUserBioProvider).userId;
}

String _$deleteUserHash() => r'3375c7b10792747c312014872bb6c978514174a1';

/// See also [deleteUser].
@ProviderFor(deleteUser)
const deleteUserProvider = DeleteUserFamily();

/// See also [deleteUser].
class DeleteUserFamily extends Family<AsyncValue<void>> {
  /// See also [deleteUser].
  const DeleteUserFamily();

  /// See also [deleteUser].
  DeleteUserProvider call({
    required String userId,
  }) {
    return DeleteUserProvider(
      userId: userId,
    );
  }

  @override
  DeleteUserProvider getProviderOverride(
    covariant DeleteUserProvider provider,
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
  String? get name => r'deleteUserProvider';
}

/// See also [deleteUser].
class DeleteUserProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deleteUser].
  DeleteUserProvider({
    required String userId,
  }) : this._internal(
          (ref) => deleteUser(
            ref as DeleteUserRef,
            userId: userId,
          ),
          from: deleteUserProvider,
          name: r'deleteUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deleteUserHash,
          dependencies: DeleteUserFamily._dependencies,
          allTransitiveDependencies:
              DeleteUserFamily._allTransitiveDependencies,
          userId: userId,
        );

  DeleteUserProvider._internal(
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
    FutureOr<void> Function(DeleteUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeleteUserProvider._internal(
        (ref) => create(ref as DeleteUserRef),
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
    return _DeleteUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteUserProvider && other.userId == userId;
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
mixin DeleteUserRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _DeleteUserProviderElement extends AutoDisposeFutureProviderElement<void>
    with DeleteUserRef {
  _DeleteUserProviderElement(super.provider);

  @override
  String get userId => (origin as DeleteUserProvider).userId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
