// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_admin.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$isUserCheckHash() => r'1f200c059e1e3b730cfc7fb73663fd1dba81e049';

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

/// See also [isUserCheck].
@ProviderFor(isUserCheck)
const isUserCheckProvider = IsUserCheckFamily();

/// See also [isUserCheck].
class IsUserCheckFamily extends Family<bool> {
  /// See also [isUserCheck].
  const IsUserCheckFamily();

  /// See also [isUserCheck].
  IsUserCheckProvider call({
    required bool isUser,
  }) {
    return IsUserCheckProvider(
      isUser: isUser,
    );
  }

  @override
  IsUserCheckProvider getProviderOverride(
    covariant IsUserCheckProvider provider,
  ) {
    return call(
      isUser: provider.isUser,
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
  String? get name => r'isUserCheckProvider';
}

/// See also [isUserCheck].
class IsUserCheckProvider extends AutoDisposeProvider<bool> {
  /// See also [isUserCheck].
  IsUserCheckProvider({
    required bool isUser,
  }) : this._internal(
          (ref) => isUserCheck(
            ref as IsUserCheckRef,
            isUser: isUser,
          ),
          from: isUserCheckProvider,
          name: r'isUserCheckProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$isUserCheckHash,
          dependencies: IsUserCheckFamily._dependencies,
          allTransitiveDependencies:
              IsUserCheckFamily._allTransitiveDependencies,
          isUser: isUser,
        );

  IsUserCheckProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.isUser,
  }) : super.internal();

  final bool isUser;

