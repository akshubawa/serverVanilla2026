// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$addOpenAiMessageHash() => r'626c7790e42641b52f3ee80a61ed69b66949dd07';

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

/// See also [addOpenAiMessage].
@ProviderFor(addOpenAiMessage)
const addOpenAiMessageProvider = AddOpenAiMessageFamily();

/// See also [addOpenAiMessage].
class AddOpenAiMessageFamily extends Family<AsyncValue<Map<String, dynamic>>> {
  /// See also [addOpenAiMessage].
  const AddOpenAiMessageFamily();

  /// See also [addOpenAiMessage].
  AddOpenAiMessageProvider call({
    required String myUserDataId,
    required String myPageId,
    required String otherUserDataId,
    required String otherUserId,
    required String otherPageId,
    required String sessionId,
    required String answer,
    required String prompt,
    required String backStory,
    required bool isSent,
    required String chatId,
    required String messageType,
    required List<dynamic> responses,
    required List<Map<String, dynamic>> previousChats,
    String userRole = "",
    String roleDescription = "",
    String backText = "",
    String askedUser = "",
    String otherUser = "",
  }) {
    return AddOpenAiMessageProvider(
      myUserDataId: myUserDataId,
      myPageId: myPageId,
      otherUserDataId: otherUserDataId,
      otherUserId: otherUserId,
      otherPageId: otherPageId,
      sessionId: sessionId,
      answer: answer,
      prompt: prompt,
      backStory: backStory,
      isSent: isSent,
      chatId: chatId,
      messageType: messageType,
      responses: responses,
      previousChats: previousChats,
      userRole: userRole,
      roleDescription: roleDescription,
      backText: backText,
      askedUser: askedUser,
      otherUser: otherUser,
    );
  }

  @override
  AddOpenAiMessageProvider getProviderOverride(
    covariant AddOpenAiMessageProvider provider,
  ) {
    return call(
      myUserDataId: provider.myUserDataId,
      myPageId: provider.myPageId,
      otherUserDataId: provider.otherUserDataId,
      otherUserId: provider.otherUserId,
      otherPageId: provider.otherPageId,
      sessionId: provider.sessionId,
      answer: provider.answer,
      prompt: provider.prompt,
      backStory: provider.backStory,
      isSent: provider.isSent,
      chatId: provider.chatId,
      messageType: provider.messageType,
      responses: provider.responses,
      previousChats: provider.previousChats,
      userRole: provider.userRole,
      roleDescription: provider.roleDescription,
      backText: provider.backText,
      askedUser: provider.askedUser,
      otherUser: provider.otherUser,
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
  String? get name => r'addOpenAiMessageProvider';
}

/// See also [addOpenAiMessage].
class AddOpenAiMessageProvider
    extends AutoDisposeFutureProvider<Map<String, dynamic>> {
  /// See also [addOpenAiMessage].
  AddOpenAiMessageProvider({
    required String myUserDataId,
    required String myPageId,
    required String otherUserDataId,
    required String otherUserId,
    required String otherPageId,
    required String sessionId,
    required String answer,
    required String prompt,
    required String backStory,
    required bool isSent,
    required String chatId,
    required String messageType,
    required List<dynamic> responses,
    required List<Map<String, dynamic>> previousChats,
    String userRole = "",
    String roleDescription = "",
    String backText = "",
    String askedUser = "",
    String otherUser = "",
  }) : this._internal(
          (ref) => addOpenAiMessage(
            ref as AddOpenAiMessageRef,
            myUserDataId: myUserDataId,
            myPageId: myPageId,
            otherUserDataId: otherUserDataId,
            otherUserId: otherUserId,
            otherPageId: otherPageId,
            sessionId: sessionId,
            answer: answer,
            prompt: prompt,
            backStory: backStory,
            isSent: isSent,
            chatId: chatId,
            messageType: messageType,
            responses: responses,
            previousChats: previousChats,
            userRole: userRole,
            roleDescription: roleDescription,
            backText: backText,
            askedUser: askedUser,
            otherUser: otherUser,
          ),
          from: addOpenAiMessageProvider,
          name: r'addOpenAiMessageProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addOpenAiMessageHash,
          dependencies: AddOpenAiMessageFamily._dependencies,
          allTransitiveDependencies:
              AddOpenAiMessageFamily._allTransitiveDependencies,
          myUserDataId: myUserDataId,
          myPageId: myPageId,
          otherUserDataId: otherUserDataId,
          otherUserId: otherUserId,
          otherPageId: otherPageId,
          sessionId: sessionId,
          answer: answer,
          prompt: prompt,
          backStory: backStory,
          isSent: isSent,
          chatId: chatId,
          messageType: messageType,
          responses: responses,
          previousChats: previousChats,
          userRole: userRole,
          roleDescription: roleDescription,
          backText: backText,
          askedUser: askedUser,
          otherUser: otherUser,
        );

  AddOpenAiMessageProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.myUserDataId,
    required this.myPageId,
    required this.otherUserDataId,
    required this.otherUserId,
    required this.otherPageId,
    required this.sessionId,
    required this.answer,
    required this.prompt,
    required this.backStory,
    required this.isSent,
    required this.chatId,
    required this.messageType,
    required this.responses,
    required this.previousChats,
    required this.userRole,
    required this.roleDescription,
    required this.backText,
    required this.askedUser,
    required this.otherUser,
  }) : super.internal();

  final String myUserDataId;
  final String myPageId;
  final String otherUserDataId;
  final String otherUserId;
  final String otherPageId;
  final String sessionId;
  final String answer;
  final String prompt;
  final String backStory;
  final bool isSent;
  final String chatId;
  final String messageType;
  final List<dynamic> responses;
  final List<Map<String, dynamic>> previousChats;
  final String userRole;
  final String roleDescription;
  final String backText;
  final String askedUser;
  final String otherUser;

