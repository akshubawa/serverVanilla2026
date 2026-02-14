// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/firebase/user/details/firebase_userdetails.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/message_type_model.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/profile_drawer.dart';
import 'package:servervanilla2026/presentation/globalwidgets/popover/menu_popover.dart';
//for [Web Build]
import 'package:file_picker/_internal/file_picker_web.dart';
import 'package:skeleton_text/skeleton_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:servervanilla2026/presentation/pages/chat/widgets/new_session_dialog.dart';
import 'package:video_player/video_player.dart' as vp;
// import 'package:video_player/video_player.dart';

class ConvoChat extends ConsumerStatefulWidget {
  const ConvoChat({super.key, required this.userMap});

  final Session userMap;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ConvoChatState();
}

class _ConvoChatState extends ConsumerState<ConvoChat> {
  ChatUser myself = ChatUser(id: "1", firstName: "", profileImage: "");
  ChatUser bot = ChatUser(id: "2", firstName: "", profileImage: "");

  List<ChatMessage> allMessage = <ChatMessage>[];
  List<ChatUser> botTyping = <ChatUser>[];

  bool isOpenAi = false;

  String selectedSession = "";
  int sessionSendLimit = 1;
  int sessionReceivedLimit = 1;
  int totalChatsSentSession = 1;
  int totalChatsReceivedSession = 1;
  bool isLoadingSendMore = false;
  bool isLoadingSendUI = false;
  bool isLoadingReceivedMore = false;
  bool isLoadingReceivedUI = false;
  Timestamp selectedSessionTimeStamp = Timestamp.now();
  int selectedSentIndex = -1;
  int selectedReceivedIndex = -1;
  bool isSent = true;
  bool isSuperLiked = false;
  bool isLiked = false;
  bool isDisLiked = false;
  int totalUserChats = 0;
  int totalUserLikes = 0;

  // Trigger functions
  Completer<void>? _addQuestionCompleter;
  Completer<void>? _initFetchPagesCompleter;

  // My userDataId
  String myUserDataId = "";

  // switch users in chats (Future feature)
  List<Map<String, dynamic>> usersDataList = [];

  // my userData
  UserData? myUserData;
  // =UserData(userId: "", userName: "", userProfilePic: "", tagLine: "", persona: "", description: '', backStory: "", userDataId: "", homePageId: "", userDataId: "", timeStamp: Timestamp.now());

  // other userData
  UserData? otherUserData;

  // Pages i have chat with -> consists of [userDataId, userName]
  List<Map<String, dynamic>> userChatPages = [];

  // List of pageNames from userChatPages
  List<String> userPageNames = [];

  // selected userName from dropdown
  String? selectedPage = "Not selected";
  String selectedPageId = "";

  // current pages all the session
  List<Map<String, dynamic>> userChatSession = [];

  List<Map<String, dynamic>> sessionsWithChatsSent = [];

  List<Map<String, dynamic>> sessionsWithChatsReceived = [];

  // needed for rating an userChat
  List<Map<String, dynamic>> currentUserChats = [];

  String lastChatId = "";

  String lastChatUserInput = "";

  String lastChatAppResponse = "";

  bool userExsits = true;

  bool isLoading = false;

  String systemPrompt = "";

  bool isBackStory = true;

  bool adminCheck = false;

  late vp.VideoPlayerController _controller;

  late Future<void> _initializeVideoPlayerFuture;

  TextEditingController dashChatTextController = TextEditingController();

  List<BoxShadow> shadowList = [
    BoxShadow(
      color: Colors.grey[300]!,
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];

  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  final FocusNode _focusKeyBoardNode = FocusNode();

  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  bool isMicOn = false;
  String _lastWords = '';

  void addPromptOrPost() async {
    setState(() {
      isLoading = true;
    });
    //my userDataId
    try {
      myUserDataId = widget.userMap.myUserDataId;
      isSent = !widget.userMap.isPost;
      adminCheck = ref.read(getIsAdminProvider);
      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(userDataId: myUserDataId).future,
      );

      otherUserData = await ref.read(
        getUserDataUsingDataIdProvider(
          userDataId: widget.userMap.otherUserDataId,
        ).future,
      );

      await NewFirebaseChats.updateMyUserChatTimestamp(
        userDataId: myUserData!.userDataId,
        otherDataId: otherUserData!.userDataId,
        newTime: Timestamp.now(),
      );

      await NewFirebaseChats.updateMyUserChatTimestamp(
        userDataId: otherUserData!.userDataId,
        otherDataId: myUserData!.userDataId,
        newTime: Timestamp.now(),
      );

      userChatPages = await fetchPages(myUserDataId);

      final selectedUser = userChatPages.firstWhere(
        (user) => user['userDataId'] == otherUserData!.userDataId,
        orElse: () => {},
      );

      selectedPage = selectedUser["userName"];
      setState(() {
        selectedSentIndex = 0;
        selectedReceivedIndex = 0;
        selectedPageId = selectedUser["userDataId"];
        myself = ChatUser(
          id: "1",
          firstName: myUserData!.userName,
          profileImage: myUserData!.userProfilePic,
        );
        bot = ChatUser(
          id: "2",
          firstName: otherUserData!.userName,
          profileImage: otherUserData!.userProfilePic,
          customProperties: {"tagLine": otherUserData!.tagLine},
        );
        if (widget.userMap.isPost) {
          allMessage.insert(
            0,
            ChatMessage(
              user: bot,
              text: widget.userMap.backText,
              createdAt: DateTime.now(),
            ),
          );

          allMessage.insert(
            0,
            ChatMessage(
              user: myself,
              text: widget.userMap.promptOrPost,
              createdAt: DateTime.now(),
            ),
          );
          botTyping.add(bot);
          // setState(() {});
        }

        if (!widget.userMap.isPost) {
          botTyping.add(bot);

          allMessage.insert(
            0,
            ChatMessage(
              user: myself,
              text: widget.userMap.promptOrPost,
              createdAt: DateTime.now(),
            ),
          );
        }
      });

      // await fetchSessions(selectedPage);

      isOpenAi = await ref.read(checkIsOpenAiProvider.future);

      String createdSession = await NewFirebaseChats.addSession(
        userDataId: myUserData!.userDataId,
        otherUserDataId: otherUserData!.userDataId,
        sessionId: "",
        promptOrPost: widget.userMap.isPost
            ? widget.userMap.backText
            : widget.userMap.promptOrPost,
        time: Timestamp.now(),
      );

      selectedSession = createdSession;

      String chatId = "";

      if (widget.userMap.isPost) {
        chatId = await ref.read(
          addChatProvider(
            messageType: MessageType.text,
            isSent: isSent,
            otherUserDataId: otherUserData!.userDataId,
            sessionId: createdSession,
            userDataId: widget.userMap.myUserDataId,
            userInput: widget.userMap.promptOrPost,
            appResponse: widget.userMap.isPost
                ? widget.userMap.backText
                : widget.userMap.promptOrPost,
          ).future,
        );
      }

      if (widget.userMap.isPost) {
        await NewFirebaseChats.addOtherChat(
          isSent: isSent,
          exsistingChatId: chatId,
          otherUserDataId: myUserData!.userDataId,
          sessionId: createdSession,
          userDataId: otherUserData!.userDataId,
          userInput: widget.userMap.promptOrPost,
          appResponse: widget.userMap.isPost
              ? widget.userMap.backText
              : widget.userMap.promptOrPost,
          messageType: MessageType.text,
        );
      }

      SystemPrompt fetchedOtherSystemPrompt =
          await FirebaseUserData.fetchPromptsForUser(
            userDataId: otherUserData!.userDataId,
          );

      String astroBackStory = "";
      // my systemPrompt

      if (otherUserData!.userName == "sourcingAstro") {
        List<Map<String, dynamic>>? birthDetails =
            await NewFirebaseChats.fetchBirthDetails(
              userDataId: widget.userMap.myUserDataId,
              otherUserDataId: otherUserData!.userDataId,
            );
        print("birth details $birthDetails");
        if (birthDetails != null) {
          print("inside the birth details");
          astroBackStory =
              "${fetchedOtherSystemPrompt.backStory}. This data you already have $birthDetails";

          systemPrompt =
              "${fetchedOtherSystemPrompt.backStory}. This data you already have $birthDetails";

          await NewFirebaseChats.addSessionPrompt(
            userDataId: widget.userMap.myUserDataId,
            otherUserDataId: otherUserData!.userDataId,
            sessionId: createdSession,
            systemPrompt: astroBackStory,
            isBackStory: true,
          );
        } else {
          astroBackStory = fetchedOtherSystemPrompt.backStory;
          systemPrompt = fetchedOtherSystemPrompt.backStory;
          await NewFirebaseChats.addSessionPrompt(
            userDataId: widget.userMap.myUserDataId,
            otherUserDataId: otherUserData!.userDataId,
            sessionId: createdSession,
            systemPrompt: fetchedOtherSystemPrompt.backStory,
            isBackStory: true,
          );
        }
      } else {
        await NewFirebaseChats.addSessionPrompt(
          userDataId: widget.userMap.myUserDataId,
          otherUserDataId: otherUserData!.userDataId,
          sessionId: createdSession,
          systemPrompt: fetchedOtherSystemPrompt.backStory,
          userRole: widget.userMap.userRole,
          roleDescription: widget.userMap.roleDescription,
          isBackStory: true,
        );
        systemPrompt = widget.userMap.userRole.isNotEmpty
            ? "Role : ${widget.userMap.userRole} Role Description: ${widget.userMap.roleDescription} Data : ${widget.userMap.responses.join(",")}"
            : "${fetchedOtherSystemPrompt.backStory}\nData: ${widget.userMap.responses.join(",")}";
      }

      Map<String, dynamic> fromOpenAi = {};
      if (isOpenAi) {
        fromOpenAi = await ref.read(
          addOpenAiMessageProvider(
            messageType: MessageType.text,
            responses: widget.userMap.responses,
            chatId: isSent ? "" : chatId,
            backStory: systemPrompt,
            myUserDataId: myUserData!.userDataId,
            myPageId: myUserData!.userDataId,
            previousChats: currentUserChats,
            otherPageId: otherUserData!.userDataId,
            otherUserDataId: otherUserData!.userDataId,
            isSent: isSent,
            sessionId: createdSession,
            prompt: widget.userMap.promptOrPost,
            backText: widget.userMap.backText,
            otherUser: otherUserData!.userName,
            otherUserId: otherUserData!.userId,
            askedUser: myUserData!.userName,
            answer: "",
          ).future,
        );
      } else {
        await ref.read(
          addGeminiMessageProvider(
            backStory: fetchedOtherSystemPrompt.backStory,
            myUserDataId: myUserData!.userDataId,
            otherPageId: otherUserData!.userDataId,
            sessionId: createdSession,
            prompt: widget.userMap.promptOrPost,
            backText: widget.userMap.backText,
            otherUser: otherUserData!.userName,
            askedUser: myUserData!.userName,
            answer: "",
          ).future,
        );
      }

      await NewFirebaseChats.addSession(
        userDataId: otherUserData!.userDataId,
        otherUserDataId: myUserData!.userDataId,
        sessionId: createdSession,
        promptOrPost: widget.userMap.isPost
            ? widget.userMap.backText
            : widget.userMap.promptOrPost,
        time: Timestamp.now(),
      );

      await fetchSessions(selectedPage);

      setState(() {
        isLoading = false;
      });

      SystemPrompt fetchedMySystemPrompt =
          await FirebaseUserData.fetchPromptsForUser(
            userDataId: myUserData!.userDataId,
          );

      // other user systemPrompt
      await NewFirebaseChats.addSessionPrompt(
        userDataId: otherUserData!.userDataId,
        otherUserDataId: myUserData!.userDataId,
        sessionId: createdSession,
        systemPrompt: fetchedMySystemPrompt.backStory,
        userRole: "",
        roleDescription: "",
        isBackStory: true,
      );

      if (widget.userMap.isPost) {
        await NewFirebaseChats.updateOtherChat(
          otherUserDataId: otherUserData!.userDataId,
          myUserDataId: myUserData!.userDataId,
          sessionId: createdSession,
          isSent: isSent,
          chatId: fromOpenAi["chatId"],
          prompt: "",
          response: fromOpenAi["response"],
          messageType: MessageType.text,
        );
      } else {
        await NewFirebaseChats.addOtherChat(
          exsistingChatId: fromOpenAi["chatId"],
          appResponse: fromOpenAi["response"],
          otherUserDataId: myUserData!.userDataId,
          userDataId: otherUserData!.userDataId,
          userInput: widget.userMap.promptOrPost,
          // otherUserDataId: otherUserData!.userDataId,
          // myPageId: myUserData!.userDataId,
          sessionId: createdSession,
          isSent: isSent,
          messageType: MessageType.text,
          // chatId: fromOpenAi["chatId"],
          // prompt: widget.userMap.promptOrPost,
          // response: fromOpenAi["response"],
        );
      }
      await NewFirebaseChats.updateChatTimeStamp(
        userDataId: myUserData!.userDataId,
        chatTime: Timestamp.now(),
        sessionTime: selectedSessionTimeStamp,
        userName: otherUserData!.userName,
      );

      await NewFirebaseChats.updateChatTimeStamp(
        userDataId: otherUserData!.userDataId,
        chatTime: Timestamp.now(),
        sessionTime: selectedSessionTimeStamp,
        userName: myUserData!.userName,
      );

      await addPreviousChats(
        userDataId: myUserData!.userDataId,
        otherUserDataId: otherUserData!.userDataId,
        sessionId: createdSession,
      );

      botTyping.remove(bot);
      try {
        totalUserChats = await ref.read(
          getNewChatsPageCountProvider(userDataId: myUserDataId).future,
        );

        totalUserLikes = await ref.read(
          getNewTotalLikedProfileCountProvider(userDataId: myUserDataId).future,
        );
        Map<String, bool> getLikesStatus = await ref.read(
          getLikedStatusProvider(
            myUserDataId: myUserDataId,
            otherUserDataId: otherUserData!.userDataId,
          ).future,
        );

        isSuperLiked = getLikesStatus["superLiked"] ?? false;

        isLiked = getLikesStatus["liked"] ?? false;

        isDisLiked = getLikesStatus["disLiked"] ?? false;
      } catch (e) {
        print("error getting liked ${e.toString()}");
      }
      setState(() {});
    } catch (e) {
      print("Error occured ${e.toString()}");
    }
  }

  Future<void> initFetchPages() async {
    setState(() {
      isLoading = true;
    });
    // fetching currentUserDataId from profile / aboutMe ( Local Storage )
    String currentSelectedUserId = await ref.read(getCurrentUserDataIdProvider);
    adminCheck = ref.read(getIsAdminProvider);
    // userDataList from users
    usersDataList = await FirebaseUser.fetchUsernames(
      FirebaseAuth.instance.currentUser!.uid,
    );

    //check if no currentUserDataId is selected or not select select the first from users -> usersDataList
    if (currentSelectedUserId.isNotEmpty) {
      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(
          userDataId: currentSelectedUserId,
        ).future,
      );

      myUserDataId = currentSelectedUserId;
    } else {
      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(
          userDataId: usersDataList[0].keys.first,
        ).future,
      );

