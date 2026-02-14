// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firebase_prompts.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$addPromptHash() => r'ae3c0e03da3f4502d3a6a22dcc0f7f3af71996c2';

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

/// See also [addPrompt].
@ProviderFor(addPrompt)
const addPromptProvider = AddPromptFamily();

/// See also [addPrompt].
class AddPromptFamily extends Family<AsyncValue<String>> {
  /// See also [addPrompt].
  const AddPromptFamily();

  /// See also [addPrompt].
  AddPromptProvider call({
    required PromptsModel prompt,
    required String userDataId,
    required String userName,
  }) {
    return AddPromptProvider(
      prompt: prompt,
      userDataId: userDataId,
      userName: userName,
    );
  }

  @override
  AddPromptProvider getProviderOverride(
    covariant AddPromptProvider provider,
  ) {
    return call(
      prompt: provider.prompt,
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
  String? get name => r'addPromptProvider';
}

/// See also [addPrompt].
class AddPromptProvider extends AutoDisposeFutureProvider<String> {
  /// See also [addPrompt].
  AddPromptProvider({
    required PromptsModel prompt,
    required String userDataId,
    required String userName,
  }) : this._internal(
          (ref) => addPrompt(
            ref as AddPromptRef,
            prompt: prompt,
            userDataId: userDataId,
            userName: userName,
          ),
          from: addPromptProvider,
          name: r'addPromptProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addPromptHash,
          dependencies: AddPromptFamily._dependencies,
          allTransitiveDependencies: AddPromptFamily._allTransitiveDependencies,
          prompt: prompt,
          userDataId: userDataId,
          userName: userName,
        );

  AddPromptProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.prompt,
    required this.userDataId,
    required this.userName,
  }) : super.internal();

  final PromptsModel prompt;
  final String userDataId;
  final String userName;

