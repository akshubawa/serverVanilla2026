// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posts_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchPostsUserHash() => r'836b124c7b990363d5452ceb19cd775fb2ff4c42';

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

/// See also [fetchPostsUser].
@ProviderFor(fetchPostsUser)
const fetchPostsUserProvider = FetchPostsUserFamily();

/// See also [fetchPostsUser].
class FetchPostsUserFamily extends Family<AsyncValue<List<PostModel>>> {
  /// See also [fetchPostsUser].
  const FetchPostsUserFamily();

  /// See also [fetchPostsUser].
  FetchPostsUserProvider call({
    required String userDataId,
    required String language,
  }) {
    return FetchPostsUserProvider(
      userDataId: userDataId,
      language: language,
    );
  }

  @override
  FetchPostsUserProvider getProviderOverride(
    covariant FetchPostsUserProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      language: provider.language,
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
  String? get name => r'fetchPostsUserProvider';
}

/// See also [fetchPostsUser].
class FetchPostsUserProvider
    extends AutoDisposeFutureProvider<List<PostModel>> {
  /// See also [fetchPostsUser].
  FetchPostsUserProvider({
    required String userDataId,
    required String language,
  }) : this._internal(
          (ref) => fetchPostsUser(
            ref as FetchPostsUserRef,
            userDataId: userDataId,
            language: language,
          ),
          from: fetchPostsUserProvider,
          name: r'fetchPostsUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchPostsUserHash,
          dependencies: FetchPostsUserFamily._dependencies,
          allTransitiveDependencies:
              FetchPostsUserFamily._allTransitiveDependencies,
          userDataId: userDataId,
          language: language,
        );

  FetchPostsUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.language,
  }) : super.internal();

  final String userDataId;
  final String language;

  @override
  Override overrideWith(
    FutureOr<List<PostModel>> Function(FetchPostsUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchPostsUserProvider._internal(
        (ref) => create(ref as FetchPostsUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        language: language,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<PostModel>> createElement() {
    return _FetchPostsUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchPostsUserProvider &&
        other.userDataId == userDataId &&
        other.language == language;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, language.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin FetchPostsUserRef on AutoDisposeFutureProviderRef<List<PostModel>> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `language` of this provider.
  String get language;
}

class _FetchPostsUserProviderElement
    extends AutoDisposeFutureProviderElement<List<PostModel>>
    with FetchPostsUserRef {
  _FetchPostsUserProviderElement(super.provider);

  @override
  String get userDataId => (origin as FetchPostsUserProvider).userDataId;
  @override
  String get language => (origin as FetchPostsUserProvider).language;
}

String _$addPostCollectionHash() => r'225a123af7b5f4c894503b911f812bf5dd78102a';

/// See also [addPostCollection].
@ProviderFor(addPostCollection)
const addPostCollectionProvider = AddPostCollectionFamily();

/// See also [addPostCollection].
class AddPostCollectionFamily extends Family<AsyncValue<String>> {
  /// See also [addPostCollection].
  const AddPostCollectionFamily();

  /// See also [addPostCollection].
  AddPostCollectionProvider call({
    required PostModel postCollection,
    required String userName,
    required String userDataId,
  }) {
    return AddPostCollectionProvider(
      postCollection: postCollection,
      userName: userName,
      userDataId: userDataId,
    );
  }

  @override
  AddPostCollectionProvider getProviderOverride(
    covariant AddPostCollectionProvider provider,
  ) {
    return call(
      postCollection: provider.postCollection,
      userName: provider.userName,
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
  String? get name => r'addPostCollectionProvider';
}

/// See also [addPostCollection].
class AddPostCollectionProvider extends AutoDisposeFutureProvider<String> {
  /// See also [addPostCollection].
  AddPostCollectionProvider({
    required PostModel postCollection,
    required String userName,
    required String userDataId,
  }) : this._internal(
          (ref) => addPostCollection(
            ref as AddPostCollectionRef,
            postCollection: postCollection,
            userName: userName,
            userDataId: userDataId,
          ),
          from: addPostCollectionProvider,
          name: r'addPostCollectionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addPostCollectionHash,
          dependencies: AddPostCollectionFamily._dependencies,
          allTransitiveDependencies:
              AddPostCollectionFamily._allTransitiveDependencies,
          postCollection: postCollection,
          userName: userName,
          userDataId: userDataId,
        );

  AddPostCollectionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.postCollection,
    required this.userName,
    required this.userDataId,
  }) : super.internal();

  final PostModel postCollection;
  final String userName;
  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<String> Function(AddPostCollectionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddPostCollectionProvider._internal(
        (ref) => create(ref as AddPostCollectionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        postCollection: postCollection,
        userName: userName,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String> createElement() {
    return _AddPostCollectionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddPostCollectionProvider &&
        other.postCollection == postCollection &&
        other.userName == userName &&
        other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, postCollection.hashCode);
    hash = _SystemHash.combine(hash, userName.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddPostCollectionRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `postCollection` of this provider.
  PostModel get postCollection;

  /// The parameter `userName` of this provider.
  String get userName;

  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _AddPostCollectionProviderElement
    extends AutoDisposeFutureProviderElement<String> with AddPostCollectionRef {
  _AddPostCollectionProviderElement(super.provider);

  @override
  PostModel get postCollection =>
      (origin as AddPostCollectionProvider).postCollection;
  @override
  String get userName => (origin as AddPostCollectionProvider).userName;
  @override
  String get userDataId => (origin as AddPostCollectionProvider).userDataId;
}

String _$editPostCollectionHash() =>
    r'e1965ec28cb599d8515b3fb09546f7d28d18f305';

/// See also [editPostCollection].
@ProviderFor(editPostCollection)
const editPostCollectionProvider = EditPostCollectionFamily();

/// See also [editPostCollection].
class EditPostCollectionFamily extends Family<AsyncValue<void>> {
  /// See also [editPostCollection].
  const EditPostCollectionFamily();

  /// See also [editPostCollection].
  EditPostCollectionProvider call({
    required PostModel postCollection,
    required String userDataId,
    required int newPosition,
  }) {
    return EditPostCollectionProvider(
      postCollection: postCollection,
      userDataId: userDataId,
      newPosition: newPosition,
    );
  }

  @override
  EditPostCollectionProvider getProviderOverride(
    covariant EditPostCollectionProvider provider,
  ) {
    return call(
      postCollection: provider.postCollection,
      userDataId: provider.userDataId,
      newPosition: provider.newPosition,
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
  String? get name => r'editPostCollectionProvider';
}

/// See also [editPostCollection].
class EditPostCollectionProvider extends AutoDisposeFutureProvider<void> {
  /// See also [editPostCollection].
  EditPostCollectionProvider({
    required PostModel postCollection,
    required String userDataId,
    required int newPosition,
  }) : this._internal(
          (ref) => editPostCollection(
            ref as EditPostCollectionRef,
            postCollection: postCollection,
            userDataId: userDataId,
            newPosition: newPosition,
          ),
          from: editPostCollectionProvider,
          name: r'editPostCollectionProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$editPostCollectionHash,
          dependencies: EditPostCollectionFamily._dependencies,
          allTransitiveDependencies:
              EditPostCollectionFamily._allTransitiveDependencies,
          postCollection: postCollection,
          userDataId: userDataId,
          newPosition: newPosition,
        );

  EditPostCollectionProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.postCollection,
    required this.userDataId,
    required this.newPosition,
  }) : super.internal();

  final PostModel postCollection;
  final String userDataId;
  final int newPosition;

  @override
  Override overrideWith(
    FutureOr<void> Function(EditPostCollectionRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: EditPostCollectionProvider._internal(
        (ref) => create(ref as EditPostCollectionRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        postCollection: postCollection,
        userDataId: userDataId,
        newPosition: newPosition,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _EditPostCollectionProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is EditPostCollectionProvider &&
        other.postCollection == postCollection &&
        other.userDataId == userDataId &&
        other.newPosition == newPosition;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, postCollection.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, newPosition.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin EditPostCollectionRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `postCollection` of this provider.
  PostModel get postCollection;

  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `newPosition` of this provider.
  int get newPosition;
}

class _EditPostCollectionProviderElement
    extends AutoDisposeFutureProviderElement<void> with EditPostCollectionRef {
  _EditPostCollectionProviderElement(super.provider);

  @override
  PostModel get postCollection =>
      (origin as EditPostCollectionProvider).postCollection;
  @override
  String get userDataId => (origin as EditPostCollectionProvider).userDataId;
  @override
  int get newPosition => (origin as EditPostCollectionProvider).newPosition;
}

String _$deleteUserDataPostsHash() =>
    r'5f7759bf9571400927ac3d0751ae364f15924708';

/// See also [deleteUserDataPosts].
@ProviderFor(deleteUserDataPosts)
const deleteUserDataPostsProvider = DeleteUserDataPostsFamily();

/// See also [deleteUserDataPosts].
class DeleteUserDataPostsFamily extends Family<AsyncValue<void>> {
  /// See also [deleteUserDataPosts].
  const DeleteUserDataPostsFamily();

  /// See also [deleteUserDataPosts].
  DeleteUserDataPostsProvider call({
    required String userDataId,
  }) {
    return DeleteUserDataPostsProvider(
      userDataId: userDataId,
    );
  }

  @override
  DeleteUserDataPostsProvider getProviderOverride(
    covariant DeleteUserDataPostsProvider provider,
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
  String? get name => r'deleteUserDataPostsProvider';
}

/// See also [deleteUserDataPosts].
class DeleteUserDataPostsProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deleteUserDataPosts].
  DeleteUserDataPostsProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => deleteUserDataPosts(
            ref as DeleteUserDataPostsRef,
            userDataId: userDataId,
          ),
          from: deleteUserDataPostsProvider,
          name: r'deleteUserDataPostsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deleteUserDataPostsHash,
          dependencies: DeleteUserDataPostsFamily._dependencies,
          allTransitiveDependencies:
              DeleteUserDataPostsFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  DeleteUserDataPostsProvider._internal(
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
    FutureOr<void> Function(DeleteUserDataPostsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeleteUserDataPostsProvider._internal(
        (ref) => create(ref as DeleteUserDataPostsRef),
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
    return _DeleteUserDataPostsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteUserDataPostsProvider &&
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
mixin DeleteUserDataPostsRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _DeleteUserDataPostsProviderElement
    extends AutoDisposeFutureProviderElement<void> with DeleteUserDataPostsRef {
  _DeleteUserDataPostsProviderElement(super.provider);

  @override
  String get userDataId => (origin as DeleteUserDataPostsProvider).userDataId;
}

String _$deletePostHash() => r'fb94ba695a77e0e1da56b860c6e278b08ca0adc1';

/// See also [deletePost].
@ProviderFor(deletePost)
const deletePostProvider = DeletePostFamily();

/// See also [deletePost].
class DeletePostFamily extends Family<AsyncValue<void>> {
  /// See also [deletePost].
  const DeletePostFamily();

  /// See also [deletePost].
  DeletePostProvider call({
    required String postId,
    required String userDataId,
  }) {
    return DeletePostProvider(
      postId: postId,
      userDataId: userDataId,
    );
  }

  @override
  DeletePostProvider getProviderOverride(
    covariant DeletePostProvider provider,
  ) {
    return call(
      postId: provider.postId,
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
  String? get name => r'deletePostProvider';
}

/// See also [deletePost].
class DeletePostProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deletePost].
  DeletePostProvider({
    required String postId,
    required String userDataId,
  }) : this._internal(
          (ref) => deletePost(
            ref as DeletePostRef,
            postId: postId,
            userDataId: userDataId,
          ),
          from: deletePostProvider,
          name: r'deletePostProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deletePostHash,
          dependencies: DeletePostFamily._dependencies,
          allTransitiveDependencies:
              DeletePostFamily._allTransitiveDependencies,
          postId: postId,
          userDataId: userDataId,
        );

  DeletePostProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.postId,
    required this.userDataId,
  }) : super.internal();

  final String postId;
  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(DeletePostRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeletePostProvider._internal(
        (ref) => create(ref as DeletePostRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        postId: postId,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _DeletePostProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeletePostProvider &&
        other.postId == postId &&
        other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, postId.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DeletePostRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `postId` of this provider.
  String get postId;

  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _DeletePostProviderElement extends AutoDisposeFutureProviderElement<void>
    with DeletePostRef {
  _DeletePostProviderElement(super.provider);

  @override
  String get postId => (origin as DeletePostProvider).postId;
  @override
  String get userDataId => (origin as DeletePostProvider).userDataId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