  @override
  Override overrideWith(
    FutureOr<Map<String, dynamic>> Function(AddOpenAiMessageRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddOpenAiMessageProvider._internal(
        (ref) => create(ref as AddOpenAiMessageRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        myUserDataId: myUserDataId,
        myPageId: myPageId,
        otherUserDataId: otherUserDataId,
        otherUserId: otherUserId,
        otherPageId: otherPageId,
        sessionId: sessionId,
        answer: answer,
        prompt: prompt,
        backStory: backStory,
        isSent: isSent,
        chatId: chatId,
        messageType: messageType,
        responses: responses,
        previousChats: previousChats,
        userRole: userRole,
        roleDescription: roleDescription,
        backText: backText,
        askedUser: askedUser,
        otherUser: otherUser,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<String, dynamic>> createElement() {
    return _AddOpenAiMessageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddOpenAiMessageProvider &&
        other.myUserDataId == myUserDataId &&
        other.myPageId == myPageId &&
        other.otherUserDataId == otherUserDataId &&
        other.otherUserId == otherUserId &&
        other.otherPageId == otherPageId &&
        other.sessionId == sessionId &&
        other.answer == answer &&
        other.prompt == prompt &&
        other.backStory == backStory &&
        other.isSent == isSent &&
        other.chatId == chatId &&
        other.messageType == messageType &&
        other.responses == responses &&
        other.previousChats == previousChats &&
        other.userRole == userRole &&
        other.roleDescription == roleDescription &&
        other.backText == backText &&
        other.askedUser == askedUser &&
        other.otherUser == otherUser;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, myUserDataId.hashCode);
    hash = _SystemHash.combine(hash, myPageId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);
    hash = _SystemHash.combine(hash, otherUserId.hashCode);
    hash = _SystemHash.combine(hash, otherPageId.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);
    hash = _SystemHash.combine(hash, answer.hashCode);
    hash = _SystemHash.combine(hash, prompt.hashCode);
    hash = _SystemHash.combine(hash, backStory.hashCode);
    hash = _SystemHash.combine(hash, isSent.hashCode);
    hash = _SystemHash.combine(hash, chatId.hashCode);
    hash = _SystemHash.combine(hash, messageType.hashCode);
    hash = _SystemHash.combine(hash, responses.hashCode);
    hash = _SystemHash.combine(hash, previousChats.hashCode);
    hash = _SystemHash.combine(hash, userRole.hashCode);
    hash = _SystemHash.combine(hash, roleDescription.hashCode);
    hash = _SystemHash.combine(hash, backText.hashCode);
    hash = _SystemHash.combine(hash, askedUser.hashCode);
    hash = _SystemHash.combine(hash, otherUser.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddOpenAiMessageRef
    on AutoDisposeFutureProviderRef<Map<String, dynamic>> {
  /// The parameter `myUserDataId` of this provider.
  String get myUserDataId;

  /// The parameter `myPageId` of this provider.
  String get myPageId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;

  /// The parameter `otherUserId` of this provider.
  String get otherUserId;

  /// The parameter `otherPageId` of this provider.
  String get otherPageId;

  /// The parameter `sessionId` of this provider.
  String get sessionId;

  /// The parameter `answer` of this provider.
  String get answer;

  /// The parameter `prompt` of this provider.
  String get prompt;

  /// The parameter `backStory` of this provider.
  String get backStory;

  /// The parameter `isSent` of this provider.
  bool get isSent;

  /// The parameter `chatId` of this provider.
  String get chatId;

  /// The parameter `messageType` of this provider.
  String get messageType;

  /// The parameter `responses` of this provider.
  List<dynamic> get responses;

  /// The parameter `previousChats` of this provider.
  List<Map<String, dynamic>> get previousChats;

  /// The parameter `userRole` of this provider.
  String get userRole;

  /// The parameter `roleDescription` of this provider.
  String get roleDescription;

  /// The parameter `backText` of this provider.
  String get backText;

  /// The parameter `askedUser` of this provider.
  String get askedUser;

  /// The parameter `otherUser` of this provider.
  String get otherUser;
}

class _AddOpenAiMessageProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, dynamic>>
    with AddOpenAiMessageRef {
  _AddOpenAiMessageProviderElement(super.provider);

  @override
  String get myUserDataId => (origin as AddOpenAiMessageProvider).myUserDataId;
  @override
  String get myPageId => (origin as AddOpenAiMessageProvider).myPageId;
  @override
  String get otherUserDataId =>
      (origin as AddOpenAiMessageProvider).otherUserDataId;
  @override
  String get otherUserId => (origin as AddOpenAiMessageProvider).otherUserId;
  @override
  String get otherPageId => (origin as AddOpenAiMessageProvider).otherPageId;
  @override
  String get sessionId => (origin as AddOpenAiMessageProvider).sessionId;
  @override
  String get answer => (origin as AddOpenAiMessageProvider).answer;
  @override
  String get prompt => (origin as AddOpenAiMessageProvider).prompt;
  @override
  String get backStory => (origin as AddOpenAiMessageProvider).backStory;
  @override
  bool get isSent => (origin as AddOpenAiMessageProvider).isSent;
  @override
  String get chatId => (origin as AddOpenAiMessageProvider).chatId;
  @override
  String get messageType => (origin as AddOpenAiMessageProvider).messageType;
  @override
  List<dynamic> get responses => (origin as AddOpenAiMessageProvider).responses;
  @override
  List<Map<String, dynamic>> get previousChats =>
      (origin as AddOpenAiMessageProvider).previousChats;
  @override
  String get userRole => (origin as AddOpenAiMessageProvider).userRole;
  @override
  String get roleDescription =>
      (origin as AddOpenAiMessageProvider).roleDescription;
  @override
  String get backText => (origin as AddOpenAiMessageProvider).backText;
  @override
  String get askedUser => (origin as AddOpenAiMessageProvider).askedUser;
  @override
  String get otherUser => (origin as AddOpenAiMessageProvider).otherUser;
}

String _$addGeminiMessageHash() => r'f086426874ffd152298f44b8c8c89987f2ed955a';

/// See also [addGeminiMessage].
@ProviderFor(addGeminiMessage)
const addGeminiMessageProvider = AddGeminiMessageFamily();

/// See also [addGeminiMessage].
class AddGeminiMessageFamily extends Family<AsyncValue<Map<String, String>>> {
  /// See also [addGeminiMessage].
  const AddGeminiMessageFamily();

  /// See also [addGeminiMessage].
  AddGeminiMessageProvider call({
    required String myUserDataId,
    required String otherPageId,
    required String sessionId,
    required String answer,
    required String prompt,
    String backText = "",
    String askedUser = "",
    required String backStory,
    String otherUser = "",
  }) {
    return AddGeminiMessageProvider(
      myUserDataId: myUserDataId,
      otherPageId: otherPageId,
      sessionId: sessionId,
      answer: answer,
      prompt: prompt,
      backText: backText,
      askedUser: askedUser,
      backStory: backStory,
      otherUser: otherUser,
    );
  }

  @override
  AddGeminiMessageProvider getProviderOverride(
    covariant AddGeminiMessageProvider provider,
  ) {
    return call(
      myUserDataId: provider.myUserDataId,
      otherPageId: provider.otherPageId,
      sessionId: provider.sessionId,
      answer: provider.answer,
      prompt: provider.prompt,
      backText: provider.backText,
      askedUser: provider.askedUser,
      backStory: provider.backStory,
      otherUser: provider.otherUser,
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
  String? get name => r'addGeminiMessageProvider';
}

/// See also [addGeminiMessage].
class AddGeminiMessageProvider
    extends AutoDisposeFutureProvider<Map<String, String>> {
  /// See also [addGeminiMessage].
  AddGeminiMessageProvider({
    required String myUserDataId,
    required String otherPageId,
    required String sessionId,
    required String answer,
    required String prompt,
    String backText = "",
    String askedUser = "",
    required String backStory,
    String otherUser = "",
  }) : this._internal(
          (ref) => addGeminiMessage(
            ref as AddGeminiMessageRef,
            myUserDataId: myUserDataId,
            otherPageId: otherPageId,
            sessionId: sessionId,
            answer: answer,
            prompt: prompt,
            backText: backText,
            askedUser: askedUser,
            backStory: backStory,
            otherUser: otherUser,
          ),
          from: addGeminiMessageProvider,
          name: r'addGeminiMessageProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addGeminiMessageHash,
          dependencies: AddGeminiMessageFamily._dependencies,
          allTransitiveDependencies:
              AddGeminiMessageFamily._allTransitiveDependencies,
          myUserDataId: myUserDataId,
          otherPageId: otherPageId,
          sessionId: sessionId,
          answer: answer,
          prompt: prompt,
          backText: backText,
          askedUser: askedUser,
          backStory: backStory,
          otherUser: otherUser,
        );

  AddGeminiMessageProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.myUserDataId,
    required this.otherPageId,
    required this.sessionId,
    required this.answer,
    required this.prompt,
    required this.backText,
    required this.askedUser,
    required this.backStory,
    required this.otherUser,
  }) : super.internal();

  final String myUserDataId;
  final String otherPageId;
  final String sessionId;
  final String answer;
  final String prompt;
  final String backText;
  final String askedUser;
  final String backStory;
  final String otherUser;

  @override
  Override overrideWith(
    FutureOr<Map<String, String>> Function(AddGeminiMessageRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddGeminiMessageProvider._internal(
        (ref) => create(ref as AddGeminiMessageRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        myUserDataId: myUserDataId,
        otherPageId: otherPageId,
        sessionId: sessionId,
        answer: answer,
        prompt: prompt,
        backText: backText,
        askedUser: askedUser,
        backStory: backStory,
        otherUser: otherUser,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<String, String>> createElement() {
    return _AddGeminiMessageProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddGeminiMessageProvider &&
        other.myUserDataId == myUserDataId &&
        other.otherPageId == otherPageId &&
        other.sessionId == sessionId &&
        other.answer == answer &&
        other.prompt == prompt &&
        other.backText == backText &&
        other.askedUser == askedUser &&
        other.backStory == backStory &&
        other.otherUser == otherUser;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, myUserDataId.hashCode);
    hash = _SystemHash.combine(hash, otherPageId.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);
    hash = _SystemHash.combine(hash, answer.hashCode);
    hash = _SystemHash.combine(hash, prompt.hashCode);
    hash = _SystemHash.combine(hash, backText.hashCode);
    hash = _SystemHash.combine(hash, askedUser.hashCode);
    hash = _SystemHash.combine(hash, backStory.hashCode);
    hash = _SystemHash.combine(hash, otherUser.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddGeminiMessageRef on AutoDisposeFutureProviderRef<Map<String, String>> {
  /// The parameter `myUserDataId` of this provider.
  String get myUserDataId;

  /// The parameter `otherPageId` of this provider.
  String get otherPageId;

  /// The parameter `sessionId` of this provider.
  String get sessionId;

  /// The parameter `answer` of this provider.
  String get answer;

  /// The parameter `prompt` of this provider.
  String get prompt;

  /// The parameter `backText` of this provider.
  String get backText;

  /// The parameter `askedUser` of this provider.
  String get askedUser;

  /// The parameter `backStory` of this provider.
  String get backStory;

  /// The parameter `otherUser` of this provider.
  String get otherUser;
}

class _AddGeminiMessageProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, String>>
    with AddGeminiMessageRef {
  _AddGeminiMessageProviderElement(super.provider);

  @override
  String get myUserDataId => (origin as AddGeminiMessageProvider).myUserDataId;
  @override
  String get otherPageId => (origin as AddGeminiMessageProvider).otherPageId;
  @override
  String get sessionId => (origin as AddGeminiMessageProvider).sessionId;
  @override
  String get answer => (origin as AddGeminiMessageProvider).answer;
  @override
  String get prompt => (origin as AddGeminiMessageProvider).prompt;
  @override
  String get backText => (origin as AddGeminiMessageProvider).backText;
  @override
  String get askedUser => (origin as AddGeminiMessageProvider).askedUser;
  @override
  String get backStory => (origin as AddGeminiMessageProvider).backStory;
  @override
  String get otherUser => (origin as AddGeminiMessageProvider).otherUser;
}

String _$addChatHash() => r'dc9f4fbfbdeac93d545cd6ee1fceb1cdec568b47';

/// See also [addChat].
@ProviderFor(addChat)
const addChatProvider = AddChatFamily();

/// See also [addChat].
class AddChatFamily extends Family<AsyncValue<String>> {
  /// See also [addChat].
  const AddChatFamily();

  /// See also [addChat].
  AddChatProvider call({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    required String userInput,
    required bool isSent,
    required String messageType,
    String appResponse = "",
  }) {
    return AddChatProvider(
      userDataId: userDataId,
      otherUserDataId: otherUserDataId,
      sessionId: sessionId,
      userInput: userInput,
      isSent: isSent,
      messageType: messageType,
      appResponse: appResponse,
    );
  }

  @override
  AddChatProvider getProviderOverride(
    covariant AddChatProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      otherUserDataId: provider.otherUserDataId,
      sessionId: provider.sessionId,
      userInput: provider.userInput,
      isSent: provider.isSent,
      messageType: provider.messageType,
      appResponse: provider.appResponse,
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
  String? get name => r'addChatProvider';
}

/// See also [addChat].
class AddChatProvider extends AutoDisposeFutureProvider<String> {
  /// See also [addChat].
  AddChatProvider({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    required String userInput,
    required bool isSent,
    required String messageType,
    String appResponse = "",
  }) : this._internal(
          (ref) => addChat(
            ref as AddChatRef,
            userDataId: userDataId,
            otherUserDataId: otherUserDataId,
            sessionId: sessionId,
            userInput: userInput,
            isSent: isSent,
            messageType: messageType,
            appResponse: appResponse,
          ),
          from: addChatProvider,
          name: r'addChatProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addChatHash,
          dependencies: AddChatFamily._dependencies,
          allTransitiveDependencies: AddChatFamily._allTransitiveDependencies,
          userDataId: userDataId,
          otherUserDataId: otherUserDataId,
          sessionId: sessionId,
          userInput: userInput,
          isSent: isSent,
          messageType: messageType,
          appResponse: appResponse,
        );

  AddChatProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.otherUserDataId,
    required this.sessionId,
    required this.userInput,
    required this.isSent,
    required this.messageType,
    required this.appResponse,
  }) : super.internal();

  final String userDataId;
  final String otherUserDataId;
  final String sessionId;
  final String userInput;
  final bool isSent;
  final String messageType;
  final String appResponse;

  @override
  Override overrideWith(
    FutureOr<String> Function(AddChatRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddChatProvider._internal(
        (ref) => create(ref as AddChatRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        otherUserDataId: otherUserDataId,
        sessionId: sessionId,
        userInput: userInput,
        isSent: isSent,
        messageType: messageType,
        appResponse: appResponse,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String> createElement() {
    return _AddChatProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddChatProvider &&
        other.userDataId == userDataId &&
        other.otherUserDataId == otherUserDataId &&
        other.sessionId == sessionId &&
        other.userInput == userInput &&
        other.isSent == isSent &&
        other.messageType == messageType &&
        other.appResponse == appResponse;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);
    hash = _SystemHash.combine(hash, userInput.hashCode);
    hash = _SystemHash.combine(hash, isSent.hashCode);
    hash = _SystemHash.combine(hash, messageType.hashCode);
    hash = _SystemHash.combine(hash, appResponse.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddChatRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;

  /// The parameter `sessionId` of this provider.
  String get sessionId;

  /// The parameter `userInput` of this provider.
  String get userInput;

  /// The parameter `isSent` of this provider.
  bool get isSent;

  /// The parameter `messageType` of this provider.
  String get messageType;

  /// The parameter `appResponse` of this provider.
  String get appResponse;
}

class _AddChatProviderElement extends AutoDisposeFutureProviderElement<String>
    with AddChatRef {
  _AddChatProviderElement(super.provider);

  @override
  String get userDataId => (origin as AddChatProvider).userDataId;
  @override
  String get otherUserDataId => (origin as AddChatProvider).otherUserDataId;
  @override
  String get sessionId => (origin as AddChatProvider).sessionId;
  @override
  String get userInput => (origin as AddChatProvider).userInput;
  @override
  bool get isSent => (origin as AddChatProvider).isSent;
  @override
  String get messageType => (origin as AddChatProvider).messageType;
  @override
  String get appResponse => (origin as AddChatProvider).appResponse;
}

String _$getChatsUserNamesHash() => r'2bcf15b1f2ee980a07b99240f832c3fda4ef9f68';

/// See also [getChatsUserNames].
@ProviderFor(getChatsUserNames)
final getChatsUserNamesProvider =
    AutoDisposeFutureProvider<List<String>>.internal(
  getChatsUserNames,
  name: r'getChatsUserNamesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getChatsUserNamesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetChatsUserNamesRef = AutoDisposeFutureProviderRef<List<String>>;
String _$streamAllChatsHash() => r'db8dc99485b4d104751e35a7c061237e33bd363f';

/// See also [streamAllChats].
@ProviderFor(streamAllChats)
final streamAllChatsProvider =
    AutoDisposeStreamProvider<List<Map<String, dynamic>>>.internal(
  streamAllChats,
  name: r'streamAllChatsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamAllChatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamAllChatsRef
    = AutoDisposeStreamProviderRef<List<Map<String, dynamic>>>;
String _$streamMyChatsHash() => r'30356a13c70d77e2b04649d1db316afade1ea385';

/// See also [streamMyChats].
@ProviderFor(streamMyChats)
const streamMyChatsProvider = StreamMyChatsFamily();

/// See also [streamMyChats].
class StreamMyChatsFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [streamMyChats].
  const StreamMyChatsFamily();

  /// See also [streamMyChats].
  StreamMyChatsProvider call({
    required List<String> userDataList,
  }) {
    return StreamMyChatsProvider(
      userDataList: userDataList,
    );
  }

  @override
  StreamMyChatsProvider getProviderOverride(
    covariant StreamMyChatsProvider provider,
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
  String? get name => r'streamMyChatsProvider';
}

/// See also [streamMyChats].
class StreamMyChatsProvider
    extends AutoDisposeStreamProvider<List<Map<String, dynamic>>> {
  /// See also [streamMyChats].
  StreamMyChatsProvider({
    required List<String> userDataList,
  }) : this._internal(
          (ref) => streamMyChats(
            ref as StreamMyChatsRef,
            userDataList: userDataList,
          ),
          from: streamMyChatsProvider,
          name: r'streamMyChatsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$streamMyChatsHash,
          dependencies: StreamMyChatsFamily._dependencies,
          allTransitiveDependencies:
              StreamMyChatsFamily._allTransitiveDependencies,
          userDataList: userDataList,
        );

  StreamMyChatsProvider._internal(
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
    Stream<List<Map<String, dynamic>>> Function(StreamMyChatsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: StreamMyChatsProvider._internal(
        (ref) => create(ref as StreamMyChatsRef),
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
    return _StreamMyChatsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is StreamMyChatsProvider && other.userDataList == userDataList;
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
mixin StreamMyChatsRef
    on AutoDisposeStreamProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `userDataList` of this provider.
  List<String> get userDataList;
}

class _StreamMyChatsProviderElement
    extends AutoDisposeStreamProviderElement<List<Map<String, dynamic>>>
    with StreamMyChatsRef {
  _StreamMyChatsProviderElement(super.provider);

  @override
  List<String> get userDataList =>
      (origin as StreamMyChatsProvider).userDataList;
}

String _$streamAllNewChatsHash() => r'473fc167fc8b1b6c08ccc59fcf57c6f8b938e190';

/// See also [streamAllNewChats].
@ProviderFor(streamAllNewChats)
final streamAllNewChatsProvider =
    AutoDisposeStreamProvider<List<Map<String, dynamic>>>.internal(
  streamAllNewChats,
  name: r'streamAllNewChatsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$streamAllNewChatsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StreamAllNewChatsRef
    = AutoDisposeStreamProviderRef<List<Map<String, dynamic>>>;
String _$getNewFutureChatsHash() => r'85e57595bfdcea3c607fd6a7dece0aa8f0d78fa9';

/// See also [getNewFutureChats].
@ProviderFor(getNewFutureChats)
const getNewFutureChatsProvider = GetNewFutureChatsFamily();

/// See also [getNewFutureChats].
class GetNewFutureChatsFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [getNewFutureChats].
  const GetNewFutureChatsFamily();

  /// See also [getNewFutureChats].
  GetNewFutureChatsProvider call({
    required String userId,
    required String otherUserDataId,
    required String sessionId,
    required bool isSent,
  }) {
    return GetNewFutureChatsProvider(
      userId: userId,
      otherUserDataId: otherUserDataId,
      sessionId: sessionId,
      isSent: isSent,
    );
  }

  @override
  GetNewFutureChatsProvider getProviderOverride(
    covariant GetNewFutureChatsProvider provider,
  ) {
    return call(
      userId: provider.userId,
      otherUserDataId: provider.otherUserDataId,
      sessionId: provider.sessionId,
      isSent: provider.isSent,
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
  String? get name => r'getNewFutureChatsProvider';
}

/// See also [getNewFutureChats].
class GetNewFutureChatsProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [getNewFutureChats].
  GetNewFutureChatsProvider({
    required String userId,
    required String otherUserDataId,
    required String sessionId,
    required bool isSent,
  }) : this._internal(
          (ref) => getNewFutureChats(
            ref as GetNewFutureChatsRef,
            userId: userId,
            otherUserDataId: otherUserDataId,
            sessionId: sessionId,
            isSent: isSent,
          ),
          from: getNewFutureChatsProvider,
          name: r'getNewFutureChatsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getNewFutureChatsHash,
          dependencies: GetNewFutureChatsFamily._dependencies,
          allTransitiveDependencies:
              GetNewFutureChatsFamily._allTransitiveDependencies,
          userId: userId,
          otherUserDataId: otherUserDataId,
          sessionId: sessionId,
          isSent: isSent,
        );

  GetNewFutureChatsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.otherUserDataId,
    required this.sessionId,
    required this.isSent,
  }) : super.internal();

  final String userId;
  final String otherUserDataId;
  final String sessionId;
  final bool isSent;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(GetNewFutureChatsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetNewFutureChatsProvider._internal(
        (ref) => create(ref as GetNewFutureChatsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        otherUserDataId: otherUserDataId,
        sessionId: sessionId,
        isSent: isSent,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _GetNewFutureChatsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetNewFutureChatsProvider &&
        other.userId == userId &&
        other.otherUserDataId == otherUserDataId &&
        other.sessionId == sessionId &&
        other.isSent == isSent;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);
    hash = _SystemHash.combine(hash, isSent.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetNewFutureChatsRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;

  /// The parameter `sessionId` of this provider.
  String get sessionId;

  /// The parameter `isSent` of this provider.
  bool get isSent;
}

class _GetNewFutureChatsProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with GetNewFutureChatsRef {
  _GetNewFutureChatsProviderElement(super.provider);

  @override
  String get userId => (origin as GetNewFutureChatsProvider).userId;
  @override
  String get otherUserDataId =>
      (origin as GetNewFutureChatsProvider).otherUserDataId;
  @override
  String get sessionId => (origin as GetNewFutureChatsProvider).sessionId;
  @override
  bool get isSent => (origin as GetNewFutureChatsProvider).isSent;
}

String _$getNewPageChatsHash() => r'4d1e35865f637ff0d5e9c50b49760176ab017b5f';

/// See also [getNewPageChats].
@ProviderFor(getNewPageChats)
const getNewPageChatsProvider = GetNewPageChatsFamily();

/// See also [getNewPageChats].
class GetNewPageChatsFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [getNewPageChats].
  const GetNewPageChatsFamily();

  /// See also [getNewPageChats].
  GetNewPageChatsProvider call({
    required String userId,
  }) {
    return GetNewPageChatsProvider(
      userId: userId,
    );
  }

  @override
  GetNewPageChatsProvider getProviderOverride(
    covariant GetNewPageChatsProvider provider,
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
  String? get name => r'getNewPageChatsProvider';
}

/// See also [getNewPageChats].
class GetNewPageChatsProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [getNewPageChats].
  GetNewPageChatsProvider({
    required String userId,
  }) : this._internal(
          (ref) => getNewPageChats(
            ref as GetNewPageChatsRef,
            userId: userId,
          ),
          from: getNewPageChatsProvider,
          name: r'getNewPageChatsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getNewPageChatsHash,
          dependencies: GetNewPageChatsFamily._dependencies,
          allTransitiveDependencies:
              GetNewPageChatsFamily._allTransitiveDependencies,
          userId: userId,
        );

  GetNewPageChatsProvider._internal(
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
    FutureOr<List<Map<String, dynamic>>> Function(GetNewPageChatsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetNewPageChatsProvider._internal(
        (ref) => create(ref as GetNewPageChatsRef),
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
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _GetNewPageChatsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetNewPageChatsProvider && other.userId == userId;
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
mixin GetNewPageChatsRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `userId` of this provider.
  String get userId;
}

class _GetNewPageChatsProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with GetNewPageChatsRef {
  _GetNewPageChatsProviderElement(super.provider);

  @override
  String get userId => (origin as GetNewPageChatsProvider).userId;
}

String _$getNewSessionChatsHash() =>
    r'8017eeafb540289536dc65d2f02e96fef9ca9437';

/// See also [getNewSessionChats].
@ProviderFor(getNewSessionChats)
const getNewSessionChatsProvider = GetNewSessionChatsFamily();

/// See also [getNewSessionChats].
class GetNewSessionChatsFamily
    extends Family<AsyncValue<List<Map<String, dynamic>>>> {
  /// See also [getNewSessionChats].
  const GetNewSessionChatsFamily();

  /// See also [getNewSessionChats].
  GetNewSessionChatsProvider call({
    required String userId,
    required String otherUserDataId,
    required int sessionLimit,
  }) {
    return GetNewSessionChatsProvider(
      userId: userId,
      otherUserDataId: otherUserDataId,
      sessionLimit: sessionLimit,
    );
  }

  @override
  GetNewSessionChatsProvider getProviderOverride(
    covariant GetNewSessionChatsProvider provider,
  ) {
    return call(
      userId: provider.userId,
      otherUserDataId: provider.otherUserDataId,
      sessionLimit: provider.sessionLimit,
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
  String? get name => r'getNewSessionChatsProvider';
}

/// See also [getNewSessionChats].
class GetNewSessionChatsProvider
    extends AutoDisposeFutureProvider<List<Map<String, dynamic>>> {
  /// See also [getNewSessionChats].
  GetNewSessionChatsProvider({
    required String userId,
    required String otherUserDataId,
    required int sessionLimit,
  }) : this._internal(
          (ref) => getNewSessionChats(
            ref as GetNewSessionChatsRef,
            userId: userId,
            otherUserDataId: otherUserDataId,
            sessionLimit: sessionLimit,
          ),
          from: getNewSessionChatsProvider,
          name: r'getNewSessionChatsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getNewSessionChatsHash,
          dependencies: GetNewSessionChatsFamily._dependencies,
          allTransitiveDependencies:
              GetNewSessionChatsFamily._allTransitiveDependencies,
          userId: userId,
          otherUserDataId: otherUserDataId,
          sessionLimit: sessionLimit,
        );

  GetNewSessionChatsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userId,
    required this.otherUserDataId,
    required this.sessionLimit,
  }) : super.internal();

  final String userId;
  final String otherUserDataId;
  final int sessionLimit;

  @override
  Override overrideWith(
    FutureOr<List<Map<String, dynamic>>> Function(
            GetNewSessionChatsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetNewSessionChatsProvider._internal(
        (ref) => create(ref as GetNewSessionChatsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userId: userId,
        otherUserDataId: otherUserDataId,
        sessionLimit: sessionLimit,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Map<String, dynamic>>> createElement() {
    return _GetNewSessionChatsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetNewSessionChatsProvider &&
        other.userId == userId &&
        other.otherUserDataId == otherUserDataId &&
        other.sessionLimit == sessionLimit;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);
    hash = _SystemHash.combine(hash, sessionLimit.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetNewSessionChatsRef
    on AutoDisposeFutureProviderRef<List<Map<String, dynamic>>> {
  /// The parameter `userId` of this provider.
  String get userId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;

  /// The parameter `sessionLimit` of this provider.
  int get sessionLimit;
}

class _GetNewSessionChatsProviderElement
    extends AutoDisposeFutureProviderElement<List<Map<String, dynamic>>>
    with GetNewSessionChatsRef {
  _GetNewSessionChatsProviderElement(super.provider);

  @override
  String get userId => (origin as GetNewSessionChatsProvider).userId;
  @override
  String get otherUserDataId =>
      (origin as GetNewSessionChatsProvider).otherUserDataId;
  @override
  int get sessionLimit => (origin as GetNewSessionChatsProvider).sessionLimit;
}

String _$getNewChatsPageCountHash() =>
    r'dc8c6ee431964d98ab69ff7a8f7903a313964754';

/// See also [getNewChatsPageCount].
@ProviderFor(getNewChatsPageCount)
const getNewChatsPageCountProvider = GetNewChatsPageCountFamily();

/// See also [getNewChatsPageCount].
class GetNewChatsPageCountFamily extends Family<AsyncValue<int>> {
  /// See also [getNewChatsPageCount].
  const GetNewChatsPageCountFamily();

  /// See also [getNewChatsPageCount].
  GetNewChatsPageCountProvider call({
    required String userDataId,
  }) {
    return GetNewChatsPageCountProvider(
      userDataId: userDataId,
    );
  }

  @override
  GetNewChatsPageCountProvider getProviderOverride(
    covariant GetNewChatsPageCountProvider provider,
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
  String? get name => r'getNewChatsPageCountProvider';
}

/// See also [getNewChatsPageCount].
class GetNewChatsPageCountProvider extends AutoDisposeFutureProvider<int> {
  /// See also [getNewChatsPageCount].
  GetNewChatsPageCountProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => getNewChatsPageCount(
            ref as GetNewChatsPageCountRef,
            userDataId: userDataId,
          ),
          from: getNewChatsPageCountProvider,
          name: r'getNewChatsPageCountProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getNewChatsPageCountHash,
          dependencies: GetNewChatsPageCountFamily._dependencies,
          allTransitiveDependencies:
              GetNewChatsPageCountFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  GetNewChatsPageCountProvider._internal(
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
    FutureOr<int> Function(GetNewChatsPageCountRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetNewChatsPageCountProvider._internal(
        (ref) => create(ref as GetNewChatsPageCountRef),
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
  AutoDisposeFutureProviderElement<int> createElement() {
    return _GetNewChatsPageCountProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetNewChatsPageCountProvider &&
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
mixin GetNewChatsPageCountRef on AutoDisposeFutureProviderRef<int> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _GetNewChatsPageCountProviderElement
    extends AutoDisposeFutureProviderElement<int> with GetNewChatsPageCountRef {
  _GetNewChatsPageCountProviderElement(super.provider);

  @override
  String get userDataId => (origin as GetNewChatsPageCountProvider).userDataId;
}

String _$getNewTotalLikedProfileCountHash() =>
    r'0d7e585440b5c14859ff7f9792874e4f172b16f6';

/// See also [getNewTotalLikedProfileCount].
@ProviderFor(getNewTotalLikedProfileCount)
const getNewTotalLikedProfileCountProvider =
    GetNewTotalLikedProfileCountFamily();

/// See also [getNewTotalLikedProfileCount].
class GetNewTotalLikedProfileCountFamily extends Family<AsyncValue<int>> {
  /// See also [getNewTotalLikedProfileCount].
  const GetNewTotalLikedProfileCountFamily();

  /// See also [getNewTotalLikedProfileCount].
  GetNewTotalLikedProfileCountProvider call({
    required String userDataId,
  }) {
    return GetNewTotalLikedProfileCountProvider(
      userDataId: userDataId,
    );
  }

  @override
  GetNewTotalLikedProfileCountProvider getProviderOverride(
    covariant GetNewTotalLikedProfileCountProvider provider,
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
  String? get name => r'getNewTotalLikedProfileCountProvider';
}

/// See also [getNewTotalLikedProfileCount].
class GetNewTotalLikedProfileCountProvider
    extends AutoDisposeFutureProvider<int> {
  /// See also [getNewTotalLikedProfileCount].
  GetNewTotalLikedProfileCountProvider({
    required String userDataId,
  }) : this._internal(
          (ref) => getNewTotalLikedProfileCount(
            ref as GetNewTotalLikedProfileCountRef,
            userDataId: userDataId,
          ),
          from: getNewTotalLikedProfileCountProvider,
          name: r'getNewTotalLikedProfileCountProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getNewTotalLikedProfileCountHash,
          dependencies: GetNewTotalLikedProfileCountFamily._dependencies,
          allTransitiveDependencies:
              GetNewTotalLikedProfileCountFamily._allTransitiveDependencies,
          userDataId: userDataId,
        );

  GetNewTotalLikedProfileCountProvider._internal(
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
    FutureOr<int> Function(GetNewTotalLikedProfileCountRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetNewTotalLikedProfileCountProvider._internal(
        (ref) => create(ref as GetNewTotalLikedProfileCountRef),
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
  AutoDisposeFutureProviderElement<int> createElement() {
    return _GetNewTotalLikedProfileCountProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetNewTotalLikedProfileCountProvider &&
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
mixin GetNewTotalLikedProfileCountRef on AutoDisposeFutureProviderRef<int> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;
}

class _GetNewTotalLikedProfileCountProviderElement
    extends AutoDisposeFutureProviderElement<int>
    with GetNewTotalLikedProfileCountRef {
  _GetNewTotalLikedProfileCountProviderElement(super.provider);

  @override
  String get userDataId =>
      (origin as GetNewTotalLikedProfileCountProvider).userDataId;
}

String _$addChatUserHash() => r'cb504b16e6931db4734ff58470207fd6602a71ce';

/// See also [addChatUser].
@ProviderFor(addChatUser)
const addChatUserProvider = AddChatUserFamily();

/// See also [addChatUser].
class AddChatUserFamily extends Family<AsyncValue<String>> {
  /// See also [addChatUser].
  const AddChatUserFamily();

  /// See also [addChatUser].
  AddChatUserProvider call({
    required String userDataId,
    required String otherUserDataId,
    required Timestamp time,
    required String otherUserName,
    required String promptOrPost,
    required String username,
    required String sessionId,
    required bool isPost,
  }) {
    return AddChatUserProvider(
      userDataId: userDataId,
      otherUserDataId: otherUserDataId,
      time: time,
      otherUserName: otherUserName,
      promptOrPost: promptOrPost,
      username: username,
      sessionId: sessionId,
      isPost: isPost,
    );
  }

  @override
  AddChatUserProvider getProviderOverride(
    covariant AddChatUserProvider provider,
  ) {
    return call(
      userDataId: provider.userDataId,
      otherUserDataId: provider.otherUserDataId,
      time: provider.time,
      otherUserName: provider.otherUserName,
      promptOrPost: provider.promptOrPost,
      username: provider.username,
      sessionId: provider.sessionId,
      isPost: provider.isPost,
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
  String? get name => r'addChatUserProvider';
}

/// See also [addChatUser].
class AddChatUserProvider extends AutoDisposeFutureProvider<String> {
  /// See also [addChatUser].
  AddChatUserProvider({
    required String userDataId,
    required String otherUserDataId,
    required Timestamp time,
    required String otherUserName,
    required String promptOrPost,
    required String username,
    required String sessionId,
    required bool isPost,
  }) : this._internal(
          (ref) => addChatUser(
            ref as AddChatUserRef,
            userDataId: userDataId,
            otherUserDataId: otherUserDataId,
            time: time,
            otherUserName: otherUserName,
            promptOrPost: promptOrPost,
            username: username,
            sessionId: sessionId,
            isPost: isPost,
          ),
          from: addChatUserProvider,
          name: r'addChatUserProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$addChatUserHash,
          dependencies: AddChatUserFamily._dependencies,
          allTransitiveDependencies:
              AddChatUserFamily._allTransitiveDependencies,
          userDataId: userDataId,
          otherUserDataId: otherUserDataId,
          time: time,
          otherUserName: otherUserName,
          promptOrPost: promptOrPost,
          username: username,
          sessionId: sessionId,
          isPost: isPost,
        );

  AddChatUserProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.userDataId,
    required this.otherUserDataId,
    required this.time,
    required this.otherUserName,
    required this.promptOrPost,
    required this.username,
    required this.sessionId,
    required this.isPost,
  }) : super.internal();

  final String userDataId;
  final String otherUserDataId;
  final Timestamp time;
  final String otherUserName;
  final String promptOrPost;
  final String username;
  final String sessionId;
  final bool isPost;

  @override
  Override overrideWith(
    FutureOr<String> Function(AddChatUserRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: AddChatUserProvider._internal(
        (ref) => create(ref as AddChatUserRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        userDataId: userDataId,
        otherUserDataId: otherUserDataId,
        time: time,
        otherUserName: otherUserName,
        promptOrPost: promptOrPost,
        username: username,
        sessionId: sessionId,
        isPost: isPost,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String> createElement() {
    return _AddChatUserProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is AddChatUserProvider &&
        other.userDataId == userDataId &&
        other.otherUserDataId == otherUserDataId &&
        other.time == time &&
        other.otherUserName == otherUserName &&
        other.promptOrPost == promptOrPost &&
        other.username == username &&
        other.sessionId == sessionId &&
        other.isPost == isPost;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, userDataId.hashCode);
    hash = _SystemHash.combine(hash, otherUserDataId.hashCode);
    hash = _SystemHash.combine(hash, time.hashCode);
    hash = _SystemHash.combine(hash, otherUserName.hashCode);
    hash = _SystemHash.combine(hash, promptOrPost.hashCode);
    hash = _SystemHash.combine(hash, username.hashCode);
    hash = _SystemHash.combine(hash, sessionId.hashCode);
    hash = _SystemHash.combine(hash, isPost.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin AddChatUserRef on AutoDisposeFutureProviderRef<String> {
  /// The parameter `userDataId` of this provider.
  String get userDataId;

  /// The parameter `otherUserDataId` of this provider.
  String get otherUserDataId;

  /// The parameter `time` of this provider.
  Timestamp get time;

  /// The parameter `otherUserName` of this provider.
  String get otherUserName;

  /// The parameter `promptOrPost` of this provider.
  String get promptOrPost;

  /// The parameter `username` of this provider.
  String get username;

  /// The parameter `sessionId` of this provider.
  String get sessionId;

  /// The parameter `isPost` of this provider.
  bool get isPost;
}

class _AddChatUserProviderElement
    extends AutoDisposeFutureProviderElement<String> with AddChatUserRef {
  _AddChatUserProviderElement(super.provider);

  @override
  String get userDataId => (origin as AddChatUserProvider).userDataId;
  @override
  String get otherUserDataId => (origin as AddChatUserProvider).otherUserDataId;
  @override
  Timestamp get time => (origin as AddChatUserProvider).time;
  @override
  String get otherUserName => (origin as AddChatUserProvider).otherUserName;
  @override
  String get promptOrPost => (origin as AddChatUserProvider).promptOrPost;
  @override
  String get username => (origin as AddChatUserProvider).username;
  @override
  String get sessionId => (origin as AddChatUserProvider).sessionId;
  @override
  bool get isPost => (origin as AddChatUserProvider).isPost;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