  @override
  Override overrideWith(
    FutureOr<String> Function(AddPromptRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddPromptProvider._internal(
        (ref) => create(ref as AddPromptRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        prompt: prompt,
        userDataId: userDataId,
        userName: userName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String> createElement() {
    return _AddPromptProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddPromptProvider &&
        other.prompt == prompt &&
        other.userDataId == userDataId &&
        other.userName == userName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, prompt.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, userName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddPromptRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `prompt` of this provider.
  PromptsModel get prompt;

  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `userName` of this provider.
  String get userName;
}

class _AddPromptProviderElement extends AutoDisposeFutureProviderElement<String>
    with AddPromptRef {
  _AddPromptProviderElement(super.provider);

  @override
  PromptsModel get prompt => (origin as AddPromptProvider).prompt;
  @override
  String get userDataId => (origin as AddPromptProvider).userDataId;
  @override
  String get userName => (origin as AddPromptProvider).userName;
}

String _$addResponseHash() => r'727d7812d67091ab6952cb7d3e004d98770e4fc6';

/// See also [addResponse].
@ProviderFor(addResponse)
const addResponseProvider = AddResponseFamily();

/// See also [addResponse].
class AddResponseFamily extends Family<AsyncValue<void>> {
  /// See also [addResponse].
  const AddResponseFamily();

  /// See also [addResponse].
  AddResponseProvider call({
    required String promptId,
    required String responses,
    required String userDataId,
  }) {
    return AddResponseProvider(
      promptId: promptId,
      responses: responses,
      userDataId: userDataId,
    );
  }

  @override
  AddResponseProvider getProviderOverride(
    covariant AddResponseProvider provider,
  ) {
    return call(
      promptId: provider.promptId,
      responses: provider.responses,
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
  String? get name => r'addResponseProvider';
}

/// See also [addResponse].
class AddResponseProvider extends AutoDisposeFutureProvider<void> {
  /// See also [addResponse].
  AddResponseProvider({
    required String promptId,
    required String responses,
    required String userDataId,
  }) : this._internal(
          (ref) => addResponse(
            ref as AddResponseRef,
            promptId: promptId,
            responses: responses,
            userDataId: userDataId,
          ),
          from: addResponseProvider,
          name: r'addResponseProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addResponseHash,
          dependencies: AddResponseFamily._dependencies,
          allTransitiveDependencies:
              AddResponseFamily._allTransitiveDependencies,
          promptId: promptId,
          responses: responses,
          userDataId: userDataId,
        );

  AddResponseProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.promptId,
    required this.responses,
    required this.userDataId,
  }) : super.internal();

  final String promptId;
  final String responses;
  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(AddResponseRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddResponseProvider._internal(
        (ref) => create(ref as AddResponseRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        promptId: promptId,
        responses: responses,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _AddResponseProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddResponseProvider &&
        other.promptId == promptId &&
        other.responses == responses &&
        other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, promptId.hashCode);
    hash = _SystemHash.combine(hash, responses.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddResponseRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `promptId` of this provider.
  String get promptId;

  /// The parameter `responses` of this provider.
  String get responses;

  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _AddResponseProviderElement extends AutoDisposeFutureProviderElement<void>
    with AddResponseRef {
  _AddResponseProviderElement(super.provider);

  @override
  String get promptId => (origin as AddResponseProvider).promptId;
  @override
  String get responses => (origin as AddResponseProvider).responses;
  @override
  String get userDataId => (origin as AddResponseProvider).userDataId;
}

String _$getUserPromptsHash() => r'299a1ea4511d12ef46430f22a7b174b3fae6179a';

/// See also [getUserPrompts].
@ProviderFor(getUserPrompts)
const getUserPromptsProvider = GetUserPromptsFamily();

/// See also [getUserPrompts].
class GetUserPromptsFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [getUserPrompts].
  const GetUserPromptsFamily();

  /// See also [getUserPrompts].
  GetUserPromptsProvider call({
    required String userDataId,
    required String language,
  }) {
    return GetUserPromptsProvider(
      userDataId: userDataId,
      language: language,
    );
  }

  @override
  GetUserPromptsProvider getProviderOverride(
    covariant GetUserPromptsProvider provider,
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
  String? get name => r'getUserPromptsProvider';
}

/// See also [getUserPrompts].
class GetUserPromptsProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [getUserPrompts].
  GetUserPromptsProvider({
    required String userDataId,
    required String language,
  }) : this._internal(
          (ref) => getUserPrompts(
            ref as GetUserPromptsRef,
            userDataId: userDataId,
            language: language,
          ),
          from: getUserPromptsProvider,
          name: r'getUserPromptsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getUserPromptsHash,
          dependencies: GetUserPromptsFamily._dependencies,
          allTransitiveDependencies:
              GetUserPromptsFamily._allTransitiveDependencies,
          userDataId: userDataId,
          language: language,
        );

  GetUserPromptsProvider._internal(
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
    FutureOr<List<Map<String, dynamic>>> Function(GetUserPromptsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetUserPromptsProvider._internal(
        (ref) => create(ref as GetUserPromptsRef),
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
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _GetUserPromptsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetUserPromptsProvider &&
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
mixin GetUserPromptsRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `language` of this provider.
  String get language;
}

class _GetUserPromptsProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with GetUserPromptsRef {
  _GetUserPromptsProviderElement(super.provider);

  @override
  String get userDataId => (origin as GetUserPromptsProvider).userDataId;
  @override
  String get language => (origin as GetUserPromptsProvider).language;
}

String _$updateResponsesHash() => r'25ccc96f4a78a40d606a77566c6510ca09457328';

/// See also [updateResponses].
@ProviderFor(updateResponses)
const updateResponsesProvider = UpdateResponsesFamily();

/// See also [updateResponses].
class UpdateResponsesFamily extends Family<AsyncValue<void>> {
  /// See also [updateResponses].
  const UpdateResponsesFamily();

  /// See also [updateResponses].
  UpdateResponsesProvider call({
    required String response,
    required String userDataId,
    required String promptsId,
    required int index,
  }) {
    return UpdateResponsesProvider(
      response: response,
      userDataId: userDataId,
      promptsId: promptsId,
      index: index,
    );
  }

  @override
  UpdateResponsesProvider getProviderOverride(
    covariant UpdateResponsesProvider provider,
  ) {
    return call(
      response: provider.response,
      userDataId: provider.userDataId,
      promptsId: provider.promptsId,
      index: provider.index,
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
  String? get name => r'updateResponsesProvider';
}

/// See also [updateResponses].
class UpdateResponsesProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updateResponses].
  UpdateResponsesProvider({
    required String response,
    required String userDataId,
    required String promptsId,
    required int index,
  }) : this._internal(
          (ref) => updateResponses(
            ref as UpdateResponsesRef,
            response: response,
            userDataId: userDataId,
            promptsId: promptsId,
            index: index,
          ),
          from: updateResponsesProvider,
          name: r'updateResponsesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updateResponsesHash,
          dependencies: UpdateResponsesFamily._dependencies,
          allTransitiveDependencies:
              UpdateResponsesFamily._allTransitiveDependencies,
          response: response,
          userDataId: userDataId,
          promptsId: promptsId,
          index: index,
        );

  UpdateResponsesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.response,
    required this.userDataId,
    required this.promptsId,
    required this.index,
  }) : super.internal();

  final String response;
  final String userDataId;
  final String promptsId;
  final int index;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdateResponsesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdateResponsesProvider._internal(
        (ref) => create(ref as UpdateResponsesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        response: response,
        userDataId: userDataId,
        promptsId: promptsId,
        index: index,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdateResponsesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdateResponsesProvider &&
        other.response == response &&
        other.userDataId == userDataId &&
        other.promptsId == promptsId &&
        other.index == index;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, response.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, promptsId.hashCode);
    hash = _SystemHash.combine(hash, index.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdateResponsesRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `response` of this provider.
  String get response;

  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `promptsId` of this provider.
  String get promptsId;

  /// The parameter `index` of this provider.
  int get index;
}

class _UpdateResponsesProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdateResponsesRef {
  _UpdateResponsesProviderElement(super.provider);

  @override
  String get response => (origin as UpdateResponsesProvider).response;
  @override
  String get userDataId => (origin as UpdateResponsesProvider).userDataId;
  @override
  String get promptsId => (origin as UpdateResponsesProvider).promptsId;
  @override
  int get index => (origin as UpdateResponsesProvider).index;
}

String _$updatePromptHash() => r'ea35073e8427fcdfc2412675f77be656ddd3aa63';

/// See also [updatePrompt].
@ProviderFor(updatePrompt)
const updatePromptProvider = UpdatePromptFamily();

/// See also [updatePrompt].
class UpdatePromptFamily extends Family<AsyncValue<void>> {
  /// See also [updatePrompt].
  const UpdatePromptFamily();

  /// See also [updatePrompt].
  UpdatePromptProvider call({
    required String promptId,
    required String prompt,
    required String userDataId,
  }) {
    return UpdatePromptProvider(
      promptId: promptId,
      prompt: prompt,
      userDataId: userDataId,
    );
  }

  @override
  UpdatePromptProvider getProviderOverride(
    covariant UpdatePromptProvider provider,
  ) {
    return call(
      promptId: provider.promptId,
      prompt: provider.prompt,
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
  String? get name => r'updatePromptProvider';
}

/// See also [updatePrompt].
class UpdatePromptProvider extends AutoDisposeFutureProvider<void> {
  /// See also [updatePrompt].
  UpdatePromptProvider({
    required String promptId,
    required String prompt,
    required String userDataId,
  }) : this._internal(
          (ref) => updatePrompt(
            ref as UpdatePromptRef,
            promptId: promptId,
            prompt: prompt,
            userDataId: userDataId,
          ),
          from: updatePromptProvider,
          name: r'updatePromptProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$updatePromptHash,
          dependencies: UpdatePromptFamily._dependencies,
          allTransitiveDependencies:
              UpdatePromptFamily._allTransitiveDependencies,
          promptId: promptId,
          prompt: prompt,
          userDataId: userDataId,
        );

  UpdatePromptProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.promptId,
    required this.prompt,
    required this.userDataId,
  }) : super.internal();

  final String promptId;
  final String prompt;
  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(UpdatePromptRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UpdatePromptProvider._internal(
        (ref) => create(ref as UpdatePromptRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        promptId: promptId,
        prompt: prompt,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _UpdatePromptProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UpdatePromptProvider &&
        other.promptId == promptId &&
        other.prompt == prompt &&
        other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, promptId.hashCode);
    hash = _SystemHash.combine(hash, prompt.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UpdatePromptRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `promptId` of this provider.
  String get promptId;

  /// The parameter `prompt` of this provider.
  String get prompt;

  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _UpdatePromptProviderElement
    extends AutoDisposeFutureProviderElement<void> with UpdatePromptRef {
  _UpdatePromptProviderElement(super.provider);

  @override
  String get promptId => (origin as UpdatePromptProvider).promptId;
  @override
  String get prompt => (origin as UpdatePromptProvider).prompt;
  @override
  String get userDataId => (origin as UpdatePromptProvider).userDataId;
}

String _$deletePromptsHash() => r'00f296840bc0bdac46d599188ae44895875b1685';

/// See also [deletePrompts].
@ProviderFor(deletePrompts)
const deletePromptsProvider = DeletePromptsFamily();

/// See also [deletePrompts].
class DeletePromptsFamily extends Family<AsyncValue<void>> {
  /// See also [deletePrompts].
  const DeletePromptsFamily();

  /// See also [deletePrompts].
  DeletePromptsProvider call({
    required String promptId,
    required String userDataId,
  }) {
    return DeletePromptsProvider(
      promptId: promptId,
      userDataId: userDataId,
    );
  }

  @override
  DeletePromptsProvider getProviderOverride(
    covariant DeletePromptsProvider provider,
  ) {
    return call(
      promptId: provider.promptId,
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
  String? get name => r'deletePromptsProvider';
}

/// See also [deletePrompts].
class DeletePromptsProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deletePrompts].
  DeletePromptsProvider({
    required String promptId,
    required String userDataId,
  }) : this._internal(
          (ref) => deletePrompts(
            ref as DeletePromptsRef,
            promptId: promptId,
            userDataId: userDataId,
          ),
          from: deletePromptsProvider,
          name: r'deletePromptsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deletePromptsHash,
          dependencies: DeletePromptsFamily._dependencies,
          allTransitiveDependencies:
              DeletePromptsFamily._allTransitiveDependencies,
          promptId: promptId,
          userDataId: userDataId,
        );

  DeletePromptsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.promptId,
    required this.userDataId,
  }) : super.internal();

  final String promptId;
  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(DeletePromptsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeletePromptsProvider._internal(
        (ref) => create(ref as DeletePromptsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        promptId: promptId,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _DeletePromptsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeletePromptsProvider &&
        other.promptId == promptId &&
        other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, promptId.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DeletePromptsRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `promptId` of this provider.
  String get promptId;

  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _DeletePromptsProviderElement
    extends AutoDisposeFutureProviderElement<void> with DeletePromptsRef {
  _DeletePromptsProviderElement(super.provider);

  @override
  String get promptId => (origin as DeletePromptsProvider).promptId;
  @override
  String get userDataId => (origin as DeletePromptsProvider).userDataId;
}

String _$deleteResponsesHash() => r'190e23cb6a29a60b168f73c32f3e67e0533c1175';

/// See also [deleteResponses].
@ProviderFor(deleteResponses)
const deleteResponsesProvider = DeleteResponsesFamily();

/// See also [deleteResponses].
class DeleteResponsesFamily extends Family<AsyncValue<void>> {
  /// See also [deleteResponses].
  const DeleteResponsesFamily();

  /// See also [deleteResponses].
  DeleteResponsesProvider call({
    required String promptId,
    required int index,
    required String userDataId,
  }) {
    return DeleteResponsesProvider(
      promptId: promptId,
      index: index,
      userDataId: userDataId,
    );
  }

  @override
  DeleteResponsesProvider getProviderOverride(
    covariant DeleteResponsesProvider provider,
  ) {
    return call(
      promptId: provider.promptId,
      index: provider.index,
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
  String? get name => r'deleteResponsesProvider';
}

/// See also [deleteResponses].
class DeleteResponsesProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deleteResponses].
  DeleteResponsesProvider({
    required String promptId,
    required int index,
    required String userDataId,
  }) : this._internal(
          (ref) => deleteResponses(
            ref as DeleteResponsesRef,
            promptId: promptId,
            index: index,
            userDataId: userDataId,
          ),
          from: deleteResponsesProvider,
          name: r'deleteResponsesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deleteResponsesHash,
          dependencies: DeleteResponsesFamily._dependencies,
          allTransitiveDependencies:
              DeleteResponsesFamily._allTransitiveDependencies,
          promptId: promptId,
          index: index,
          userDataId: userDataId,
        );

  DeleteResponsesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.promptId,
    required this.index,
    required this.userDataId,
  }) : super.internal();

  final String promptId;
  final int index;
  final String userDataId;

  @override
  Override overrideWith(
    FutureOr<void> Function(DeleteResponsesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeleteResponsesProvider._internal(
        (ref) => create(ref as DeleteResponsesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        promptId: promptId,
        index: index,
        userDataId: userDataId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<void> createElement() {
    return _DeleteResponsesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteResponsesProvider &&
        other.promptId == promptId &&
        other.index == index &&
        other.userDataId == userDataId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, promptId.hashCode);
    hash = _SystemHash.combine(hash, index.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DeleteResponsesRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `promptId` of this provider.
  String get promptId;

  /// The parameter `index` of this provider.
  int get index;

  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _DeleteResponsesProviderElement
    extends AutoDisposeFutureProviderElement<void> with DeleteResponsesRef {
  _DeleteResponsesProviderElement(super.provider);

  @override
  String get promptId => (origin as DeleteResponsesProvider).promptId;
  @override
  int get index => (origin as DeleteResponsesProvider).index;
  @override
  String get userDataId => (origin as DeleteResponsesProvider).userDataId;
}

String _$deleteUserDataPromptsHash() =>
    r'479dbdfb85b595583ad06c7f3a2155e0fdd964d6';

/// See also [deleteUserDataPrompts].
@ProviderFor(deleteUserDataPrompts)
const deleteUserDataPromptsProvider = DeleteUserDataPromptsFamily();

/// See also [deleteUserDataPrompts].
class DeleteUserDataPromptsFamily extends Family<AsyncValue<void>> {
  /// See also [deleteUserDataPrompts].
  const DeleteUserDataPromptsFamily();

  /// See also [deleteUserDataPrompts].
  DeleteUserDataPromptsProvider call({
    required String userDataId,
  }) {
    return DeleteUserDataPromptsProvider(
      userDataId: userDataId,
    );
  }

  @override
  DeleteUserDataPromptsProvider getProviderOverride(
    covariant DeleteUserDataPromptsProvider provider,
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
  String? get name => r'deleteUserDataPromptsProvider';
}

/// See also [deleteUserDataPrompts].
class DeleteUserDataPromptsProvider extends AutoDisposeFutureProvider<void> {
  /// See also [deleteUserDataPrompts].
  DeleteUserDataPromptsProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => deleteUserDataPrompts(
            ref as DeleteUserDataPromptsRef,
            userDataId: userDataId,
          ),
          from: deleteUserDataPromptsProvider,
          name: r'deleteUserDataPromptsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$deleteUserDataPromptsHash,
          dependencies: DeleteUserDataPromptsFamily._dependencies,
          allTransitiveDependencies:
              DeleteUserDataPromptsFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  DeleteUserDataPromptsProvider._internal(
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
    FutureOr<void> Function(DeleteUserDataPromptsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DeleteUserDataPromptsProvider._internal(
        (ref) => create(ref as DeleteUserDataPromptsRef),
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
    return _DeleteUserDataPromptsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DeleteUserDataPromptsProvider &&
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
mixin DeleteUserDataPromptsRef on AutoDisposeFutureProviderRef<void> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _DeleteUserDataPromptsProviderElement
    extends AutoDisposeFutureProviderElement<void>
    with DeleteUserDataPromptsRef {
  _DeleteUserDataPromptsProviderElement(super.provider);

  @override
  String get userDataId => (origin as DeleteUserDataPromptsProvider).userDataId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