      myUserDataId = usersDataList[0].keys.first;
    }

    // total users who chat with me
    final userChats = await ref.read(
      getNewChatsPageCountProvider(userDataId: myUserDataId).future,
    );

    // total likes my profile got
    final userLikes = await ref.read(
      getNewTotalLikedProfileCountProvider(userDataId: myUserDataId).future,
    );

    // fetch page i chat with using my userDataId
    userExsits = await NewFirebaseChats.chatUserExsists(
      userDataId: myUserDataId,
    );
    if (userExsits) {
      userChatPages = await fetchPages(myUserDataId);

      if (userChatPages.first.isNotEmpty) {
        selectedPage = userChatPages.first["userName"];
        selectedPageId = userChatPages.first["userDataId"];
        otherUserData = await FirebaseUserData.getUserDataUsingDataId(
          selectedPageId,
        );

        if (otherUserData != null) {
          totalUserChats = userChats;
          totalUserLikes = userLikes;

          myself = ChatUser(
            id: "1",
            firstName: myUserData!.userName,
            profileImage: myUserData!.userProfilePic,
          );
          bot = ChatUser(
            id: "2",
            firstName: otherUserData!.userName,
            profileImage: otherUserData!.userProfilePic,
            customProperties: {"tagLine": otherUserData!.tagLine},
          );

          try {
            Map<String, bool> getLikesStatus = await ref.read(
              getLikedStatusProvider(
                myUserDataId: myUserDataId,
                otherUserDataId: otherUserData!.userDataId,
              ).future,
            );

            isSuperLiked = getLikesStatus["superLiked"] ?? false;

            isLiked = getLikesStatus["liked"] ?? false;

            isDisLiked = getLikesStatus["disLiked"] ?? false;
          } catch (e) {
            print("error getting liked ${e.toString()}");
          }

          // fetching the session of myUserData -> otherUserData
          await fetchSessions(selectedPage);

          if (sessionsWithChatsSent.isNotEmpty) {
            selectedSentIndex = 0;
            isSent = true;
            try {
              selectedSession = sessionsWithChatsSent.first["sessionId"] ?? '';
              selectedSessionTimeStamp =
                  sessionsWithChatsSent.first["timeStamp"] as Timestamp;
              await addPreviousChats(
                otherUserDataId: selectedPageId,
                sessionId: selectedSession,
                userDataId: myUserDataId,
              );
            } catch (e) {
              print("no chat");
            }
          } else {
            selectedReceivedIndex = 0;
            isSent = false;
            try {
              selectedSession =
                  sessionsWithChatsReceived.first["sessionId"] ?? '';

              selectedSessionTimeStamp =
                  sessionsWithChatsReceived.first["timeStamp"] as Timestamp;

              await addPreviousChats(
                otherUserDataId: selectedPageId,
                sessionId: selectedSession,
                userDataId: myUserDataId,
              );
            } catch (e) {
              print("no chat");
            }
          }

          try {
            Map<String, dynamic> tempSystemPrompt =
                await NewFirebaseChats.fetchSessionPrompt(
                  userDataId: myUserDataId,
                  otherUserDataId: userChatPages.first["userDataId"],
                  sessionId: selectedSession,
                );

            systemPrompt = tempSystemPrompt["system_prompt"];
            isBackStory = tempSystemPrompt["isBackStory"];
          } catch (e) {
            print('print no system_prompt');
          }

          isOpenAi = await ref.read(checkIsOpenAiProvider.future);
        }
      } else {
        setState(() {
          myself = ChatUser(
            id: "1",
            firstName: myUserData!.userName,
            profileImage: myUserData!.userProfilePic,
          );
        });
      }

      // fetching other userDetails based on userName
    } else {
      print("User doesn't exsists in chatsUser $userExsits");
      setState(() {
        // selectedSentIndex = 0;
        // totalUserChats = userChats;
        // totalUserLikes = userLikes;
        myself = ChatUser(
          id: "1",
          firstName: myUserData!.userName,
          profileImage: myUserData!.userProfilePic,
        );
      });
    }
    isLoading = false;
    setState(() {});
  }

  @override
  void initState() {
    if (widget.userMap.trigger) {
      _addQuestionCompleter = Completer<void>();
      addPromptOrPost();
    } else {
      _initFetchPagesCompleter = Completer<void>();
      initFetchPages();
    }
    _initSpeech();

    super.initState();
  }

  @override
  void dispose() {
    _addQuestionCompleter?.complete();
    _initFetchPagesCompleter?.complete();
    allMessage.clear();
    _scrollController.dispose();
    _focusNode.dispose();
    _controller.dispose();
    _focusNode.dispose();
    _focusKeyBoardNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    bool isSmallerDevice = screenWidth < 700;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: isSmallerDevice
          ? AppBar(
              backgroundColor: ColorManager.sourcingLight,
              toolbarHeight: 100,
              actions: [
                Container(
                  width: screenWidth,
                  color: ColorManager.sourcingLight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            if (userExsits)
                              Container(
                                width: 60,
                                color: ColorManager.sourcingLight,
                                child: Builder(
                                  builder: (context) => IconButton(
                                    icon: const Icon(Icons.menu_sharp),
                                    onPressed: () =>
                                        Scaffold.of(context).openDrawer(),
                                    tooltip: MaterialLocalizations.of(
                                      context,
                                    ).openAppDrawerTooltip,
                                  ),
                                ),
                              ),
                            SizedBox(
                              width: screenWidth < 500 ? 240 : 420,
                              child: InkWell(
                                onTap: () {
                                  context.go('/@${bot.firstName}');
                                },
                                child: Row(
                                  children: [
                                    if (isLoading)
                                      SkimmeEffect(
                                        shadowList: shadowList,
                                        height: 64,
                                        weight: 64,
                                        isCircular: true,
                                      ),
                                    if (!isLoading)
                                      Container(
                                        width: 54,
                                        height: 54,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          border: Border.all(
                                            color: ColorManager.vanillaPrimary,
                                            width: 2.0,
                                          ),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          child: Image.network(
                                            bot.profileImage ?? "",
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16.0,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          if (isLoading)
                                            SkeletonAnimation(
                                              shimmerColor: Colors.grey
                                                  .withOpacity(0.2),
                                              child: ClipRRect(
                                                child: Container(
                                                  height: 12,
                                                  width: 60,
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey[300],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                    boxShadow: shadowList,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (!isLoading)
                                            Center(
                                              child: Text(
                                                userExsits
                                                    ? bot.firstName ?? ""
                                                    : "Default user",
                                                style: GoogleFonts.raleway(
                                                  textStyle: const TextStyle(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (!isLoading)
                                            SizedBox(
                                              // constraints: BoxConstraints(
                                              //     minWidth: 200),
                                              width: screenWidth < 500
                                                  ? screenWidth - 240
                                                  : 420,
                                              child:
                                                  // FittedBox(
                                                  //   fit: BoxFit.scaleDown,
                                                  //   alignment:
                                                  //       Alignment.centerLeft,
                                                  //   child:
                                                  Text(
                                                    userExsits
                                                        ? otherUserData!.tagLine
                                                        : "Tagline of user",
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 2,
                                                    style: GoogleFonts.raleway(
                                                      textStyle:
                                                          const TextStyle(
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                    ),
                                                    // maxLines: 1,
                                                  ),
                                              // ),
                                            ),
                                          if (isLoading)
                                            const SizedBox(height: 4),
                                          if (isLoading)
                                            SkeletonAnimation(
                                              shimmerColor: Colors.grey
                                                  .withOpacity(0.2),
                                              child: ClipRRect(
                                                child: Container(
                                                  height: 12,
                                                  width: 220,
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey[300],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                    boxShadow: shadowList,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (userExsits)
                          Padding(
                            padding: const EdgeInsets.only(right: 8.0),
                            child: Container(
                              width: 60,
                              height: 100,
                              color: ColorManager.sourcingLight,
                              child: Builder(
                                builder: (context) => IconButton(
                                  icon: const Icon(IconlyLight.profile),
                                  onPressed: () =>
                                      Scaffold.of(context).openEndDrawer(),
                                  tooltip: MaterialLocalizations.of(
                                    context,
                                  ).openAppDrawerTooltip,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            )
          : AppBar(
              toolbarHeight: 100,
              backgroundColor: Colors.white,
              actions: [
                const SizedBox(height: 10),
                Container(
                  width: 340,
                  color: ColorManager.sourcingLight,
                  child: SizedBox(
                    width: 300,
                    height: 100,
                    child: Stack(
                      children: [
                        if (!isLoading)
                          Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Container(
                                width: 74,
                                height: 74,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(
                                    color: ColorManager
                                        .vanillaPrimary, // Specify the border color
                                    width: 2.0, // Specify the border width
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    50,
                                  ), // Same as above
                                  child: Image.network(
                                    bot.profileImage ?? "",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                bot.firstName ?? "",
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () async {
                                  String fetchurl =
                                      await FirebaseSettings.fetchSiteUrl();
                                  String shareUrl =
                                      '$fetchurl@${bot.firstName}';
                                  try {
                                    await Clipboard.setData(
                                      ClipboardData(text: shareUrl),
                                    );
                                    CustomToast.successToast(
                                      context,
                                      "Copied to clipboard",
                                      "You can share this chat with anyone now",
                                    );
                                  } catch (e) {
                                    CustomToast.failureToast(
                                      context,
                                      "Copy Failed",
                                      e.toString(),
                                    );
                                  }
                                },
                                child: const Icon(
                                  Icons.share,
                                  size: 16,
                                  color: ColorManager.vanillaPrimary,
                                  // ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                Container(
                  width: screenWidth - 400,
                  color: ColorManager.white,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: SizedBox(
                      height: 100,
                      width: screenWidth - 300,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              context.go('/@${bot.firstName}');
                            },
                            child: Row(
                              children: [
                                // if (userExsits || !isLoading)
                                if (isLoading)
                                  SkimmeEffect(
                                    shadowList: shadowList,
                                    height: 64,
                                    weight: 64,
                                    isCircular: true,
                                  ),

                                if (!isLoading)
                                  Container(
                                    width: 54,
                                    height: 54,
                                    clipBehavior: Clip.antiAlias,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        30,
                                      ), // Half of the width/height to make it circular
                                      border: Border.all(
                                        color: ColorManager
                                            .vanillaPrimary, // Specify the border color
                                        width: 2.0, // Specify the border width
                                      ),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(
                                        30,
                                      ), // Same as above
                                      child: Image.network(
                                        bot.profileImage ?? "",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                // isLoading
                                //     ? Center(child: SkeletonAnimation(child: Container(),))
                                //     :
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      if (isLoading)
                                        SkeletonAnimation(
                                          shimmerColor: Colors.grey.withOpacity(
                                            0.2,
                                          ),
                                          child: ClipRRect(
                                            // borderRadius:
                                            //     BorderRadius.circular(100.0),
                                            child: Container(
                                              height: 12,
                                              width: 60,
                                              decoration: BoxDecoration(
                                                color: Colors.grey[300],
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                boxShadow: shadowList,
                                              ),
                                              // child: ClipRRect(

                                              // ),
                                            ),
                                          ),
                                        ),
                                      if (!isLoading)
                                        Text(
                                          userExsits
                                              ? bot.firstName ?? ""
                                              : "Default user",
                                          style: GoogleFonts.raleway(
                                            textStyle: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      if (!isLoading)
                                        Text(
                                          userExsits
                                              ? otherUserData!.tagLine
                                              : "Tagline of user",
                                          maxLines: 2,
                                          style: GoogleFonts.raleway(
                                            textStyle: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      if (isLoading) const SizedBox(height: 4),
                                      if (isLoading)
                                        SkeletonAnimation(
                                          shimmerColor: Colors.grey.withOpacity(
                                            0.2,
                                          ),
                                          child: ClipRRect(
                                            // borderRadius:
                                            //     BorderRadius.circular(100.0),
                                            child: Container(
                                              height: 12,
                                              width: 220,
                                              decoration: BoxDecoration(
                                                color: Colors.grey[300],
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                boxShadow: shadowList,
                                              ),
                                              // child: ClipRRect(

                                              // ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // IconButton(
                          //   onPressed: () {},
                          //   icon: const Icon(Icons.more_horiz_outlined),
                          // ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Container(
                //   width: 60,
                // ),
                if (userExsits)
                  Container(
                    width: 60,
                    color: ColorManager.white,
                    child: Builder(
                      builder: (context) => IconButton(
                        icon: const Icon(IconlyLight.profile),
                        onPressed: () => Scaffold.of(context).openEndDrawer(),
                        tooltip: MaterialLocalizations.of(
                          context,
                        ).openAppDrawerTooltip,
                      ),
                    ),
                  ),
                if (!userExsits) Container(width: 60),
              ],
            ),
      body: SizedBox(
        height: screenHeight,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: KeyboardListener(
            focusNode: _focusNode,
            autofocus: screenWidth < 500 ? false : true,
            onKeyEvent: (event) {
              if (screenWidth > 500) {
                if (event is KeyDownEvent &&
                    event.logicalKey == LogicalKeyboardKey.arrowUp) {
                  _focusNode.requestFocus();
                  _scrollController.animateTo(
                    _scrollController.offset + 100,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.fastEaseInToSlowEaseOut,
                  );
                } else if (event is KeyDownEvent &&
                    event.logicalKey == LogicalKeyboardKey.arrowDown) {
                  _focusNode.requestFocus();
                  _scrollController.animateTo(
                    _scrollController.offset - 100,
                    duration: const Duration(milliseconds: 200),
                    curve: Curves.fastEaseInToSlowEaseOut,
                  );
                } else {
                  _focusKeyBoardNode.requestFocus();
                }
              }
            },
            child: GestureDetector(
              onTap: () {
                _focusNode.requestFocus();
              },
              child: SizedBox(
                // width: screenWidth,
                height: screenHeight - 100,
                child: Container(
                  color: ColorManager.white,
                  child: Row(
                    children: [
                      if (!isSmallerDevice)
                        Container(
                          height: screenHeight - 100,
                          width: 340,
                          color: ColorManager.sourcingLight,
                          child: Column(
                            children: [
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  GestureDetector(
                                    onTap: () async {
                                      try {
                                        await ref.read(
                                          likedProfileProvider(
                                            otherUserDataId:
                                                otherUserData!.userDataId,
                                            userDataId: myUserDataId,
                                            superLiked: true,
                                          ).future,
                                        );
                                        setState(() {
                                          isSuperLiked = true;
                                          isLiked = false;
                                          isDisLiked = false;
                                        });
                                        CustomToast.successToast(
                                          context,
                                          "Super Liked",
                                          "You have super liked this",
                                        );
                                      } catch (e) {
                                        CustomToast.failureToast(
                                          context,
                                          "failed to like",
                                          "Error super liked: ${e.toString()}",
                                        );
                                      }
                                    },
                                    child: Icon(
                                      isSuperLiked
                                          ? IconlyBold.heart
                                          : IconlyLight.heart,
                                      color: ColorManager.vanillaPrimary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () async {
                                      try {
                                        await ref.read(
                                          likedProfileProvider(
                                            otherUserDataId:
                                                otherUserData!.userDataId,
                                            userDataId: myUserDataId,
                                            liked: true,
                                          ).future,
                                        );
                                        setState(() {
                                          isSuperLiked = false;
                                          isLiked = true;
                                          isDisLiked = false;
                                        });
                                        CustomToast.successToast(
                                          context,
                                          "Liked",
                                          "You have liked this",
                                        );
                                      } catch (e) {
                                        CustomToast.failureToast(
                                          context,
                                          "failed to like",
                                          "Error liked: ${e.toString()}",
                                        );
                                      }
                                    },
                                    child: Icon(
                                      isLiked
                                          ? Icons.thumb_up
                                          : Icons.thumb_up_outlined,
                                      color: ColorManager.vanillaPrimary,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  InkWell(
                                    onTap: () async {
                                      try {
                                        await ref.read(
                                          likedProfileProvider(
                                            otherUserDataId:
                                                otherUserData!.userDataId,
                                            userDataId: myUserDataId,
                                            disLiked: true,
                                          ).future,
                                        );
                                        setState(() {
                                          isSuperLiked = false;
                                          isLiked = false;
                                          isDisLiked = true;
                                        });
                                        CustomToast.successToast(
                                          context,
                                          "disliked",
                                          "You have disliked liked this profile",
                                        );
                                      } catch (e) {
                                        CustomToast.failureToast(
                                          context,
                                          "failed to like",
                                          "Error : ${e.toString()}",
                                        );
                                      }
                                    },
                                    child: Icon(
                                      isDisLiked
                                          ? Icons.thumb_down_alt
                                          : Icons.thumb_down_off_alt,
                                      color: ColorManager.vanillaPrimary,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                width: 220,
                                height: 40,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(10),
                                  ),
                                  border: Border.all(
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        isSent = true;

                                        if (sessionsWithChatsSent.isNotEmpty) {
                                          await addPreviousChats(
                                            userDataId: myUserDataId,
                                            otherUserDataId: selectedPageId,
                                            sessionId: sessionsWithChatsSent
                                                .first["sessionId"],
                                          );
                                          selectedSession =
                                              sessionsWithChatsSent
                                                  .first["sessionId"];
                                          selectedSessionTimeStamp =
                                              sessionsWithChatsSent
                                                      .first["timeStamp"]
                                                  as Timestamp;

                                          Map<String, dynamic>
                                          tempSystemPrompt =
                                              await NewFirebaseChats.fetchSessionPrompt(
                                                userDataId: myUserDataId,
                                                // userDataId: selectedPageId,
                                                sessionId: selectedSession,
                                                otherUserDataId: selectedPageId,
                                              );

                                          systemPrompt =
                                              tempSystemPrompt["system_prompt"];
                                          isBackStory =
                                              tempSystemPrompt["isBackStory"];
                                        } else {
                                          allMessage.clear();
                                        }
                                        selectedSentIndex = 0;
                                        selectedReceivedIndex = -1;
                                        setState(() {});
                                      },
                                      child: Container(
                                        height: 30,
                                        width: 80,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: isSent
                                                ? ColorManager.vanillaPrimary
                                                : Colors.transparent,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(4),
                                          ),
                                          color: isSent
                                              ? ColorManager.vanillaPrimary
                                              : Colors.transparent,
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Send",
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                fontSize: 12,
                                                color: isSent
                                                    ? Colors.white
                                                    : Colors.black,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () async {
                                        // try {
                                        isSent = false;

                                        if (sessionsWithChatsReceived
                                            .isNotEmpty) {
                                          await addPreviousChats(
                                            userDataId: myUserDataId,
                                            otherUserDataId: selectedPageId,
                                            sessionId: sessionsWithChatsReceived
                                                .first["sessionId"],
                                          );
                                          selectedSession =
                                              sessionsWithChatsReceived
                                                  .first["sessionId"];
                                          selectedSessionTimeStamp =
                                              sessionsWithChatsReceived
                                                      .first["timeStamp"]
                                                  as Timestamp;

                                          Map<String, dynamic>
                                          tempSystemPrompt =
                                              await NewFirebaseChats.fetchSessionPrompt(
                                                userDataId: myUserDataId,
                                                otherUserDataId: selectedPageId,
                                                sessionId: selectedSession,
                                              );

                                          systemPrompt =
                                              tempSystemPrompt["system_prompt"];
                                          isBackStory =
                                              tempSystemPrompt["isBackStory"];
                                        } else {
                                          allMessage.clear();
                                        }
                                        selectedSentIndex = -1;
                                        selectedReceivedIndex = 0;
                                        setState(() {});
                                      },
                                      child: Container(
                                        height: 30,
                                        width: 80,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: isSent
                                                ? Colors.transparent
                                                : ColorManager.vanillaPrimary,
                                          ),
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(4),
                                          ),
                                          color: isSent
                                              ? Colors.transparent
                                              : ColorManager.vanillaPrimary,
                                        ),
                                        child: Center(
                                          child: Text(
                                            "Received",
                                            style: GoogleFonts.raleway(
                                              textStyle: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: isSent
                                                    ? Colors.black
                                                    : Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      isSent
                                          ? "Your Sessions"
                                          : "Other Session",
                                      textAlign: TextAlign.start,
                                      style: GoogleFonts.raleway(
                                        textStyle: const TextStyle(
                                          color: ColorManager.vanillaTextColor,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (isSent)
                                Column(
                                  children: [
                                    isLoading
                                        ? SizedBox(
                                            height: screenHeight - 360,
                                            width: 300,
                                            child: SkimmeEffect(
                                              shadowList: shadowList,
                                              height: 50,
                                              weight: 300,
                                            ),
                                          )
                                        : SizedBox(
                                            height: screenHeight - 360,
                                            child: sessionsWithChatsSent.isEmpty
                                                ? const Center(
                                                    child: Text("No chats"),
                                                  )
                                                : SingleChildScrollView(
                                                    child: Column(
                                                      children: [
                                                        ListView.builder(
                                                          itemCount:
                                                              sessionsWithChatsSent
                                                                  .length,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          controller:
                                                              ScrollController(
                                                                keepScrollOffset:
                                                                    false,
                                                              ),
                                                          shrinkWrap: true,
                                                          itemBuilder: (context, index) {
                                                            final sessionPrompt =
                                                                sessionsWithChatsSent[index]["sessionPrompt"];
                                                            final sessionId =
                                                                sessionsWithChatsSent[index]["sessionId"];
                                                            final sessionTime =
                                                                (sessionsWithChatsSent[index]["timeStamp"]
                                                                        as Timestamp)
                                                                    .toDate();
                                                            return SizedBox(
                                                              child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Padding(
                                                                    padding:
                                                                        const EdgeInsets.all(
                                                                          8.0,
                                                                        ),
                                                                    child: Container(
                                                                      decoration: BoxDecoration(
                                                                        borderRadius: const BorderRadius.all(
                                                                          Radius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        border: Border.all(
                                                                          color:
                                                                              ColorManager.vanillaPrimary,
                                                                        ),
                                                                        color:
                                                                            selectedSentIndex ==
                                                                                index
                                                                            ? ColorManager.vanillaPrimary
                                                                            : Colors.transparent,
                                                                      ),
                                                                      child: ListTile(
                                                                        leading: Container(
                                                                          width:
                                                                              40,
                                                                          height:
                                                                              40,
                                                                          clipBehavior:
                                                                              Clip.antiAlias,
                                                                          decoration: BoxDecoration(
                                                                            borderRadius: BorderRadius.circular(
                                                                              30,
                                                                            ),
                                                                            border: Border.all(
                                                                              color: Colors.white,
                                                                              width: 2.0,
                                                                            ),
                                                                          ),
                                                                          child: ClipRRect(
                                                                            borderRadius: BorderRadius.circular(
                                                                              16,
                                                                            ),
                                                                            child: Image.network(
                                                                              bot.profileImage ??
                                                                                  "",
                                                                              fit: BoxFit.cover,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        onTap: () async {
                                                                          setState(() {
                                                                            selectedReceivedIndex =
                                                                                -1;
                                                                            selectedSentIndex =
                                                                                index;
                                                                            selectedSession =
                                                                                sessionId;
                                                                            selectedSessionTimeStamp =
                                                                                sessionsWithChatsSent[index]["timeStamp"]
                                                                                    as Timestamp;
                                                                          });

                                                                          Map<
                                                                            String,
                                                                            dynamic
                                                                          >
                                                                          tempSystemPrompt = await NewFirebaseChats.fetchSessionPrompt(
                                                                            userDataId:
                                                                                myUserDataId,
                                                                            otherUserDataId:
                                                                                selectedPageId,
                                                                            sessionId:
                                                                                selectedSession,
                                                                          );

                                                                          systemPrompt =
                                                                              tempSystemPrompt["system_prompt"];
                                                                          isBackStory =
                                                                              tempSystemPrompt["isBackStory"];

                                                                          await addPreviousChats(
                                                                            userDataId:
                                                                                myUserDataId,
                                                                            otherUserDataId:
                                                                                selectedPageId,
                                                                            sessionId:
                                                                                selectedSession,
                                                                          );

                                                                          setState(
                                                                            () {},
                                                                          );
                                                                        },
                                                                        title: Text(
                                                                          sessionPrompt,
                                                                          style: GoogleFonts.raleway(
                                                                            textStyle: TextStyle(
                                                                              fontSize: 12,
                                                                              color:
                                                                                  selectedSentIndex ==
                                                                                      index
                                                                                  ? ColorManager.white
                                                                                  : Colors.black,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        tileColor:
                                                                            selectedSentIndex ==
                                                                                index
                                                                            ? Colors.white
                                                                            : Colors.black,
                                                                        trailing: Padding(
                                                                          padding: const EdgeInsets.symmetric(
                                                                            vertical:
                                                                                4.0,
                                                                          ),
                                                                          child: Column(
                                                                            children: [
                                                                              Text(
                                                                                getTimestamp(
                                                                                  sessionTime,
                                                                                ),
                                                                                style: GoogleFonts.raleway(
                                                                                  textStyle: TextStyle(
                                                                                    color:
                                                                                        selectedSentIndex ==
                                                                                            index
                                                                                        ? Colors.white
                                                                                        : Colors.black,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              const Icon(
                                                                                Icons.more_horiz_outlined,
                                                                                color: ColorManager.white,
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                        if (isLoadingSendMore)
                                                          ElevatedButton(
                                                            onPressed: () async {
                                                              setState(() {
                                                                isLoadingSendUI =
                                                                    true;
                                                              });
                                                              await fetchSessions(
                                                                selectedPage,
                                                              );
                                                              setState(() {
                                                                isLoadingSendUI =
                                                                    false;
                                                              });
                                                            },
                                                            child:
                                                                isLoadingSendUI
                                                                ? CircularProgressIndicator()
                                                                : Text(
                                                                    "Load More",
                                                                  ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                          ),
                                    const SizedBox(height: 10),
                                    SizedBox(
                                      height: 40,
                                      width: 280,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ColorManager.vanillaPrimary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          // minimumSize: Size(width, height),
                                        ),
                                        onPressed: () async {
                                          List<String> userNames = await ref
                                              .read(
                                                fetchUsernamesProvider.future,
                                              );
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return NewSessionDialog(
                                                users: userNames,
                                              );
                                            },
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "New Session",
                                              style: GoogleFonts.raleway(
                                                textStyle: const TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            const Icon(
                                              IconlyLight.plus,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Center(
                                          child: SizedBox(
                                            width: 280,
                                            height: 60,
                                            child: DropdownSearch<String>(
                                              dropdownBuilder: (context, selectedItem) {
                                                return Text(
                                                  selectedItem ?? '',
                                                  style: GoogleFonts.raleway(
                                                    textStyle: const TextStyle(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use variable for primary text color
                                                    ),
                                                  ),
                                                );
                                              },
                                              dropdownButtonProps:
                                                  const DropdownButtonProps(
                                                    color: ColorManager
                                                        .sourcingLight, // Use variable for dropdown button color
                                                  ),
                                              popupProps: PopupProps.menu(
                                                showSearchBox: true,
                                                itemBuilder: (context, item, isSelected) {
                                                  return Container(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 16,
                                                          vertical: 8,
                                                        ),
                                                    color: ColorManager
                                                        .sourcingLight, // Use variable for item background color
                                                    child: Text(
                                                      item,
                                                      style: GoogleFonts.raleway(
                                                        textStyle: const TextStyle(
                                                          color: ColorManager
                                                              .vanillaPrimary, // Use variable for item text color
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                                searchFieldProps: TextFieldProps(
                                                  style: GoogleFonts.raleway(
                                                    textStyle: const TextStyle(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use variable for search field text color
                                                    ),
                                                  ),
                                                  decoration: const InputDecoration(
                                                    fillColor: ColorManager
                                                        .sourcingLight, // Use variable for search field background color
                                                    filled: true,
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                            Radius.circular(12),
                                                          ),
                                                      borderSide: BorderSide(
                                                        color: ColorManager
                                                            .vanillaPrimary, // Use variable for border color
                                                        width: 1,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                showSelectedItems: true,
                                                menuProps: const MenuProps(
                                                  backgroundColor: ColorManager
                                                      .sourcingLight, // Use variable for menu background color
                                                ),
                                              ),
                                              items: userPageNames,
                                              dropdownDecoratorProps: DropDownDecoratorProps(
                                                baseStyle: GoogleFonts.raleway(
                                                  textStyle: const TextStyle(
                                                    color: ColorManager
                                                        .vanillaPrimary, // Use variable for base text color
                                                  ),
                                                ),
                                                dropdownSearchDecoration: InputDecoration(
                                                  fillColor: ColorManager
                                                      .sourcingLight, // Use variable for dropdown search background color
                                                  filled: true,
                                                  floatingLabelBehavior:
                                                      FloatingLabelBehavior
                                                          .auto,
                                                  focusColor: ColorManager
                                                      .sourcingLight, // Use variable for focus color
                                                  focusedBorder: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    borderSide: const BorderSide(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use variable for focused border color
                                                    ),
                                                  ),
                                                  labelStyle: GoogleFonts.raleway(
                                                    textStyle: const TextStyle(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use variable for label text color
                                                    ),
                                                  ),
                                                  labelText:
                                                      "User you have had a chat with",
                                                  hintText: "Search user",
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    borderSide: const BorderSide(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use variable for border color
                                                      width: 1,
                                                    ),
                                                  ),
                                                  hintStyle: GoogleFonts.raleway(
                                                    textStyle: const TextStyle(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use variable for hint text color
                                                    ),
                                                  ),
                                                  floatingLabelStyle:
                                                      GoogleFonts.raleway(
                                                        textStyle: const TextStyle(
                                                          color: ColorManager
                                                              .vanillaPrimary, // Use variable for floating label color
                                                        ),
                                                      ),
                                                  floatingLabelAlignment:
                                                      FloatingLabelAlignment
                                                          .start,
                                                ),
                                              ),
                                              onChanged: (userName) async {
                                                allMessage.clear();
                                                sessionSendLimit = 1;
                                                sessionReceivedLimit = 1;
                                                await fetchSessions(userName);
                                                final selectedUser =
                                                    userChatPages.firstWhere(
                                                      (user) =>
                                                          user['userName'] ==
                                                          userName,
                                                      orElse: () => {},
                                                    );

                                                selectedPage = userName;
                                                selectedPageId =
                                                    selectedUser["userDataId"];

                                                otherUserData =
                                                    await FirebaseUserData.getUserDataUsingDataId(
                                                      selectedPageId,
                                                    );

                                                try {
                                                  setState(() {
                                                    bot = ChatUser(
                                                      id: "2",
                                                      firstName: userName,
                                                      profileImage:
                                                          otherUserData!
                                                              .userProfilePic,
                                                    );

                                                    if (sessionsWithChatsSent
                                                            .isNotEmpty ||
                                                        sessionsWithChatsReceived
                                                            .isNotEmpty) {
                                                      Timestamp latestSentTime =
                                                          sessionsWithChatsSent
                                                              .isNotEmpty
                                                          ? (sessionsWithChatsSent
                                                                        .first["timeStamp"]
                                                                    as Timestamp? ??
                                                                Timestamp(0, 0))
                                                          : Timestamp(0, 0);

                                                      Timestamp
                                                      latestReceivedTime =
                                                          sessionsWithChatsReceived
                                                              .isNotEmpty
                                                          ? (sessionsWithChatsReceived
                                                                        .first["timeStamp"]
                                                                    as Timestamp? ??
                                                                Timestamp(0, 0))
                                                          : Timestamp(0, 0);

                                                      if (latestSentTime
                                                          .toDate()
                                                          .isAfter(
                                                            latestReceivedTime
                                                                .toDate(),
                                                          )) {
                                                        selectedSession =
                                                            sessionsWithChatsSent
                                                                .first["sessionId"] ??
                                                            '';
                                                        selectedSessionTimeStamp =
                                                            latestSentTime;
                                                        selectedSentIndex = 0;
                                                        selectedReceivedIndex =
                                                            -1;
                                                        isSent = true;
                                                      } else {
                                                        // Latest session is from received chats
                                                        selectedSession =
                                                            sessionsWithChatsReceived
                                                                .first["sessionId"] ??
                                                            '';
                                                        selectedSessionTimeStamp =
                                                            latestReceivedTime;
                                                        selectedSentIndex = -1;
                                                        selectedReceivedIndex =
                                                            0;
                                                        isSent = false;
                                                      }
                                                    }
                                                  });
                                                  await addPreviousChats(
                                                    userDataId: myUserDataId,
                                                    otherUserDataId:
                                                        selectedUser["userDataId"],
                                                    sessionId: selectedSession,
                                                  );
                                                } catch (e) {
                                                  print(
                                                    "Error fetching User you chat with ${e.toString()}",
                                                  );
                                                }
                                                setState(() {});
                                              },
                                              selectedItem: selectedPage,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              if (!isSent)
                                Column(
                                  children: [
                                    isLoading
                                        ? SizedBox(
                                            height: screenHeight - 365,
                                            width: 300,
                                            child: SkimmeEffect(
                                              shadowList: shadowList,
                                              height: 50,
                                              weight: 300,
                                            ),
                                          )
                                        : SizedBox(
                                            height: screenHeight - 365,
                                            child:
                                                sessionsWithChatsReceived
                                                    .isEmpty
                                                ? const Center(
                                                    child: Text("No chats"),
                                                  )
                                                : SingleChildScrollView(
                                                    child: Column(
                                                      children: [
                                                        ListView.builder(
                                                          itemCount:
                                                              sessionsWithChatsReceived
                                                                  .length,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          controller:
                                                              ScrollController(
                                                                keepScrollOffset:
                                                                    false,
                                                              ),
                                                          shrinkWrap: true,
                                                          itemBuilder: (context, index) {
                                                            final sessionPrompt =
                                                                sessionsWithChatsReceived[index]["sessionPrompt"];
                                                            final sessionId =
                                                                sessionsWithChatsReceived[index]["sessionId"];
                                                            final sessionTime =
                                                                (sessionsWithChatsReceived[index]["timeStamp"]
                                                                        as Timestamp)
                                                                    .toDate();
                                                            return SizedBox(
                                                              child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .center,
                                                                children: [
                                                                  Padding(
                                                                    padding:
                                                                        const EdgeInsets.all(
                                                                          8.0,
                                                                        ),
                                                                    child: Container(
                                                                      decoration: BoxDecoration(
                                                                        borderRadius: const BorderRadius.all(
                                                                          Radius.circular(
                                                                            10,
                                                                          ),
                                                                        ),
                                                                        border: Border.all(
                                                                          color:
                                                                              ColorManager.vanillaPrimary,
                                                                        ),
                                                                        color:
                                                                            selectedReceivedIndex ==
                                                                                index
                                                                            ? ColorManager.vanillaPrimary
                                                                            : Colors.transparent,
                                                                      ),
                                                                      child: ListTile(
                                                                        onTap: () async {
                                                                          setState(() {
                                                                            selectedReceivedIndex =
                                                                                index;
                                                                            selectedSentIndex =
                                                                                -1;
                                                                            selectedSession =
                                                                                sessionId;

                                                                            selectedSessionTimeStamp =
                                                                                sessionsWithChatsReceived[index]["timeStamp"]
                                                                                    as Timestamp;
                                                                          });

                                                                          Map<
                                                                            String,
                                                                            dynamic
                                                                          >
                                                                          tempSystemPrompt = await NewFirebaseChats.fetchSessionPrompt(
                                                                            userDataId:
                                                                                myUserDataId,
                                                                            otherUserDataId:
                                                                                selectedPageId,
                                                                            sessionId:
                                                                                selectedSession,
                                                                          );
                                                                          systemPrompt =
                                                                              tempSystemPrompt["system_prompt"];
                                                                          isBackStory =
                                                                              tempSystemPrompt["isBackStory"];

                                                                          await addPreviousChats(
                                                                            userDataId:
                                                                                myUserDataId,
                                                                            otherUserDataId:
                                                                                selectedPageId,
                                                                            sessionId:
                                                                                selectedSession,
                                                                          );

                                                                          setState(
                                                                            () {},
                                                                          );
                                                                        },
                                                                        title: Text(
                                                                          sessionPrompt,
                                                                          style: GoogleFonts.raleway(
                                                                            textStyle: TextStyle(
                                                                              fontSize: 12,
                                                                              color:
                                                                                  selectedReceivedIndex ==
                                                                                      index
                                                                                  ? ColorManager.white
                                                                                  : Colors.black,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        trailing: Padding(
                                                                          padding: const EdgeInsets.symmetric(
                                                                            vertical:
                                                                                4.0,
                                                                          ),
                                                                          child: Column(
                                                                            children: [
                                                                              Text(
                                                                                getTimestamp(
                                                                                  sessionTime,
                                                                                ),
                                                                                style: GoogleFonts.raleway(
                                                                                  textStyle: TextStyle(
                                                                                    color:
                                                                                        selectedReceivedIndex ==
                                                                                            index
                                                                                        ? ColorManager.white
                                                                                        : Colors.black,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              const Icon(
                                                                                Icons.more_horiz_outlined,
                                                                                color:
                                                                                    // selectedReceivedIndex == index ? Colors.black :
                                                                                    Colors.white,
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                        tileColor:
                                                                            selectedReceivedIndex ==
                                                                                index
                                                                            ? Colors.black
                                                                            : Colors.white,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            );
                                                          },
                                                        ),
                                                        if (isLoadingReceivedMore)
                                                          ElevatedButton(
                                                            onPressed: () async {
                                                              setState(() {
                                                                isLoadingReceivedUI =
                                                                    true;
                                                              });
                                                              await fetchSessions(
                                                                selectedPage,
                                                              );
                                                              setState(() {
                                                                isLoadingReceivedUI =
                                                                    false;
                                                              });
                                                            },
                                                            child:
                                                                isLoadingReceivedUI
                                                                ? CircularProgressIndicator()
                                                                : Text(
                                                                    "Load More",
                                                                  ),
                                                          ),
                                                      ],
                                                    ),
                                                  ),
                                          ),
                                    const SizedBox(height: 20),
                                    SizedBox(
                                      height: 40,
                                      width: 280,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              ColorManager.vanillaPrimary,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          // minimumSize: Size(width, height),
                                        ),
                                        onPressed: () async {
                                          List<String> userNames = await ref
                                              .read(
                                                fetchUsernamesProvider.future,
                                              );
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return NewSessionDialog(
                                                users: userNames,
                                              );
                                            },
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            Text(
                                              "New Session",
                                              style: GoogleFonts.raleway(
                                                textStyle: const TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                            const Icon(
                                              IconlyLight.plus,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    if (!isSent)
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Center(
                                            child: SizedBox(
                                              width: 280,
                                              height: 60,
                                              child: DropdownSearch<String>(
                                                popupProps: PopupProps.menu(
                                                  showSearchBox: true,
                                                  itemBuilder: (context, item, isSelected) {
                                                    return Container(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 16,
                                                            vertical: 8,
                                                          ),
                                                      color: ColorManager
                                                          .sourcingLight, // Use sourcingLight for item background color
                                                      child: Text(
                                                        item,
                                                        style: GoogleFonts.raleway(
                                                          textStyle: const TextStyle(
                                                            color: ColorManager
                                                                .vanillaPrimary, // Use vanillaPrimary for item text color
                                                          ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  searchFieldProps: TextFieldProps(
                                                    style: GoogleFonts.raleway(
                                                      textStyle: const TextStyle(
                                                        color: ColorManager
                                                            .vanillaPrimary, // Use vanillaPrimary for search field text color
                                                      ),
                                                    ),
                                                    decoration: const InputDecoration(
                                                      fillColor: ColorManager
                                                          .sourcingLight, // Use sourcingLight for search field background color
                                                      filled: true,
                                                      border: OutlineInputBorder(
                                                        borderRadius:
                                                            BorderRadius.all(
                                                              Radius.circular(
                                                                12,
                                                              ),
                                                            ),
                                                        borderSide: BorderSide(
                                                          color: ColorManager
                                                              .vanillaPrimary, // Use vanillaPrimary for border color
                                                          width: 1,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  showSelectedItems: true,
                                                  menuProps: const MenuProps(
                                                    backgroundColor: ColorManager
                                                        .sourcingLight, // Use sourcingLight for menu background color
                                                  ),
                                                ),
                                                items: userPageNames,
                                                dropdownDecoratorProps: DropDownDecoratorProps(
                                                  baseStyle: GoogleFonts.raleway(
                                                    textStyle: const TextStyle(
                                                      color: ColorManager
                                                          .vanillaPrimary, // Use vanillaPrimary for base text color
                                                    ),
                                                  ),
                                                  dropdownSearchDecoration: InputDecoration(
                                                    fillColor: ColorManager
                                                        .sourcingLight, // Use sourcingLight for dropdown search background color
                                                    filled: true,
                                                    floatingLabelBehavior:
                                                        FloatingLabelBehavior
                                                            .auto,
                                                    focusColor: ColorManager
                                                        .sourcingLight, // Use sourcingLight for focus color
                                                    focusedBorder: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      borderSide: const BorderSide(
                                                        color: ColorManager
                                                            .vanillaPrimary, // Use vanillaPrimary for focused border color
                                                      ),
                                                    ),
                                                    labelStyle: GoogleFonts.raleway(
                                                      textStyle: const TextStyle(
                                                        color: ColorManager
                                                            .vanillaPrimary, // Use vanillaPrimary for label text color
                                                      ),
                                                    ),
                                                    labelText:
                                                        "User you have had a chat with",
                                                    hintText: "Search user",
                                                    border: OutlineInputBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            12,
                                                          ),
                                                      borderSide: const BorderSide(
                                                        color: ColorManager
                                                            .vanillaPrimary, // Use vanillaPrimary for border color
                                                        width: 1,
                                                      ),
                                                    ),
                                                    hintStyle: GoogleFonts.raleway(
                                                      textStyle: const TextStyle(
                                                        color: ColorManager
                                                            .vanillaPrimary, // Use vanillaPrimary for hint text color
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                    ),
                                                    floatingLabelStyle:
                                                        GoogleFonts.raleway(
                                                          textStyle: const TextStyle(
                                                            color: ColorManager
                                                                .vanillaPrimary, // Use vanillaPrimary for floating label color
                                                          ),
                                                        ),
                                                    floatingLabelAlignment:
                                                        FloatingLabelAlignment
                                                            .start,
                                                  ),
                                                ),
                                                onChanged: (username) async {
                                                  allMessage.clear();
                                                  sessionSendLimit = 1;
                                                  sessionReceivedLimit = 1;
                                                  await fetchSessions(username);
                                                  final selectedUser =
                                                      userChatPages.firstWhere(
                                                        (user) =>
                                                            user['userName'] ==
                                                            username,
                                                        orElse: () => {},
                                                      );

                                                  selectedPage = username;
                                                  selectedPageId =
                                                      selectedUser["userDataId"];
                                                  otherUserData =
                                                      await FirebaseUserData.getUserDataUsingDataId(
                                                        selectedPageId,
                                                      );
                                                  selectedPage = username;
                                                  bot = ChatUser(
                                                    id: "2",
                                                    firstName: username,
                                                    profileImage: otherUserData!
                                                        .userProfilePic,
                                                  );
                                                  setState(() {});
                                                  try {
                                                    Map<String, bool>
                                                    getLikesStatus = await ref
                                                        .read(
                                                          getLikedStatusProvider(
                                                            myUserDataId:
                                                                myUserDataId,
                                                            otherUserDataId:
                                                                otherUserData!
                                                                    .userDataId,
                                                          ).future,
                                                        );

                                                    isSuperLiked =
                                                        getLikesStatus["superLiked"] ??
                                                        false;

                                                    isLiked =
                                                        getLikesStatus["liked"] ??
                                                        false;

                                                    isDisLiked =
                                                        getLikesStatus["disLiked"] ??
                                                        false;
                                                  } catch (e) {
                                                    print(
                                                      "error getting liked ${e.toString()}",
                                                    );
                                                  }

                                                  try {
                                                    selectedPageId =
                                                        otherUserData!
                                                            .userDataId;

                                                    if (sessionsWithChatsSent
                                                            .isNotEmpty ||
                                                        sessionsWithChatsReceived
                                                            .isNotEmpty) {
                                                      Timestamp latestSentTime =
                                                          sessionsWithChatsSent
                                                              .isNotEmpty
                                                          ? (sessionsWithChatsSent
                                                                        .first["timeStamp"]
                                                                    as Timestamp? ??
                                                                Timestamp(0, 0))
                                                          : Timestamp(0, 0);

                                                      Timestamp
                                                      latestReceivedTime =
                                                          sessionsWithChatsReceived
                                                              .isNotEmpty
                                                          ? (sessionsWithChatsReceived
                                                                        .first["timeStamp"]
                                                                    as Timestamp? ??
                                                                Timestamp(0, 0))
                                                          : Timestamp(0, 0);

                                                      if (latestSentTime
                                                          .toDate()
                                                          .isAfter(
                                                            latestReceivedTime
                                                                .toDate(),
                                                          )) {
                                                        selectedSession =
                                                            sessionsWithChatsSent
                                                                .first["sessionId"] ??
                                                            '';
                                                        selectedSessionTimeStamp =
                                                            latestSentTime;
                                                        selectedSentIndex = 0;
                                                        selectedReceivedIndex =
                                                            -1;
                                                        isSent = true;
                                                      } else {
                                                        // Latest session is from received chats
                                                        selectedSession =
                                                            sessionsWithChatsReceived
                                                                .first["sessionId"] ??
                                                            '';
                                                        selectedSessionTimeStamp =
                                                            latestReceivedTime;
                                                        selectedSentIndex = -1;
                                                        selectedReceivedIndex =
                                                            0;
                                                        isSent = false;
                                                      }
                                                    }

                                                    await addPreviousChats(
                                                      userDataId: myUserDataId,
                                                      otherUserDataId:
                                                          otherUserData!
                                                              .userDataId,
                                                      sessionId:
                                                          selectedSession,
                                                    );
                                                  } catch (e) {
                                                    print(
                                                      "Error fetching User you chat with ${e.toString()}",
                                                    );
                                                  }

                                                  setState(() {});
                                                },
                                                selectedItem: selectedPage,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 10),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: screenHeight - 100,
                        // width: screenWidth - 340,
                        width: isSmallerDevice
                            ? screenWidth
                            : screenWidth - 340,
                        child: GestureDetector(
                          onTap: () {},
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: isSmallerDevice ? 0 : 80.0,
                            ),
                            child: GestureDetector(
                              onTap: () {},
                              child: DashChat(
                                typingUsers: botTyping,
                                currentUser: myself,
                                messages: allMessage,
                                // scrollToBottomOptions: ScrollToBottomOptions(),
                                messageListOptions: MessageListOptions(
                                  scrollController: screenWidth < 500
                                      ? null
                                      : _scrollController,
                                ),

                                inputOptions: InputOptions(
                                  textInputAction: TextInputAction.newline,
                                  inputMaxLines: 3,
                                  sendOnEnter: false,
                                  inputDecoration: InputDecoration(
                                    contentPadding: const EdgeInsets.all(8),
                                    constraints: const BoxConstraints(
                                      minHeight: 20,
                                    ),
                                    fillColor: ColorManager.sourcingLight,
                                    filled: true,
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: ColorManager.vanillaPrimary,
                                        width: 1,
                                      ),
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: ColorManager.vanillaPrimary,
                                        width: 1,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: ColorManager.vanillaPrimary,
                                        width: 1,
                                      ),
                                    ),
                                    disabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: ColorManager.vanillaPrimary,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  inputTextStyle: GoogleFonts.raleway(
                                    textStyle: const TextStyle(fontSize: 16),
                                  ),
                                  sendButtonBuilder: (send) {
                                    _focusKeyBoardNode.requestFocus();
                                    return Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: InkWell(
                                        onTap: () => send(),
                                        child: const Icon(
                                          IconlyLight.send,
                                          color: ColorManager.vanillaPrimary,
                                        ),
                                      ),
                                    );
                                  },
                                  alwaysShowSend: true,
                                  focusNode: screenWidth < 500
                                      ? null
                                      : _focusKeyBoardNode,
                                  leading: [
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: InkWell(
                                          onTap: () async {
                                            // for [Web Build]
                                            uploadFile();
                                          },
                                          child: const Icon(
                                            IconlyLight.plus,
                                            color: ColorManager.vanillaPrimary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                  textController: dashChatTextController,
                                  trailing: [
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: InkWell(
                                          onTap: _speechToText.isNotListening
                                              ? _startListening
                                              : _stopListening,
                                          child: Icon(
                                            isMicOn
                                                ? IconlyBold.voice
                                                : IconlyLight.voice,
                                            color: ColorManager.vanillaPrimary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                  cursorStyle: const CursorStyle(
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                                messageOptions: MessageOptions(
                                  messageTextBuilder:
                                      (message, previousMessage, nextMessage) {
                                        if (message.user.id == "1") {
                                          return Text(
                                            message.text,
                                            style: GoogleFonts.raleway(
                                              textStyle: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.white,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          );
                                        } else {
                                          return Text(
                                            message.text,
                                            style: GoogleFonts.raleway(
                                              textStyle: const TextStyle(
                                                fontSize: 14,
                                                color: ColorManager
                                                    .vanillaLightTextColor,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                  messageDecorationBuilder:
                                      (message, previousMessage, nextMessage) {
                                        if (message.user.id == "1") {
                                          return BoxDecoration(
                                            color: ColorManager.vanillaPrimary
                                                .withOpacity(0.6),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            border: Border.all(
                                              color:
                                                  ColorManager.vanillaPrimary,
                                              width: 1,
                                            ),
                                          );
                                        } else {
                                          return BoxDecoration(
                                            color: ColorManager.sourcingLight
                                                .withOpacity(0.6),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            border: Border.all(
                                              color: ColorManager.sourcingLight,
                                              width: 1,
                                            ),
                                          );
                                        }
                                      },
                                  messageMediaBuilder: (s, a, v) {
                                    if (s.medias!.first.type ==
                                        MediaType.image) {
                                      print(
                                        "This is image url ${s.medias!.first.url}",
                                      );
                                      return Image.network(
                                        s.medias!.first.url,
                                        height: 200,
                                        width: 200,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Image.network(
                                            "https://firebasestorage.googleapis.com/v0/b/servervanilla2026.appspot.com/o/default%2FerrorImage.png?alt=media&token=0195f441-9e65-428c-a0d5-0a43ba714d43",
                                          );
                                        },
                                      );
                                    } else if (s.medias!.first.type ==
                                        MediaType.file) {
                                      // Handle the file case
                                      String fileUrl = s.medias!.first.url;

                                      String fullFileName = Uri.decodeComponent(
                                        fileUrl.split('/').last.split('?')[0],
                                      );
                                      String fileName = fullFileName
                                          .split('.')
                                          .first;

                                      String desiredFileName = fileName
                                          .split('/')
                                          .last;

                                      String fileExtension = fullFileName
                                          .split('.')
                                          .last
                                          .toLowerCase();

                                      return Column(
                                        children: [
                                          ListTile(
                                            title: Text(desiredFileName),
                                            subtitle: Text(
                                              "File type: $fileExtension",
                                            ),
                                            trailing: const Icon(
                                              Icons.file_download,
                                            ),
                                          ),
                                        ],
                                      );
                                    } else {
                                      print(
                                        "This is video url ${s.medias!.first.url}",
                                      );
                                      _controller =
                                          vp.VideoPlayerController.networkUrl(
                                            Uri.parse(
                                              // s.medias!.first.url,
                                              "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4",
                                            ),
                                          );
                                      _initializeVideoPlayerFuture = _controller
                                          .initialize();

                                      return FutureBuilder(
                                        future: _initializeVideoPlayerFuture,
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.done) {
                                            // If the VideoPlayerController has finished initialization, use
                                            // the data it provides to limit the aspect ratio of the video.
                                            return SizedBox(
                                              height: 300,
                                              width: 200,
                                              child: Stack(
                                                children: [
                                                  SizedBox(
                                                    height: 300,
                                                    width: 200,
                                                    child: AspectRatio(
                                                      aspectRatio: _controller
                                                          .value
                                                          .aspectRatio,
                                                      // Use the VideoPlayer widget to display the video.
                                                      child: vp.VideoPlayer(
                                                        _controller,
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    right: 30,
                                                    bottom: 10,
                                                    child: GestureDetector(
                                                      onTap: () {
                                                        if (_controller
                                                            .value
                                                            .isPlaying) {
                                                          _controller.pause();
                                                        } else {
                                                          _controller.play();
                                                        }
                                                        // setState(() {});
                                                      },
                                                      child: Icon(
                                                        _controller
                                                                .value
                                                                .isPlaying
                                                            ? Icons.pause
                                                            : Icons.play_arrow,
                                                        color: Colors.black,
                                                        size: 24,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          } else {
                                            // If the VideoPlayerController is still initializing, show a
                                            // loading spinner.
                                            return const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            );
                                          }
                                        },
                                      );
                                    }
                                    // return Image.network(
                                    //   s.medias!.first.url,
                                    //   height: 200,
                                    //   width: 200,
                                    // );
                                  },
                                  showOtherUsersAvatar: true,

                                  avatarBuilder:
                                      (p0, onPressAvatar, onLongPressAvatar) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8.0,
                                          ),
                                          child: Container(
                                            height: 24,
                                            width: 24,
                                            padding: const EdgeInsets.all(
                                              2.0,
                                            ), // Space between the image and the border
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.white, // Border color
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: ColorManager
                                                    .vanillaPrimary, // Border color
                                                width: 1.0, // Border width
                                              ),
                                            ),
                                            child: CircleAvatar(
                                              backgroundImage: NetworkImage(
                                                p0.profileImage ?? "",
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                  top: (message, previousMessage, nextMessage) {
                                    if (message.user.id == "1") {
                                      return Text(
                                        myself.firstName ?? "",
                                        style: const TextStyle(
                                          color: ColorManager
                                              .vanillaLightTextColor,
                                          fontSize: 10,
                                        ),
                                      );
                                    } else {
                                      return Container();
                                    }
                                  },
                                  showCurrentUserAvatar: true,
                                  showOtherUsersName: true,
                                  showTime: true,
                                  messageTimeBuilder: (message, isOwnMessage) {
                                    return Text(
                                      "${message.createdAt.hour.toString()}: ${message.createdAt.minute.toString()}",
                                    );
                                  },
                                  userNameBuilder: (user) {
                                    return Text(
                                      user.firstName ?? "",
                                      style: GoogleFonts.raleway(
                                        textStyle: const TextStyle(
                                          color: ColorManager
                                              .vanillaLightTextColor,
                                          fontSize: 10,
                                        ),
                                      ),
                                    );
                                  },
                                  bottom:
                                      (message, previousMessage, nextMessage) {
                                        if (message.user.id == "2") {
                                          return RatingBar.builder(
                                            initialRating: 0,
                                            minRating: 1,
                                            direction: Axis.horizontal,
                                            allowHalfRating: true,
                                            itemCount: 5,
                                            glow: true,
                                            itemSize: 16,
                                            itemPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 4.0,
                                                ),
                                            itemBuilder: (context, _) =>
                                                const Icon(
                                                  Icons.star,
                                                  color: Colors.amber,
                                                ),
                                            onRatingUpdate: (rating) async {
                                              final currentChat =
                                                  currentUserChats.firstWhere(
                                                    (entry) =>
                                                        entry["appResponse"] ==
                                                        message.text,
                                                  );
                                              await ref.read(
                                                rateResponseProvider(
                                                  chatId: currentChat["chatId"],
                                                  stars: rating,
                                                  userId:
                                                      otherUserData!.userDataId,
                                                ).future,
                                              );
                                              CustomToast.successToast(
                                                context,
                                                "Rating sent ",
                                                "Thanks for rating",
                                              );
                                            },
                                          );
                                        } else {
                                          return Container();
                                        }
                                      },
                                  maxWidth: isSmallerDevice ? 280 : 400,

                                  // currentUserTextColor:
                                  //     ColorManager.vanillaTextColor,
                                  // currentUserContainerColor: Color(0xffFF928E),
                                  // containerColor: Color(0xffFF928E),
                                ),
                                onSend: (ChatMessage message) async {
                                  botTyping.add(bot);
                                  allMessage.insert(0, message);
                                  setState(() {});
                                  Map<String, dynamic>
                                  fetchedOtherSystemPrompt2 =
                                      await NewFirebaseChats.fetchSessionPrompt(
                                        otherUserDataId:
                                            otherUserData!.userDataId,
                                        userDataId: myUserData!.userDataId,
                                        sessionId: selectedSession,
                                      );

                                  systemPrompt =
                                      fetchedOtherSystemPrompt2['system_prompt'];
                                  Map<String, dynamic> fromOpenAi = {};
                                  if (isOpenAi) {
                                    fromOpenAi = await ref.read(
                                      addOpenAiMessageProvider(
                                        messageType: MessageType.text,
                                        responses: [],
                                        backStory:
                                            fetchedOtherSystemPrompt2['system_prompt'],
                                        chatId: isSent ? "" : lastChatId,
                                        myUserDataId: myUserData!.userDataId,
                                        otherUserId: otherUserData!.userId,
                                        myPageId: myUserData!.userDataId,
                                        otherPageId: otherUserData!.userDataId,
                                        otherUserDataId:
                                            otherUserData!.userDataId,
                                        previousChats: currentUserChats,
                                        isSent: isSent,
                                        sessionId: selectedSession,
                                        prompt: message.text,
                                        backText: "",
                                        otherUser: otherUserData!.userName,
                                        askedUser: myUserData!.userName,
                                        answer: "",
                                      ).future,
                                    );
                                  }

                                  if (!isSent) {
                                    await NewFirebaseChats.updateOtherChat(
                                      otherUserDataId:
                                          otherUserData!.userDataId,
                                      myUserDataId: myUserData!.userDataId,
                                      sessionId: selectedSession,
                                      isSent: isSent,
                                      chatId: lastChatId,
                                      prompt: message.text,
                                      response: lastChatAppResponse,
                                      messageType: MessageType.text,
                                    );

                                    await NewFirebaseChats.addOtherChat(
                                      exsistingChatId: fromOpenAi["chatId"],
                                      appResponse: fromOpenAi["response"],
                                      otherUserDataId: myUserData!.userDataId,
                                      userDataId: otherUserData!.userDataId,
                                      userInput: "",
                                      sessionId: selectedSession,
                                      isSent: isSent,
                                      messageType: MessageType.text,
                                    );
                                  } else {
                                    await NewFirebaseChats.addOtherChat(
                                      exsistingChatId: fromOpenAi["chatId"],
                                      appResponse: fromOpenAi["response"],
                                      otherUserDataId: myUserData!.userDataId,
                                      userDataId: otherUserData!.userDataId,
                                      userInput: message.text,
                                      // otherUserDataId: otherUserData!.userDataId,
                                      // myPageId: myUserData!.userDataId,
                                      sessionId: selectedSession,
                                      isSent: isSent,
                                      messageType: MessageType.text,
                                      // chatId: fromOpenAi["chatId"],
                                      // prompt: widget.userMap.promptOrPost,
                                      // response: fromOpenAi["response"],
                                    );
                                  }

                                  await addPreviousChats(
                                    userDataId: myUserDataId,
                                    otherUserDataId: selectedPageId,
                                    sessionId: selectedSession,
                                  );
                                  botTyping.remove(bot);
                                  setState(() {});
                                  await NewFirebaseChats.updateChatTimeStamp(
                                    userDataId: myUserData!.userDataId,
                                    chatTime: Timestamp.now(),
                                    sessionTime: selectedSessionTimeStamp,
                                    userName: otherUserData!.userName,
                                  );

                                  await NewFirebaseChats.updateChatTimeStamp(
                                    userDataId: otherUserData!.userDataId,
                                    chatTime: Timestamp.now(),
                                    sessionTime: selectedSessionTimeStamp,
                                    userName: myUserData!.userName,
                                  );

                                  await NewFirebaseChats.updateMyUserChatTimestamp(
                                    userDataId: myUserData!.userDataId,
                                    otherDataId: otherUserData!.userDataId,
                                    newTime: Timestamp.now(),
                                  );

                                  await NewFirebaseChats.updateMyUserChatTimestamp(
                                    userDataId: otherUserData!.userDataId,
                                    otherDataId: myUserData!.userDataId,
                                    newTime: Timestamp.now(),
                                  );
                                },
                                // scrollToBottomOptions:
                                //     ScrollToBottomOptions(disabled: true),
                                // }
                                // },
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      drawer: startDrawer(screenHeight: screenHeight, context: context),
      endDrawer: ProfileDrawer(
        updateProfile: () {},
        homeUserName: myself.firstName ?? "",
        myUserDataId: "",
        userProfile: myself.profileImage ?? "",
        userTagline: myUserData != null ? myUserData!.tagLine : "",
        onLogOut: () {
          context.go("/");
          setState(() {});
        },
        isAdmin: adminCheck,
        isChat: false,
        isHome: true,
        isAnonymous: FirebaseAuth.instance.currentUser!.isAnonymous,
      ),
    );
  }

  /// This has to happen only once per app
  void _initSpeech() async {
    try {
      _speechEnabled = await _speechToText.initialize();
    } catch (e) {
      print("Speech error ${e.toString()}");
      // CustomToast.failureToast(
      //     context, "Not given mic access", "Mic doesn't have access");
    }
    setState(() {});
  }

  void _startListening() async {
    setState(() {
      isMicOn = true;
    });
    if (_speechEnabled) {
      try {
        await _speechToText.listen(onResult: _onSpeechResult);
      } catch (e) {
        print("Speech error : ${e.toString()}");
        CustomToast.failureToast(context, "Mic isn't enabled", e.toString());
      }
    } else {
      CustomToast.failureToast(
        context,
        "Mic isn't enabled",
        "Please allow mic for this site",
      );
    }

    setState(() {});
  }

  void _stopListening() async {
    setState(() {
      isMicOn = false;
    });
    await _speechToText.stop();
    setState(() {});
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = result.recognizedWords;
      dashChatTextController.text = _lastWords;
    });
  }

  void _scrollMessages(double offset) {
    _scrollController.animateTo(
      _scrollController.offset + offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<String> uploadMedia({
    required String userName,
    required String fileType,
    required String filename,
    required Uint8List uploadedFile,
    required String sessionId,
  }) async {
    String documentURL = "";
    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference refe = storage.ref().child(
        'chats/$userName/$fileType/$filename',
      );
      UploadTask uploadTask = refe.putData(uploadedFile);

      TaskSnapshot snapshot = await uploadTask.whenComplete(() {
        CustomToast.successToast(context, "Document uploaded", "");
      });

      documentURL = await snapshot.ref.getDownloadURL();
    } catch (e) {
      CustomToast.failureToast(context, "Document upload failed", e.toString());
    }

    return documentURL;
  }

  void _sendMessage(String message) async {
    // hideSuggestions = true;
    botTyping.add(bot);
    allMessage.insert(
      0,
      ChatMessage(user: myself, createdAt: DateTime.now(), text: message),
    );
    // chatSuggestions.clear();
    setState(() {});

    Map<String, dynamic> fromOpenAi = {};
    if (isOpenAi) {
      Map<String, dynamic> fetchedOtherSystemPrompt2 =
          await NewFirebaseChats.fetchSessionPrompt(
            otherUserDataId: otherUserData!.userDataId,
            userDataId: myUserData!.userDataId,
            sessionId: selectedSession,
          );

      systemPrompt = fetchedOtherSystemPrompt2['system_prompt'];

      fromOpenAi = await ref.read(
        addOpenAiMessageProvider(
          messageType: MessageType.text,
          responses: [],
          backStory: fetchedOtherSystemPrompt2['system_prompt'],
          chatId: isSent ? "" : lastChatId,
          myUserDataId: myUserData!.userDataId,
          myPageId: myUserData!.userDataId,
          otherPageId: otherUserData!.userDataId,
          otherUserDataId: otherUserData!.userDataId,
          previousChats: currentUserChats,
          otherUserId: otherUserData!.userId,
          isSent: isSent,
          sessionId: selectedSession,
          prompt: message,
          backText: "",
          otherUser: otherUserData!.userName,
          askedUser: myUserData!.userName,
          answer: "",
        ).future,
      );
    }

    if (!isSent) {
      await NewFirebaseChats.updateOtherChat(
        otherUserDataId: otherUserData!.userDataId,
        myUserDataId: myUserData!.userDataId,
        sessionId: selectedSession,
        isSent: isSent,
        chatId: lastChatId,
        prompt: message,
        response: lastChatAppResponse,
        messageType: MessageType.text,
      );

      await NewFirebaseChats.addOtherChat(
        exsistingChatId: fromOpenAi["chatId"],
        appResponse: fromOpenAi["response"],
        otherUserDataId: myUserData!.userDataId,
        userDataId: otherUserData!.userDataId,
        userInput: "",
        sessionId: selectedSession,
        isSent: isSent,
        messageType: MessageType.text,
      );
    } else {
      await NewFirebaseChats.addOtherChat(
        exsistingChatId: fromOpenAi["chatId"],
        appResponse: fromOpenAi["response"],
        otherUserDataId: myUserData!.userDataId,
        userDataId: otherUserData!.userDataId,
        userInput: message,
        // otherUserDataId: otherUserData!.userDataId,
        // myPageId: myUserData!.userDataId,
        sessionId: selectedSession,
        isSent: isSent,
        messageType: MessageType.text,
        // chatId: fromOpenAi["chatId"],
        // prompt: widget.userMap.promptOrPost,
        // response: fromOpenAi["response"],
      );
    }

    await addPreviousChats(
      userDataId: myUserDataId,
      otherUserDataId: selectedPageId,
      sessionId: selectedSession,
    );

    botTyping.remove(bot);
    // hideSuggestions = false;
    setState(() {});
  }

  Future<List<Map<String, dynamic>>> fetchPages(String myUserDataId) async {
    userChatPages = await ref.read(
      getNewPageChatsProvider(userId: myUserDataId).future,
    );

    if (userChatPages.isNotEmpty) {
      userChatPages.sort((a, b) {
        Timestamp timeA = a['chatTimeStamp'] as Timestamp? ?? Timestamp(0, 0);
        Timestamp timeB = b['chatTimeStamp'] as Timestamp? ?? Timestamp(0, 0);
        return timeB.toDate().compareTo(timeA.toDate());
      });

      userPageNames = userChatPages
          .map((user) => user['userName'] as String)
          .toList();
      setState(() {});
    }

    return userChatPages;
  }

  // fetches sessions for that selectedPage
  Future<void> fetchSessions(String? selectedPage) async {
    final selectedUser = userChatPages.firstWhere(
      (user) => user['userName'] == selectedPage,
    );

    try {
      userChatSession = await ref.read(
        getNewSessionChatsProvider(
          userId: myUserDataId,
          otherUserDataId: selectedUser["userDataId"],
          sessionLimit: isSent ? sessionSendLimit : sessionReceivedLimit,
        ).future,
      );

      userChatSession.sort(
        (a, b) => (b['timeStamp'] as Timestamp).compareTo(
          a['timeStamp'] as Timestamp,
        ),
      );

      sessionsWithChatsSent.clear();
      sessionsWithChatsReceived.clear();
      bool allChatsReceivedEmpty = userChatSession.every(
        (session) =>
            session['chatsReceived'] == null ||
            session['chatsReceived'].isEmpty,
      );

      if (allChatsReceivedEmpty) {
        sessionsWithChatsReceived = [];
      } else {
        sessionsWithChatsReceived = userChatSession
            .where(
              (session) =>
                  session['chatsReceived'] != null &&
                  session['chatsReceived'].isNotEmpty,
            )
            .toList();

        sessionsWithChatsReceived.sort(
          (a, b) => (b['timeStamp'] as Timestamp).compareTo(
            a['timeStamp'] as Timestamp,
          ),
        );
      }

      bool allChatsSentEmpty = userChatSession.every(
        (session) =>
            session['chatsSent'] == null || session['chatsSent'].isEmpty,
      );

      if (allChatsSentEmpty) {
        sessionsWithChatsSent = [];
      } else {
        sessionsWithChatsSent = userChatSession
            .where(
              (session) =>
                  session['chatsSent'] != null &&
                  session['chatsSent'].isNotEmpty,
            )
            .toList();

        sessionsWithChatsSent.sort(
          (a, b) => (b['timeStamp'] as Timestamp).compareTo(
            a['timeStamp'] as Timestamp,
          ),
        );
      }

      Map<String, int> totalSession = await NewFirebaseChats.getTotalChatsCount(
        userId: myUserDataId,
        otherUserDataId: selectedUser["userDataId"],
      );
      totalChatsSentSession = totalSession["totalChatsSent"] ?? 0;
      totalChatsReceivedSession = totalSession["totalChatsReceived"] ?? 0;

      if (isSent) {
        if (sessionSendLimit == totalChatsSentSession ||
            sessionSendLimit > totalChatsSentSession) {
          isLoadingSendMore = false;
        } else {
          isLoadingSendMore = true;
          sessionSendLimit += 5;
        }
      }
      if (!isSent) {
        if (sessionReceivedLimit == totalChatsReceivedSession ||
            sessionReceivedLimit > totalChatsReceivedSession) {
          isLoadingReceivedMore = false;
        } else {
          sessionReceivedLimit += 5;
          isLoadingReceivedMore = true;
        }
      }
      setState(() {});
    } catch (e) {
      print("Fetching session error ${e.toString()}");
    }
  }

  MediaType messageType({required String messageType}) {
    if (messageType == MessageType.image) {
      return MediaType.image;
    }
    if (messageType == MessageType.video) {
      return MediaType.video;
    }
    if (messageType == MessageType.file) {
      return MediaType.file;
    }

    return MediaType.image;
  }

  Future<void> addPreviousChats({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
  }) async {
    final userChat = await NewFirebaseChats.getFutureChats(
      otherUserDataId: otherUserDataId,
      isSent: isSent,
      userId: userDataId,
      sessionId: sessionId,
    );
    // ref.read(
    //   getNewFutureChatsProvider(
    //     otherUserDataId: otherUserDataId,
    //     isSent: isSent,
    //     userId: userDataId,
    //     sessionId: sessionId,
    //     // userDataId: userDataId,
    //   ).future,
    // );

    allMessage.clear();

    currentUserChats = userChat;
    currentUserChats.sort((a, b) => a["timeStamp"].compareTo(b["timeStamp"]));

    lastChatId = userChat.last["chatId"];
    lastChatUserInput = userChat.last["userInput"];
    lastChatAppResponse = userChat.last["appResponse"];

    // print("This the last chatId $lastChatUserInput");
    for (final Map<String, dynamic> chats in userChat) {
      final Timestamp timeStamp = chats["timeStamp"] ?? Timestamp.now();
      final DateTime time = timeStamp.toDate();
      RegExp regExp = RegExp(r'\{.*?\}');

      // Find all matches in the input string
      Iterable<Match> matches = regExp.allMatches(chats["appResponse"]);

      // List to hold the parsed key-value pairs
      List<Map<String, dynamic>> keyValuePairs = [];

      for (Match match in matches) {
        String jsonString = match.group(0)!;
        Map<String, dynamic> jsonObject = jsonDecode(jsonString);
        keyValuePairs.add(jsonObject);
      }
      // print("Previous chat 4");
      if (isSent) {
        if (lastChatUserInput.isEmpty) {
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].contains('{"generatedType":"image"}')) {
              String cleanedInput = chats["appResponse"].replaceAllMapped(
                regExp,
                (match) {
                  String jsonString = match.group(0)!;
                  Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                  keyValuePairs.add(jsonObject);
                  return ""; // Replace with empty string
                },
              );
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: cleanedInput,
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: keyValuePairs[0]["generatedUrl"],
                      fileName: "",
                      type: messageType(
                        messageType: keyValuePairs[1]["generatedType"],
                      ),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  medias: [],
                  status: MessageStatus.read,
                ),
              );
            }
          }

          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
        } else {
          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }

          if (chats["appResponse"].contains('{"generatedType":"image"}')) {
            String cleanedInput = chats["appResponse"].replaceAllMapped(
              regExp,
              (match) {
                String jsonString = match.group(0)!;
                Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                keyValuePairs.add(jsonObject);
                return ""; // Replace with empty string
              },
            );
            allMessage.insert(
              0,
              ChatMessage(
                user: bot,
                text: cleanedInput,
                createdAt: time,
                medias: [
                  ChatMedia(
                    url: keyValuePairs[0]["generatedUrl"],
                    fileName: "",
                    type: messageType(
                      messageType: keyValuePairs[1]["generatedType"],
                    ),
                  ),
                ],
                status: MessageStatus.read,
              ),
            );
          } else {
            allMessage.insert(
              0,
              ChatMessage(
                user: bot,
                text: chats["appResponse"] ?? "Response didn't load",
                createdAt: time,
                status: MessageStatus.read,
              ),
            );
          }
        }

        // }
      } else {
        if (lastChatUserInput.isEmpty) {
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].contains('{"generatedType":"image"}')) {
              String cleanedInput = chats["appResponse"].replaceAllMapped(
                regExp,
                (match) {
                  String jsonString = match.group(0)!;
                  Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                  keyValuePairs.add(jsonObject);
                  return ""; // Replace with empty string
                },
              );
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: cleanedInput,
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: keyValuePairs[0]["generatedUrl"],
                      fileName: "",
                      type: messageType(
                        messageType: keyValuePairs[1]["generatedType"],
                      ),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
        } else {
          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].contains('{"generatedType":"image"}')) {
              String cleanedInput = chats["appResponse"].replaceAllMapped(
                regExp,
                (match) {
                  String jsonString = match.group(0)!;
                  Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                  keyValuePairs.add(jsonObject);
                  return ""; // Replace with empty string
                },
              );
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: cleanedInput,
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: keyValuePairs[0]["generatedUrl"],
                      fileName: "",
                      type: messageType(
                        messageType: keyValuePairs[1]["generatedType"],
                      ),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
        }
      }
    }
    // print("This are all chats ${currentUserChats}");
  }

  String getTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    if (timestamp.year == now.year &&
        timestamp.month == now.month &&
        timestamp.day == now.day) {
      return DateFormat.jm().format(timestamp);
    } else if (timestamp.year == now.year &&
        timestamp.month == now.month &&
        timestamp.day == now.day - 1) {
      return 'Yesterday';
    } else {
      return DateFormat('dd/MM/yy').format(timestamp);
    }
  }

  MediaType getMediaType(String fileType) {
    if ([
      'jpg',
      'jpeg',
      'png',
      'gif',
      'bmp',
      'webp',
      'avif',
      '',
    ].contains(fileType.toLowerCase())) {
      return MediaType.image;
    } else if ([
      'mp4',
      'mkv',
      'webm',
      'avi',
      'mov',
      'wmv',
      'flv',
    ].contains(fileType.toLowerCase())) {
      return MediaType.video;
    } else {
      return MediaType.file; // Default to file for other types
    }
  }

  void uploadFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      PlatformFile file = result.files.first;

      String fileType = file.extension ?? ''; // Get file extension
      String filename = file.name; // Get filename
      Uint8List? fileBytes = file.bytes; // Read file bytes

      MediaType mediaType = getMediaType(fileType);

      String messageType = "";

      if (mediaType == MediaType.image) {
        messageType = MessageType.image;
      } else if (mediaType == MediaType.video) {
        messageType = MessageType.video;
      } else if (mediaType == MediaType.file) {
        messageType = MessageType.file;
      }

      String documentUrl = await uploadMedia(
        userName: myUserData!.userName,
        fileType: fileType,
        filename: filename,
        uploadedFile: fileBytes ?? Uint8List(0),
        sessionId: selectedSession,
      );

      // print("This is the video type $fileType $mediaType $messageType");

      botTyping.add(bot);
      // Insert the new message at the beginning of the message list
      allMessage.insert(
        0,
        ChatMessage(
          user: myself,
          createdAt: DateTime.now(),
          // text: documentUrl,
          medias: [ChatMedia(url: documentUrl, fileName: "", type: mediaType)],
        ),
      );
      setState(() {});

      Map<String, dynamic> fetchedOtherSystemPrompt2 =
          await NewFirebaseChats.fetchSessionPrompt(
            otherUserDataId: otherUserData!.userDataId,
            userDataId: myUserData!.userDataId,
            sessionId: selectedSession,
          );

      systemPrompt = fetchedOtherSystemPrompt2['system_prompt'];

      Map<String, dynamic> fromOpenAi = {};
      if (isOpenAi) {
        fromOpenAi = await ref.read(
          addOpenAiMessageProvider(
            messageType: messageType,
            responses: [],
            backStory: fetchedOtherSystemPrompt2['system_prompt'],
            chatId: isSent ? "" : lastChatId,
            myUserDataId: myUserData!.userDataId,
            otherUserId: otherUserData!.userId,
            myPageId: myUserData!.userDataId,
            otherPageId: otherUserData!.userDataId,
            otherUserDataId: otherUserData!.userDataId,
            previousChats: currentUserChats,
            isSent: isSent,
            sessionId: selectedSession,
            prompt: documentUrl,
            backText: "",
            otherUser: otherUserData!.userName,
            askedUser: myUserData!.userName,
            answer: "",
          ).future,
        );
      }

      if (!isSent) {
        await NewFirebaseChats.updateOtherChat(
          otherUserDataId: otherUserData!.userDataId,
          myUserDataId: myUserData!.userDataId,
          sessionId: selectedSession,
          isSent: isSent,
          chatId: lastChatId,
          prompt: documentUrl,
          response: lastChatAppResponse,
          messageType: messageType,
        );

        await NewFirebaseChats.addOtherChat(
          exsistingChatId: fromOpenAi["chatId"],
          appResponse: fromOpenAi["response"],
          otherUserDataId: myUserData!.userDataId,
          userDataId: otherUserData!.userDataId,
          userInput: "",
          sessionId: selectedSession,
          isSent: isSent,
          messageType: messageType,
        );
      } else {
        await NewFirebaseChats.addOtherChat(
          exsistingChatId: fromOpenAi["chatId"],
          appResponse: fromOpenAi["response"],
          otherUserDataId: myUserData!.userDataId,
          userDataId: otherUserData!.userDataId,
          userInput: documentUrl,
          sessionId: selectedSession,
          isSent: isSent,
          messageType: messageType,
        );
      }

      await FirebaseUserDetails.addUserDetails(
        userDataId: myUserData!.userDataId,
        chatId: fromOpenAi["chatId"],
        sessionId: selectedSession,
        documentUrl: documentUrl,
        userName: otherUserData!.userName,
        otherUserDataId: otherUserData!.userDataId,
        fileType: fileType,
      );

      await addPreviousChats(
        userDataId: myUserDataId,
        otherUserDataId: selectedPageId,
        sessionId: selectedSession,
      );
      botTyping.remove(bot);
      // Trigger UI update
      setState(() {});
    }
  }

  Drawer startDrawer({
    required double screenHeight,
    required BuildContext context,
  }) {
    return Drawer(
      elevation: 2,
      child: Container(
        height: screenHeight,
        width: 340,
        color: ColorManager.sourcingLight,
        child: Column(
          children: [
            Container(
              width: 300,
              color: ColorManager.sourcingLight,
              child: SizedBox(
                width: 300,
                height: 140,
                child: Stack(
                  children: [
                    Stack(
                      children: [
                        if (!isLoading)
                          Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Container(
                                width: 74,
                                height: 74,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(
                                    color: ColorManager
                                        .vanillaPrimary, // Specify the border color
                                    width: 2.0, // Specify the border width
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    50,
                                  ), // Same as above
                                  child: Image.network(
                                    bot.profileImage ?? "",
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 80,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                bot.firstName ?? "",
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () async {
                                  String fetchurl =
                                      await FirebaseSettings.fetchSiteUrl();
                                  String shareUrl =
                                      '$fetchurl@${bot.firstName}';
                                  try {
                                    await Clipboard.setData(
                                      ClipboardData(text: shareUrl),
                                    );
                                    CustomToast.successToast(
                                      context,
                                      "Copied to clipboard",
                                      "You can share this chat with anyone now",
                                    );
                                  } catch (e) {
                                    CustomToast.failureToast(
                                      context,
                                      "Copy Failed",
                                      e.toString(),
                                    );
                                  }
                                },
                                child: const Icon(
                                  Icons.share,
                                  size: 16,
                                  color: ColorManager.vanillaPrimary,
                                  // ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    try {
                                      await ref.read(
                                        likedProfileProvider(
                                          otherUserDataId:
                                              otherUserData!.userDataId,
                                          userDataId: myUserDataId,
                                          superLiked: true,
                                        ).future,
                                      );
                                      setState(() {
                                        isSuperLiked = true;
                                        isLiked = false;
                                        isDisLiked = false;
                                      });
                                      CustomToast.successToast(
                                        context,
                                        "Super Liked",
                                        "You have super liked this",
                                      );
                                    } catch (e) {
                                      CustomToast.failureToast(
                                        context,
                                        "failed to like",
                                        "Error super liked: ${e.toString()}",
                                      );
                                    }
                                  },
                                  child: Icon(
                                    isSuperLiked
                                        ? IconlyBold.heart
                                        : IconlyLight.heart,
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () async {
                                    try {
                                      await ref.read(
                                        likedProfileProvider(
                                          otherUserDataId:
                                              otherUserData!.userDataId,
                                          userDataId: myUserDataId,
                                          liked: true,
                                        ).future,
                                      );
                                      setState(() {
                                        isSuperLiked = false;
                                        isLiked = true;
                                        isDisLiked = false;
                                      });
                                      CustomToast.successToast(
                                        context,
                                        "Liked",
                                        "You have liked this",
                                      );
                                    } catch (e) {
                                      CustomToast.failureToast(
                                        context,
                                        "failed to like",
                                        "Error liked: ${e.toString()}",
                                      );
                                    }
                                  },
                                  child: Icon(
                                    isLiked
                                        ? Icons.thumb_up_alt_outlined
                                        : Icons.thumb_up_off_alt,
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                InkWell(
                                  onTap: () async {
                                    try {
                                      await ref.read(
                                        likedProfileProvider(
                                          otherUserDataId:
                                              otherUserData!.userDataId,
                                          userDataId: myUserDataId,
                                          disLiked: true,
                                        ).future,
                                      );
                                      setState(() {
                                        isSuperLiked = false;
                                        isLiked = false;
                                        isDisLiked = true;
                                      });
                                      CustomToast.successToast(
                                        context,
                                        "disliked",
                                        "You have disliked liked this profile",
                                      );
                                    } catch (e) {
                                      CustomToast.failureToast(
                                        context,
                                        "failed to like",
                                        "Error : ${e.toString()}",
                                      );
                                    }
                                  },
                                  child: Icon(
                                    isDisLiked
                                        ? Icons.thumb_down_alt
                                        : Icons.thumb_down_off_alt,
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 220,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                border: Border.all(color: ColorManager.vanillaPrimary),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () async {
                      // try {
                      isSent = true;

                      // userChatSession.clear();
                      // await fetchSessions(selectedPage, isSent);

                      if (sessionsWithChatsSent.isNotEmpty) {
                        await addPreviousChats(
                          userDataId: myUserDataId,
                          otherUserDataId: selectedPageId,
                          sessionId: sessionsWithChatsSent.first["sessionId"],
                        );
                        selectedSession =
                            sessionsWithChatsSent.first["sessionId"];

                        selectedSessionTimeStamp =
                            sessionsWithChatsSent.first["timeStamp"]
                                as Timestamp;

                        Map<String, dynamic> tempSystemPrompt =
                            await NewFirebaseChats.fetchSessionPrompt(
                              userDataId: myUserDataId,
                              otherUserDataId: selectedPageId,
                              sessionId: selectedSession,
                            );

                        systemPrompt = tempSystemPrompt["system_prompt"];
                        isBackStory = tempSystemPrompt["isBackStory"];
                        // selectedPage =
                        //     userChatPages.first["userName"];
                      } else {
                        allMessage.clear();
                      }
                      selectedSentIndex = 0;
                      selectedReceivedIndex = -1;
                      setState(() {});
                    },
                    child: Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSent
                              ? ColorManager.vanillaPrimary
                              : Colors.transparent,
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(4),
                        ),
                        color: isSent
                            ? ColorManager.vanillaPrimary
                            : Colors.transparent,
                      ),
                      child: Center(
                        child: Text(
                          "Send",
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              fontSize: 12,
                              color: isSent ? Colors.white : Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      // try {
                      isSent = false;

                      // userChatSession.clear();
                      // await fetchSessions(selectedPage, isSent);

                      if (sessionsWithChatsReceived.isNotEmpty) {
                        await addPreviousChats(
                          userDataId: myUserDataId,
                          otherUserDataId: selectedPageId,
                          sessionId:
                              sessionsWithChatsReceived.first["sessionId"],
                        );
                        selectedSession =
                            sessionsWithChatsReceived.first["sessionId"];
                        selectedSessionTimeStamp =
                            sessionsWithChatsReceived.first["timeStamp"]
                                as Timestamp;
                        Map<String, dynamic> tempSystemPrompt =
                            await NewFirebaseChats.fetchSessionPrompt(
                              userDataId: myUserDataId,
                              otherUserDataId: selectedPageId,
                              sessionId: selectedSession,
                            );

                        systemPrompt = tempSystemPrompt["system_prompt"];
                        isBackStory = tempSystemPrompt["isBackStory"];
                        // selectedPage =
                        //     userChatPages.first["userName"];
                      } else {
                        allMessage.clear();
                      }
                      // else {
                      //   selectedPage = "No users";
                      // }
                      selectedSentIndex = -1;
                      selectedReceivedIndex = 0;
                      setState(() {});
                      // } catch (e) {
                      //   CustomToast.failureToast(
                      //       context, "No Received chat", "");
                      // }
                    },
                    child: Container(
                      height: 30,
                      width: 80,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSent
                              ? Colors.transparent
                              : ColorManager.vanillaPrimary,
                        ),
                        borderRadius: const BorderRadius.all(
                          Radius.circular(4),
                        ),
                        color: isSent
                            ? Colors.transparent
                            : ColorManager.vanillaPrimary,
                      ),
                      child: Center(
                        child: Text(
                          "Received",
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isSent ? Colors.black : Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    isSent ? "Your Sessions" : "Other Session",
                    textAlign: TextAlign.start,
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(
                        color: ColorManager.vanillaTextColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (isSent)
              Column(
                children: [
                  isLoading
                      ? SizedBox(
                          height: screenHeight - 360,
                          width: 300,
                          child: SkimmeEffect(
                            shadowList: shadowList,
                            height: 50,
                            weight: 300,
                          ),
                        )
                      : SizedBox(
                          height: screenHeight - 350,
                          child: sessionsWithChatsSent.isEmpty
                              ? const Center(child: Text("No chats"))
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                        itemCount: sessionsWithChatsSent.length,
                                        scrollDirection: Axis.vertical,
                                        controller: ScrollController(
                                          keepScrollOffset: false,
                                        ),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final sessionPrompt =
                                              sessionsWithChatsSent[index]["sessionPrompt"];
                                          final sessionId =
                                              sessionsWithChatsSent[index]["sessionId"];
                                          final sessionTime =
                                              (sessionsWithChatsSent[index]["timeStamp"]
                                                      as Timestamp)
                                                  .toDate();
                                          return SizedBox(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                    8.0,
                                                  ),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          const BorderRadius.all(
                                                            Radius.circular(10),
                                                          ),
                                                      border: Border.all(
                                                        color: ColorManager
                                                            .vanillaPrimary,
                                                      ),
                                                      color:
                                                          selectedSentIndex ==
                                                              index
                                                          ? ColorManager
                                                                .vanillaPrimary
                                                          : Colors.transparent,
                                                    ),
                                                    child: ListTile(
                                                      leading: Container(
                                                        width: 40,
                                                        height: 40,
                                                        clipBehavior:
                                                            Clip.antiAlias,
                                                        decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                30,
                                                              ), // Half of the width/height to make it circular
                                                          border: Border.all(
                                                            color: Colors
                                                                .white, // Specify the border color
                                                            width:
                                                                2.0, // Specify the border width
                                                          ),
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16,
                                                              ), // Same as above
                                                          child: Image.network(
                                                            bot.profileImage ??
                                                                "",
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      onTap: () async {
                                                        setState(() {
                                                          selectedReceivedIndex =
                                                              -1;
                                                          selectedSentIndex =
                                                              index;
                                                          selectedSession =
                                                              sessionId;
                                                          selectedSessionTimeStamp =
                                                              sessionsWithChatsSent[index]["timeStamp"]
                                                                  as Timestamp;
                                                        });

                                                        Map<String, dynamic>
                                                        tempSystemPrompt =
                                                            await NewFirebaseChats.fetchSessionPrompt(
                                                              userDataId:
                                                                  myUserDataId,
                                                              otherUserDataId:
                                                                  selectedPageId,
                                                              sessionId:
                                                                  selectedSession,
                                                            );

                                                        systemPrompt =
                                                            tempSystemPrompt["system_prompt"];
                                                        isBackStory =
                                                            tempSystemPrompt["isBackStory"];

                                                        await addPreviousChats(
                                                          userDataId:
                                                              myUserDataId,
                                                          otherUserDataId:
                                                              selectedPageId,
                                                          sessionId:
                                                              selectedSession,
                                                        );

                                                        setState(() {});
                                                      },
                                                      title: Text(
                                                        sessionPrompt,
                                                        style: GoogleFonts.raleway(
                                                          textStyle: TextStyle(
                                                            fontSize: 12,
                                                            color:
                                                                selectedSentIndex ==
                                                                    index
                                                                ? ColorManager
                                                                      .white
                                                                : Colors.black,
                                                          ),
                                                        ),
                                                      ),
                                                      tileColor:
                                                          selectedSentIndex ==
                                                              index
                                                          ? Colors.white
                                                          : Colors.black,
                                                      trailing: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 4.0,
                                                            ),
                                                        child: Column(
                                                          children: [
                                                            Text(
                                                              getTimestamp(
                                                                sessionTime,
                                                              ),
                                                              style: GoogleFonts.raleway(
                                                                textStyle: TextStyle(
                                                                  color:
                                                                      selectedSentIndex ==
                                                                          index
                                                                      ? Colors
                                                                            .white
                                                                      : Colors
                                                                            .black,
                                                                ),
                                                              ),
                                                            ),
                                                            const Icon(
                                                              Icons
                                                                  .more_horiz_outlined,
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      if (isLoadingSendMore)
                                        ElevatedButton(
                                          onPressed: () async {
                                            setState(() {
                                              isLoadingSendUI = true;
                                            });
                                            await fetchSessions(selectedPage);
                                            setState(() {
                                              isLoadingSendUI = false;
                                            });
                                          },
                                          child: isLoadingSendUI
                                              ? CircularProgressIndicator()
                                              : Text("Load More"),
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                ],
              ),
            if (!isSent)
              Column(
                children: [
                  isLoading
                      ? SizedBox(
                          height: screenHeight - 350,
                          width: 300,
                          child: SkimmeEffect(
                            shadowList: shadowList,
                            height: 50,
                            weight: 300,
                          ),
                        )
                      : SizedBox(
                          height: screenHeight - 350,
                          child:
                              // if (sessionsWithChatsReceived.isEmpty) {
                              //         return Center(
                              //           child: Text("No chats"),
                              //         );
                              //       }
                              sessionsWithChatsReceived.isEmpty
                              ? const Center(child: Text("No chats"))
                              : SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                        itemCount:
                                            sessionsWithChatsReceived.length,
                                        scrollDirection: Axis.vertical,
                                        controller: ScrollController(
                                          keepScrollOffset: false,
                                        ),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final sessionPrompt =
                                              sessionsWithChatsReceived[index]["sessionPrompt"];
                                          final sessionId =
                                              sessionsWithChatsReceived[index]["sessionId"];
                                          final sessionTime =
                                              (sessionsWithChatsReceived[index]["timeStamp"]
                                                      as Timestamp)
                                                  .toDate();
                                          return SizedBox(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                    8.0,
                                                  ),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          const BorderRadius.all(
                                                            Radius.circular(10),
                                                          ),
                                                      border: Border.all(
                                                        color: Colors.white,
                                                      ),
                                                      color:
                                                          selectedReceivedIndex ==
                                                              index
                                                          ? ColorManager
                                                                .vanillaPrimary
                                                          : Colors.transparent,
                                                    ),
                                                    child: ListTile(
                                                      onTap: () async {
                                                        setState(() {
                                                          selectedReceivedIndex =
                                                              index;
                                                          selectedSentIndex =
                                                              -1;
                                                          selectedSession =
                                                              sessionId;

                                                          selectedSessionTimeStamp =
                                                              sessionsWithChatsReceived[index]["timeStamp"]
                                                                  as Timestamp;
                                                        });

                                                        Map<String, dynamic>
                                                        tempSystemPrompt =
                                                            await NewFirebaseChats.fetchSessionPrompt(
                                                              userDataId:
                                                                  myUserDataId,
                                                              otherUserDataId:
                                                                  selectedPageId,
                                                              sessionId:
                                                                  selectedSession,
                                                            );
                                                        systemPrompt =
                                                            tempSystemPrompt["system_prompt"];
                                                        isBackStory =
                                                            tempSystemPrompt["isBackStory"];

                                                        await addPreviousChats(
                                                          userDataId:
                                                              myUserDataId,
                                                          otherUserDataId:
                                                              selectedPageId,
                                                          sessionId:
                                                              selectedSession,
                                                        );

                                                        setState(() {});
                                                      },
                                                      title: Text(
                                                        sessionPrompt,
                                                        style: GoogleFonts.raleway(
                                                          textStyle: TextStyle(
                                                            fontSize: 12,
                                                            color:
                                                                selectedReceivedIndex ==
                                                                    index
                                                                ? Colors.white
                                                                : Colors.black,
                                                          ),
                                                        ),
                                                      ),
                                                      trailing: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 4.0,
                                                            ),
                                                        child: Column(
                                                          children: [
                                                            Text(
                                                              getTimestamp(
                                                                sessionTime,
                                                              ),
                                                              style: GoogleFonts.raleway(
                                                                textStyle: TextStyle(
                                                                  color:
                                                                      selectedReceivedIndex ==
                                                                          index
                                                                      ? Colors
                                                                            .white
                                                                      : Colors
                                                                            .black,
                                                                ),
                                                              ),
                                                            ),
                                                            const Icon(
                                                              Icons
                                                                  .more_horiz_outlined,
                                                              color:
                                                                  // selectedReceivedIndex == index ? Colors.black :
                                                                  Colors.white,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      tileColor:
                                                          selectedReceivedIndex ==
                                                              index
                                                          ? Colors.black
                                                          : Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                      if (isLoadingReceivedMore)
                                        ElevatedButton(
                                          onPressed: () async {
                                            setState(() {
                                              isLoadingReceivedUI = true;
                                            });
                                            await fetchSessions(selectedPage);
                                            setState(() {
                                              isLoadingReceivedUI = false;
                                            });
                                          },
                                          child: isLoadingReceivedUI
                                              ? CircularProgressIndicator()
                                              : Text("Load More"),
                                        ),
                                    ],
                                  ),
                                ),
                        ),
                ],
              ),
            const SizedBox(height: 16),
            SizedBox(
              height: 40,
              width: 280,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.vanillaPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  // minimumSize: Size(width, height),
                ),
                onPressed: () async {
                  List<String> userNames = await ref.read(
                    fetchUsernamesProvider.future,
                  );
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return NewSessionDialog(users: userNames);
                    },
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      "New Session",
                      style: GoogleFonts.raleway(
                        textStyle: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const Icon(IconlyLight.plus, color: Colors.white),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (isSent)
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      width: 280,
                      height: 60,
                      child: DropdownSearch<String>(
                        dropdownBuilder: (context, selectedItem) {
                          return Text(
                            selectedItem ?? '',
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager.vanillaLightTextColor,
                              ),
                            ),
                          );
                        },
                        dropdownButtonProps: const DropdownButtonProps(
                          color: ColorManager
                              .sourcingLight, // Use variable for dropdown button color
                        ),
                        popupProps: PopupProps.menu(
                          showSearchBox: true,
                          itemBuilder: (context, item, isSelected) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              color: ColorManager
                                  .sourcingLight, // Use variable for item background color
                              child: Text(
                                item,
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(
                                    color: ColorManager
                                        .vanillaPrimary, // Use variable for item text color
                                  ),
                                ),
                              ),
                            );
                          },
                          searchFieldProps: TextFieldProps(
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use variable for search field text color
                              ),
                            ),
                            decoration: const InputDecoration(
                              fillColor: ColorManager
                                  .sourcingLight, // Use variable for search field background color
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12),
                                ),
                                borderSide: BorderSide(
                                  color: ColorManager
                                      .vanillaPrimary, // Use variable for border color
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                          showSelectedItems: true,
                          menuProps: const MenuProps(
                            backgroundColor: ColorManager
                                .sourcingLight, // Use variable for menu background color
                          ),
                        ),
                        items: userPageNames,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          baseStyle: GoogleFonts.raleway(
                            textStyle: const TextStyle(
                              color: ColorManager
                                  .vanillaPrimary, // Use variable for base text color
                            ),
                          ),
                          dropdownSearchDecoration: InputDecoration(
                            fillColor: ColorManager
                                .sourcingLight, // Use variable for dropdown search background color
                            filled: true,
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            focusColor: ColorManager
                                .sourcingLight, // Use variable for focus color
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: ColorManager
                                    .vanillaPrimary, // Use variable for focused border color
                              ),
                            ),
                            labelStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use variable for label text color
                              ),
                            ),
                            labelText: "User you have had a chat with",
                            hintText: "Search user",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: ColorManager
                                    .vanillaPrimary, // Use variable for border color
                                width: 1,
                              ),
                            ),
                            hintStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use variable for hint text color
                              ),
                            ),
                            floatingLabelStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use variable for floating label color
                              ),
                            ),
                            floatingLabelAlignment:
                                FloatingLabelAlignment.start,
                          ),
                        ),
                        onChanged: (userName) async {
                          allMessage.clear();
                          sessionSendLimit = 1;
                          sessionReceivedLimit = 1;
                          await fetchSessions(userName);
                          final selectedUser = userChatPages.firstWhere(
                            (user) => user['userName'] == userName,
                            orElse: () => {},
                          );

                          selectedPage = userName;
                          selectedPageId = selectedUser["userDataId"];
                          otherUserData =
                              await FirebaseUserData.getUserDataUsingDataId(
                                selectedPageId,
                              );
                          try {
                            setState(() {
                              bot = ChatUser(
                                id: "2",
                                firstName: userName,
                                profileImage: otherUserData!.userProfilePic,
                              );

                              if (sessionsWithChatsSent.isNotEmpty ||
                                  sessionsWithChatsReceived.isNotEmpty) {
                                Timestamp latestSentTime =
                                    sessionsWithChatsSent.isNotEmpty
                                    ? (sessionsWithChatsSent.first["timeStamp"]
                                              as Timestamp? ??
                                          Timestamp(0, 0))
                                    : Timestamp(0, 0);

                                Timestamp latestReceivedTime =
                                    sessionsWithChatsReceived.isNotEmpty
                                    ? (sessionsWithChatsReceived
                                                  .first["timeStamp"]
                                              as Timestamp? ??
                                          Timestamp(0, 0))
                                    : Timestamp(0, 0);

                                if (latestSentTime.toDate().isAfter(
                                  latestReceivedTime.toDate(),
                                )) {
                                  selectedSession =
                                      sessionsWithChatsSent
                                          .first["sessionId"] ??
                                      '';
                                  selectedSessionTimeStamp = latestSentTime;
                                  selectedSentIndex = 0;
                                  selectedReceivedIndex = -1;
                                  isSent = true;
                                } else {
                                  // Latest session is from received chats
                                  selectedSession =
                                      sessionsWithChatsReceived
                                          .first["sessionId"] ??
                                      '';
                                  selectedSessionTimeStamp = latestReceivedTime;
                                  selectedSentIndex = -1;
                                  selectedReceivedIndex = 0;
                                  isSent = false;
                                }
                              }
                            });
                            await addPreviousChats(
                              userDataId: myUserDataId,
                              otherUserDataId: selectedUser["userDataId"],
                              sessionId: selectedSession,
                            );
                          } catch (e) {
                            // print(
                            //     "Error fetching User you chat with ${e.toString()}");
                          }

                          setState(() {});
                        },
                        selectedItem: selectedPage,
                      ),
                    ),
                  ),
                ],
              ),
            if (!isSent)
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: SizedBox(
                      width: 260,
                      height: 60,
                      child: DropdownSearch<String>(
                        popupProps: PopupProps.menu(
                          showSearchBox: true,
                          itemBuilder: (context, item, isSelected) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              color: ColorManager
                                  .sourcingLight, // Use sourcingLight for item background color
                              child: Text(
                                item,
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(
                                    color: ColorManager
                                        .vanillaPrimary, // Use vanillaPrimary for item text color
                                  ),
                                ),
                              ),
                            );
                          },
                          searchFieldProps: TextFieldProps(
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use vanillaPrimary for search field text color
                              ),
                            ),
                            decoration: const InputDecoration(
                              fillColor: ColorManager
                                  .sourcingLight, // Use sourcingLight for search field background color
                              filled: true,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(12),
                                ),
                                borderSide: BorderSide(
                                  color: ColorManager
                                      .vanillaPrimary, // Use vanillaPrimary for border color
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                          showSelectedItems: true,
                          menuProps: const MenuProps(
                            backgroundColor: ColorManager
                                .sourcingLight, // Use sourcingLight for menu background color
                          ),
                        ),
                        items: userPageNames,
                        dropdownDecoratorProps: DropDownDecoratorProps(
                          baseStyle: GoogleFonts.raleway(
                            textStyle: const TextStyle(
                              color: ColorManager
                                  .vanillaPrimary, // Use vanillaPrimary for base text color
                            ),
                          ),
                          dropdownSearchDecoration: InputDecoration(
                            fillColor: ColorManager
                                .sourcingLight, // Use sourcingLight for dropdown search background color
                            filled: true,
                            floatingLabelBehavior: FloatingLabelBehavior.auto,
                            focusColor: ColorManager
                                .sourcingLight, // Use sourcingLight for focus color
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: ColorManager
                                    .vanillaPrimary, // Use vanillaPrimary for focused border color
                              ),
                            ),
                            labelStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use vanillaPrimary for label text color
                              ),
                            ),
                            labelText: "User you have had a chat with",
                            hintText: "Search user",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: ColorManager
                                    .vanillaPrimary, // Use vanillaPrimary for border color
                                width: 1,
                              ),
                            ),
                            hintStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use vanillaPrimary for hint text color
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            floatingLabelStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(
                                color: ColorManager
                                    .vanillaPrimary, // Use vanillaPrimary for floating label color
                              ),
                            ),
                            floatingLabelAlignment:
                                FloatingLabelAlignment.start,
                          ),
                        ),
                        onChanged: (username) async {
                          allMessage.clear();
                          sessionSendLimit = 1;
                          sessionReceivedLimit = 1;
                          await fetchSessions(username);
                          // final selectedUser =
                          //     userChatPages.firstWhere(
                          //         (user) =>
                          //             user['userName'] == username,
                          //         orElse: () => {});

                          otherUserData = await ref.read(
                            getUserNamesDataProvider(
                              userName: username ?? "",
                            ).future,
                          );
                          selectedPage = username;
                          bot = ChatUser(
                            id: "2",
                            firstName: username,
                            profileImage: otherUserData!.userProfilePic,
                          );
                          selectedPageId = otherUserData!.userDataId;
                          setState(() {});
                          try {
                            Map<String, bool> getLikesStatus = await ref.read(
                              getLikedStatusProvider(
                                myUserDataId: myUserDataId,
                                otherUserDataId: otherUserData!.userDataId,
                              ).future,
                            );

                            isSuperLiked =
                                getLikesStatus["superLiked"] ?? false;

                            isLiked = getLikesStatus["liked"] ?? false;

                            isDisLiked = getLikesStatus["disLiked"] ?? false;
                          } catch (e) {
                            // print("error getting liked ${e.toString()}");
                          }

                          try {
                            if (sessionsWithChatsSent.isNotEmpty ||
                                sessionsWithChatsReceived.isNotEmpty) {
                              Timestamp latestSentTime =
                                  sessionsWithChatsSent.isNotEmpty
                                  ? (sessionsWithChatsSent.first["timeStamp"]
                                            as Timestamp? ??
                                        Timestamp(0, 0))
                                  : Timestamp(0, 0);

                              Timestamp latestReceivedTime =
                                  sessionsWithChatsReceived.isNotEmpty
                                  ? (sessionsWithChatsReceived
                                                .first["timeStamp"]
                                            as Timestamp? ??
                                        Timestamp(0, 0))
                                  : Timestamp(0, 0);

                              if (latestSentTime.toDate().isAfter(
                                latestReceivedTime.toDate(),
                              )) {
                                selectedSession =
                                    sessionsWithChatsSent.first["sessionId"] ??
                                    '';
                                selectedSessionTimeStamp = latestSentTime;
                                selectedSentIndex = 0;
                                selectedReceivedIndex = -1;
                                isSent = true;
                              } else {
                                // Latest session is from received chats
                                selectedSession =
                                    sessionsWithChatsReceived
                                        .first["sessionId"] ??
                                    '';
                                selectedSessionTimeStamp = latestReceivedTime;
                                selectedSentIndex = -1;
                                selectedReceivedIndex = 0;
                                isSent = false;
                              }
                            }

                            await addPreviousChats(
                              userDataId: myUserDataId,
                              otherUserDataId: otherUserData!.userDataId,
                              sessionId: selectedSession,
                            );
                          } catch (e) {
                            // print(
                            //     "Error fetching User you chat ${e.toString()}");
                          }

                          setState(() {});
                        },
                        selectedItem: selectedPage,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Drawer endDrawer(double screenHeight, BuildContext context) {
    return Drawer(
      backgroundColor: ColorManager.vanillaPrimary,
      elevation: 2,
      child: !userExsits
          ? Container()
          : isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Container(
                // height: screenHeight - 100,
                constraints: BoxConstraints(minHeight: screenHeight - 100),
                width: 340,
                color: ColorManager.vanillaPrimary,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(
                          height: 80,
                          width: 80,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(100.0),
                            child: Image.network(
                              myself.profileImage ?? "",
                              fit: BoxFit.fitHeight,
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            Text(
                              myself.firstName ?? "",
                              style: GoogleFonts.raleway(
                                textStyle: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const SizedBox(height: 20),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "TagLine",
                            textAlign: TextAlign.start,
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Container(
                            // height: 40,
                            width: 300,
                            constraints: const BoxConstraints(minHeight: 40),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(
                                otherUserData!.tagLine,
                                softWrap: true,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            "Description",
                            textAlign: TextAlign.start,
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Container(
                            // height: 40,
                            width: 300,
                            constraints: const BoxConstraints(minHeight: 40),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(
                                otherUserData!.description,
                                softWrap: true,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class UserNavigation extends StatelessWidget {
  const UserNavigation({super.key, required this.ref, required this.myself});

  final WidgetRef ref;
  final ChatUser myself;

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return InkWell(
          onTap: () {
            bool adminCheck = ref.read(getIsAdminProvider);
            showPopover(
              context: context,
              radius: 12,
              backgroundColor: ColorManager.vanillaPrimary,
              bodyBuilder: (context) =>
                  MenuPopOver(isAdmin: adminCheck, isChat: true, isHome: false),
              // onPop: () => print('Popover was popped!'),
              direction: PopoverDirection.bottom,
              width: 240,
              height: adminCheck ? 400 : 300,
              arrowHeight: 15,
              arrowWidth: 30,
            );
          },
          child: SizedBox(
            height: 40,
            width: 280,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  height: 40,
                  width: 40,
                  padding: const EdgeInsets.all(
                    2.0,
                  ), // Space between the image and the border
                  decoration: BoxDecoration(
                    color: Colors.white, // Border color
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.vanillaPrimary, // Border color
                      width: 3.0, // Border width
                    ),
                  ),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(myself.profileImage ?? ""),
                  ),
                ),
                Text(
                  myself.firstName ?? "",
                  style: GoogleFonts.raleway(
                    textStyle: const TextStyle(
                      fontSize: 16,
                      color: ColorManager.vanillaLightTextColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(IconlyLight.arrowUp2),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SkimmeEffect extends StatelessWidget {
  const SkimmeEffect({
    super.key,
    required this.shadowList,
    required this.height,
    required this.weight,
    this.isCircular = false,
  });

  final List<BoxShadow> shadowList;
  final double height;
  final double weight;
  final bool isCircular;

  @override
  Widget build(BuildContext context) {
    return SkeletonAnimation(
      shimmerColor: Colors.grey.withOpacity(0.2),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isCircular ? 100.0 : 0),
        child: Container(
          height: height,
          width: weight,
          decoration: BoxDecoration(
            color: Colors.grey[300],
            borderRadius: BorderRadius.circular(20),
            boxShadow: shadowList,
          ),
          // child: ClipRRect(

          // ),
        ),
      ),
    );
  }
}