  @override
  Override overrideWith(
    bool Function(IsUserCheckRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: IsUserCheckProvider._internal(
        (ref) => create(ref as IsUserCheckRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        isUser: isUser,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<bool> createElement() {
    return _IsUserCheckProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is IsUserCheckProvider && other.isUser == isUser;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, isUser.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin IsUserCheckRef on AutoDisposeProviderRef<bool> {
  /// The parameter `isUser` of this provider.
  bool get isUser;
}

class _IsUserCheckProviderElement extends AutoDisposeProviderElement<bool>
    with IsUserCheckRef {
  _IsUserCheckProviderElement(super.provider);

  @override
  bool get isUser => (origin as IsUserCheckProvider).isUser;
}

String _$addtoMailHash() => r'7df307b5bdc60e7da33f333a81e4d00c19aa68eb';

/// See also [addtoMail].
@ProviderFor(addtoMail)
const addtoMailProvider = AddtoMailFamily();

/// See also [addtoMail].
class AddtoMailFamily extends Family<AsyncValue<void>> {
  /// See also [addtoMail].
  const AddtoMailFamily();

  /// See also [addtoMail].
  AddtoMailProvider call({
    required MailModel mail,
  }) {
    return AddtoMailProvider(
      mail: mail,
    );
  }

  @override
  AddtoMailProvider getProviderOverride(
    covariant AddtoMailProvider provider,
  ) {
    return call(
      mail: provider.mail,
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
  String? get name => r'addtoMailProvider';
}

/// See also [addtoMail].
class AddtoMailProvider extends AutoDisposeFutureProvider<void> {
  /// See also [addtoMail].
  AddtoMailProvider({
    required MailModel mail,
  }) : this._internal(
          (ref) => addtoMail(
            ref as AddtoMailRef,
            mail: mail,
          ),
          from: addtoMailProvider,
          name: r'addtoMailProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addtoMailHash,
          dependencies: AddtoMailFamily._dependencies,
          allTransitiveDependencies: AddtoMailFamily._allTransitiveDependencies,
          mail: mail,
        );

  AddtoMailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.mail,
  }) : super.internal();

  final MailModel mail;

  @override
  Override overrideWith(
    FutureOr<void> Function(AddtoMailRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddtoMailProvider._internal(
        (ref) => create(ref as AddtoMailRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        mail: mail,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _AddtoMailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddtoMailProvider && other.mail == mail;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, mail.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddtoMailRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `mail` of this provider.
  MailModel get mail;
}

class _AddtoMailProviderElement extends AutoDisposeFutureProviderElement<void>
    with AddtoMailRef {
  _AddtoMailProviderElement(super.provider);

  @override
  MailModel get mail => (origin as AddtoMailProvider).mail;
}

String _$addSearchHash() => r'af478baca3d6554dad20f3771a56106da4b13235';

/// See also [addSearch].
@ProviderFor(addSearch)
const addSearchProvider = AddSearchFamily();

/// See also [addSearch].
class AddSearchFamily extends Family<AsyncValue<void>> {
  /// See also [addSearch].
  const AddSearchFamily();

  /// See also [addSearch].
  AddSearchProvider call({
    required SearchModel search,
  }) {
    return AddSearchProvider(
      search: search,
    );
  }

  @override
  AddSearchProvider getProviderOverride(
    covariant AddSearchProvider provider,
  ) {
    return call(
      search: provider.search,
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
  String? get name => r'addSearchProvider';
}

/// See also [addSearch].
class AddSearchProvider extends AutoDisposeFutureProvider<void> {
  /// See also [addSearch].
  AddSearchProvider({
    required SearchModel search,
  }) : this._internal(
          (ref) => addSearch(
            ref as AddSearchRef,
            search: search,
          ),
          from: addSearchProvider,
          name: r'addSearchProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addSearchHash,
          dependencies: AddSearchFamily._dependencies,
          allTransitiveDependencies: AddSearchFamily._allTransitiveDependencies,
          search: search,
        );

  AddSearchProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.search,
  }) : super.internal();

  final SearchModel search;

  @override
  Override overrideWith(
    FutureOr<void> Function(AddSearchRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddSearchProvider._internal(
        (ref) => create(ref as AddSearchRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        search: search,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _AddSearchProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddSearchProvider && other.search == search;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, search.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddSearchRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `search` of this provider.
  SearchModel get search;
}

class _AddSearchProviderElement extends AutoDisposeFutureProviderElement<void>
    with AddSearchRef {
  _AddSearchProviderElement(super.provider);

  @override
  SearchModel get search => (origin as AddSearchProvider).search;
}

String _$streamSearchHash() => r'9b33cdf73ea6698f662fba97a56c52ece78928a5';

/// See also [streamSearch].
@ProviderFor(streamSearch)
final streamSearchProvider =
    AutoDisposeStreamProvider<List<DocumentSnapshot>>.internal(
  streamSearch,
  name: r'streamSearchProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$streamSearchHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamSearchRef = AutoDisposeStreamProviderRef<List<DocumentSnapshot>>;
String _$streamUserSearchHash() => r'c7c254ac09776f677b13411d58f78537f01e9f16';

/// See also [streamUserSearch].
@ProviderFor(streamUserSearch)
const streamUserSearchProvider = StreamUserSearchFamily();

/// See also [streamUserSearch].
class StreamUserSearchFamily
    extends Family<AsyncValue<List<DocumentSnapshot>>> {
  /// See also [streamUserSearch].
  const StreamUserSearchFamily();

  /// See also [streamUserSearch].
  StreamUserSearchProvider call({
    required List<String> userDataList,
  }) {
    return StreamUserSearchProvider(
      userDataList: userDataList,
    );
  }

  @override
  StreamUserSearchProvider getProviderOverride(
    covariant StreamUserSearchProvider provider,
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
  String? get name => r'streamUserSearchProvider';
}

/// See also [streamUserSearch].
class StreamUserSearchProvider
    extends AutoDisposeStreamProvider<List<DocumentSnapshot>> {
  /// See also [streamUserSearch].
  StreamUserSearchProvider({
    required List<String> userDataList,
  }) : this._internal(
          (ref) => streamUserSearch(
            ref as StreamUserSearchRef,
            userDataList: userDataList,
          ),
          from: streamUserSearchProvider,
          name: r'streamUserSearchProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamUserSearchHash,
          dependencies: StreamUserSearchFamily._dependencies,
          allTransitiveDependencies:
              StreamUserSearchFamily._allTransitiveDependencies,
          userDataList: userDataList,
        );

  StreamUserSearchProvider._internal(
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
    Stream<List<DocumentSnapshot>> Function(StreamUserSearchRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StreamUserSearchProvider._internal(
        (ref) => create(ref as StreamUserSearchRef),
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
  AutoDisposeStreamProviderElement<List<DocumentSnapshot>> createElement() {
    return _StreamUserSearchProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamUserSearchProvider &&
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
mixin StreamUserSearchRef
    on AutoDisposeStreamProviderRef<List<DocumentSnapshot>> {
  /// The parameter `userDataList` of this provider.
  List<String> get userDataList;
}

class _StreamUserSearchProviderElement
    extends AutoDisposeStreamProviderElement<List<DocumentSnapshot>>
    with StreamUserSearchRef {
  _StreamUserSearchProviderElement(super.provider);

  @override
  List<String> get userDataList =>
      (origin as StreamUserSearchProvider).userDataList;
}

String _$streamUserMailsHash() => r'4fc37d4677716e35c0e2067acc493fbc6b995788';

/// See also [streamUserMails].
@ProviderFor(streamUserMails)
const streamUserMailsProvider = StreamUserMailsFamily();

/// See also [streamUserMails].
class StreamUserMailsFamily extends Family<AsyncValue<List<MessageAdd>>> {
  /// See also [streamUserMails].
  const StreamUserMailsFamily();

  /// See also [streamUserMails].
  StreamUserMailsProvider call({
    required String email,
  }) {
    return StreamUserMailsProvider(
      email: email,
    );
  }

  @override
  StreamUserMailsProvider getProviderOverride(
    covariant StreamUserMailsProvider provider,
  ) {
    return call(
      email: provider.email,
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
  String? get name => r'streamUserMailsProvider';
}

/// See also [streamUserMails].
class StreamUserMailsProvider
    extends AutoDisposeStreamProvider<List<MessageAdd>> {
  /// See also [streamUserMails].
  StreamUserMailsProvider({
    required String email,
  }) : this._internal(
          (ref) => streamUserMails(
            ref as StreamUserMailsRef,
            email: email,
          ),
          from: streamUserMailsProvider,
          name: r'streamUserMailsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamUserMailsHash,
          dependencies: StreamUserMailsFamily._dependencies,
          allTransitiveDependencies:
              StreamUserMailsFamily._allTransitiveDependencies,
          email: email,
        );

  StreamUserMailsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.email,
  }) : super.internal();

  final String email;

  @override
  Override overrideWith(
    Stream<List<MessageAdd>> Function(StreamUserMailsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StreamUserMailsProvider._internal(
        (ref) => create(ref as StreamUserMailsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        email: email,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<List<MessageAdd>> createElement() {
    return _StreamUserMailsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamUserMailsProvider && other.email == email;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, email.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin StreamUserMailsRef on AutoDisposeStreamProviderRef<List<MessageAdd>> {
  /// The parameter `email` of this provider.
  String get email;
}

class _StreamUserMailsProviderElement
    extends AutoDisposeStreamProviderElement<List<MessageAdd>>
    with StreamUserMailsRef {
  _StreamUserMailsProviderElement(super.provider);

  @override
  String get email => (origin as StreamUserMailsProvider).email;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
