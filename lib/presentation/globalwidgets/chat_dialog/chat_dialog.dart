import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/message_type_model.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';

import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';

class ChatDialog extends ConsumerStatefulWidget {
  const ChatDialog({
    super.key,
    required this.otherUserDataId,
    required this.startText,
    required this.myUserDataId,
  });
  final String otherUserDataId;
  final String startText;
  final String myUserDataId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ChatDialogState();
}

class _ChatDialogState extends ConsumerState<ChatDialog> {
  ChatUser myself = ChatUser(id: "1", firstName: "", profileImage: "");
  ChatUser bot = ChatUser(
    id: "2",
    firstName: "",
    profileImage:
        "https://firebasestorage.googleapis.com/v0/b/sourcingvanilla.appspot.com/o/profiles%2FsourcingHome%2FsourcingHome?alt=media&token=be9ad88a-daf4-4adb-afd0-adc574dc1672",
  );
  List<ChatMessage> allMessage = <ChatMessage>[];
  List<ChatUser> botTyping = <ChatUser>[];
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusKeyBoardNode = FocusNode();
  final TextEditingController dashChatTextController = TextEditingController();

  String myUserDataId = "C4ro8i16EcS4gciVRPSh";
  String otherUserDataId = "6IqzMFNrzBLFSiR16jlY";

  UserData? otherUserData;
  UserData? myUserData;

  List<Map<String, dynamic>> currentUserChats = [];

  String lastChatId = "";

  String lastChatUserInput = "";

  String lastChatAppResponse = "";

  String newSessionId = "";

  List<Map<String, dynamic>> usersDataList = [];

  String postText = "What can we help you with ?";
  SystemPrompt fetchedOtherSystemPrompt = SystemPrompt(
    backStory: "",
    knowledgeBase: "",
    persona: "",
  );

  @override
  void initState() {
    super.initState();
    fetchOtherUserData();
  }

  void fetchOtherUserData() async {
    if (widget.otherUserDataId.isNotEmpty) {
      otherUserDataId = widget.otherUserDataId;
    }

    if (widget.myUserDataId.isNotEmpty) {
      myUserDataId = widget.myUserDataId;
    }

    otherUserData = await FirebaseUserData.getUserDataUsingDataId(
      otherUserDataId,
    );
    String currentSelectedUserId = await ref.read(getCurrentUserDataIdProvider);

    if (FirebaseAuth.instance.currentUser != null &&
        !FirebaseAuth.instance.currentUser!.isAnonymous) {
      usersDataList = await FirebaseUser.fetchUsernames(
        FirebaseAuth.instance.currentUser!.uid,
      );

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
    } else {
      myUserData = await FirebaseUserData.getUserDataUsingDataId(myUserDataId);
    }

    bot = ChatUser(
      id: "2",
      firstName: otherUserData!.userName,
      profileImage: otherUserData!.userProfilePic,
      customProperties: {"tagLine": otherUserData!.tagLine},
    );
    postText = widget.startText;
    botTyping.add(bot);
    allMessage.insert(
      0,
      ChatMessage(user: bot, createdAt: DateTime.now(), text: postText),
    );
    botTyping.remove(bot);
    bot = ChatUser(
      id: "2",
      firstName: otherUserData!.userName,
      profileImage: otherUserData!.userProfilePic,
    );
    setState(() {});

    myself = ChatUser(
      id: "1",
      firstName: myUserData!.userName,
      profileImage: myUserData!.userProfilePic,
    );

    await NewFirebaseChats.addChatPage(
      myUserDataId: myUserDataId,
      otherUserDataId: otherUserData!.userDataId,
      otherUserName: otherUserData!.userName,
      myUserName: myUserData!.userName,
    );

    await NewFirebaseChats.addChatPage(
      myUserDataId: otherUserDataId,
      otherUserDataId: myUserData!.userDataId,
      otherUserName: myUserData!.userName,
      myUserName: otherUserData!.userName,
    );

    String createdSession = await NewFirebaseChats.addSession(
      userDataId: myUserDataId,
      otherUserDataId: otherUserData!.userDataId,
      sessionId: "",
      promptOrPost: postText,
      time: Timestamp.now(),
    );
    fetchedOtherSystemPrompt = await FirebaseUserData.fetchPromptsForUser(
      userDataId: otherUserData!.userDataId,
    );

    newSessionId = createdSession;

    setState(() {});
    await NewFirebaseChats.addSession(
      userDataId: otherUserData!.userDataId,
      otherUserDataId: myUserDataId,
      sessionId: createdSession,
      promptOrPost: postText,
      time: Timestamp.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(
      context,
    ).size.width; // Added to control chat input behavior based on screen width

    return Align(
      alignment: Alignment.bottomRight, // Position the dialog to bottom-right
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Material(
          borderRadius: BorderRadius.circular(10),
          elevation: 5,
          child: SizedBox(
            width: 400, // Adjust width to your preference
            height: 500, // Adjust height to your preference
            child: DashChat(
              currentUser: myself,
              messages: allMessage,
              typingUsers:
                  botTyping, // Replace with the typing user list if needed
              messageListOptions: MessageListOptions(
                scrollController: screenWidth < 500 ? null : _scrollController,
              ),
              inputOptions: InputOptions(
                textInputAction: TextInputAction.done,
                inputDecoration: InputDecoration(
                  contentPadding: const EdgeInsets.all(8),
                  constraints: const BoxConstraints(minHeight: 20),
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
                        Icons.send, // Use an appropriate icon
                        color: ColorManager.vanillaPrimary,
                      ),
                    ),
                  );
                },
                sendOnEnter: true,
                alwaysShowSend: true,
                focusNode: screenWidth < 500 ? null : _focusKeyBoardNode,
                textController: dashChatTextController,
                cursorStyle: const CursorStyle(
                  color: ColorManager.vanillaPrimary,
                ),
              ),
              messageOptions: MessageOptions(
                messageTextBuilder: (message, previousMessage, nextMessage) {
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
                          color: ColorManager.vanillaLightTextColor,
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
                          color: ColorManager.vanillaPrimary.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: ColorManager.vanillaPrimary,
                            width: 1,
                          ),
                        );
                      } else {
                        return BoxDecoration(
                          color: ColorManager.sourcingLight.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: ColorManager.sourcingLight,
                            width: 1,
                          ),
                        );
                      }
                    },
                maxWidth: 220,
                showOtherUsersAvatar: true,
                avatarBuilder: (user, onPressAvatar, onLongPressAvatar) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: CircleAvatar(
                      backgroundImage: NetworkImage(user.profileImage ?? ""),
                      radius: 12,
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                  );
                },
                showCurrentUserAvatar: true,
                showOtherUsersName: true,
                showTime: true,
                messageTimeBuilder: (message, isOwnMessage) {
                  return Text(
                    "${message.createdAt.hour.toString().padLeft(2, '0')}:${message.createdAt.minute.toString().padLeft(2, '0')}",
                    style: const TextStyle(fontSize: 10, color: Colors.grey),
                  );
                },
              ),
              onSend: (ChatMessage message) async {
                try {
                  if (postText == "What can we help you with ?" ||
                      postText == widget.startText) {
                    botTyping.add(bot);
                    allMessage.insert(0, message);
                    setState(() {});

                    await ref.read(
                      addSearchProvider(
                        search: SearchModel(
                          searchId: "",
                          searchedText: dashChatTextController.text,
                          userDataId: otherUserData!.userDataId,
                          searchingUserDataId: myUserData!.userDataId,
                          timeStamp: Timestamp.now(),
                          searchingUser: myUserData!.userName,
                          searchedUser: otherUserData!.userName,
                        ),
                      ).future,
                    );

                    String chatId = "";
                    try {
                      chatId = await ref.read(
                        addChatProvider(
                          messageType: MessageType.text,
                          isSent: false,
                          otherUserDataId: otherUserData!.userDataId,
                          sessionId: newSessionId,
                          userDataId: myUserData!.userDataId,
                          userInput: "",
                          appResponse: postText,
                        ).future,
                      );
                    } catch (e) {
                      print("Error in chatId ${e.toString()}");
                    }

                    await NewFirebaseChats.addOtherChat(
                      isSent: false,
                      exsistingChatId: chatId,
                      otherUserDataId: myUserData!.userDataId,
                      sessionId: newSessionId,
                      userDataId: otherUserData!.userDataId,
                      userInput: message.text,
                      appResponse: postText,
                      // ? widget.userMap.backText
                      // : widget.userMap.promptOrPost,
                      messageType: MessageType.text,
                    );

                    await NewFirebaseChats.addSessionPrompt(
                      userDataId: myUserDataId,
                      otherUserDataId: otherUserData!.userDataId,
                      sessionId: newSessionId,
                      systemPrompt: fetchedOtherSystemPrompt.backStory,
                      isBackStory: true,
                    );

                    await NewFirebaseChats.addSessionPrompt(
                      userDataId: otherUserData!.userDataId,
                      otherUserDataId: myUserData!.userDataId,
                      sessionId: newSessionId,
                      systemPrompt: fetchedOtherSystemPrompt.backStory,
                      isBackStory: true,
                    );

                    Map<String, dynamic> fetchedOtherSystemPrompt2 =
                        await NewFirebaseChats.fetchSessionPrompt(
                          otherUserDataId: otherUserData!.userDataId,
                          userDataId: myUserData!.userDataId,
                          sessionId: newSessionId,
                        );

                    Map<String, dynamic> fromOpenAi = {};

                    fromOpenAi = await ref.read(
                      addOpenAiMessageProvider(
                        roleDescription: "",
                        userRole: "",
                        otherUserId: otherUserData!.userId,
                        messageType: MessageType.text,
                        responses: [],
                        backStory: fetchedOtherSystemPrompt2["system_prompt"],
                        chatId: chatId,
                        myUserDataId: myUserDataId,
                        myPageId: myUserData!.userDataId,
                        otherPageId: otherUserData!.userDataId,
                        otherUserDataId: otherUserData!.userDataId,
                        previousChats: currentUserChats,
                        isSent: false,
                        sessionId: newSessionId,
                        prompt: message.text,
                        backText: "",
                        otherUser: otherUserData!.userName,
                        askedUser: myUserData!.userName,
                        answer: "",
                      ).future,
                    );

                    await NewFirebaseChats.updateOtherChat(
                      otherUserDataId: otherUserData!.userDataId,
                      myUserDataId: myUserData!.userDataId,
                      sessionId: newSessionId,
                      isSent: false,
                      chatId: fromOpenAi["chatId"],
                      prompt: "",
                      response: fromOpenAi["response"],
                      messageType: MessageType.text,
                    );

                    await NewFirebaseChats.updateChatTimeStamp(
                      userDataId: myUserData!.userDataId,
                      chatTime: Timestamp.now(),
                      sessionTime: Timestamp.now(),
                      userName: otherUserData!.userName,
                    );

                    await NewFirebaseChats.updateChatTimeStamp(
                      userDataId: otherUserData!.userDataId,
                      chatTime: Timestamp.now(),
                      sessionTime: Timestamp.now(),
                      userName: myUserData!.userName,
                    );

                    await NewFirebaseChats.updateMyUserChatTimestamp(
                      userDataId: myUserDataId,
                      otherDataId: otherUserData!.userDataId,
                      newTime: Timestamp.now(),
                    );

                    await NewFirebaseChats.updateMyUserChatTimestamp(
                      userDataId: otherUserData!.userDataId,
                      otherDataId: myUserDataId,
                      newTime: Timestamp.now(),
                    );

                    await NewFirebaseChats.updateOtherChat(
                      otherUserDataId: otherUserData!.userDataId,
                      myUserDataId: myUserData!.userDataId,
                      sessionId: newSessionId,
                      isSent: false,
                      chatId: fromOpenAi["chatId"],
                      prompt: message.text,
                      response: fromOpenAi["response"],
                      messageType: MessageType.text,
                    );

                    await NewFirebaseChats.addOtherChat(
                      exsistingChatId: fromOpenAi["chatId"],
                      appResponse: fromOpenAi["response"],
                      otherUserDataId: myUserData!.userDataId,
                      userDataId: otherUserData!.userDataId,
                      userInput: "",
                      sessionId: newSessionId,
                      isSent: false,
                      messageType: MessageType.text,
                    );

                    await addPreviousChats(
                      userDataId: myUserDataId,
                      pageId: otherUserData!.userDataId,
                      sessionId: newSessionId,
                    );

                    botTyping.remove(bot);

                    postText = "";
                    setState(() {});
                  } else {
                    botTyping.add(bot);
                    allMessage.insert(0, message);
                    setState(() {});

                    Map<String, dynamic> fromOpenAi = {};

                    Map<String, dynamic> fetchedOtherSystemPrompt =
                        await NewFirebaseChats.fetchSessionPrompt(
                          otherUserDataId: otherUserData!.userDataId,
                          userDataId: myUserData!.userDataId,
                          sessionId: newSessionId,
                        );

                    fromOpenAi = await ref.read(
                      addOpenAiMessageProvider(
                        roleDescription: "",
                        userRole: "",
                        messageType: MessageType.text,
                        responses: [],
                        backStory: fetchedOtherSystemPrompt["system_prompt"],
                        chatId: lastChatId,
                        myUserDataId: myUserDataId,
                        otherUserId: otherUserData!.userId,
                        myPageId: myUserData!.userDataId,
                        otherPageId: otherUserData!.userDataId,
                        otherUserDataId: otherUserData!.userDataId,
                        previousChats: currentUserChats,
                        isSent: false,
                        sessionId: newSessionId,
                        prompt: message.text,
                        backText: "",
                        otherUser: otherUserData!.userName,
                        askedUser: myUserData!.userName,
                        answer: "",
                      ).future,
                    );

                    // await NewFirebaseChats.updateChatSessionTimestamp(
                    //     userDataId: myUserDataId, newTime: Timestamp.now());

                    // await NewFirebaseChats.updateChatSessionTimestamp(
                    //     userDataId: otherUserData!.userDataId,
                    //     newTime: Timestamp.now());

                    // update my chat timestamp
                    await NewFirebaseChats.updateChatTimestamp(
                      userDataId: myUserDataId,
                      userName: otherUserData!.userName,
                      newTime: Timestamp.now(),
                    );

                    await NewFirebaseChats.updateChatTimestamp(
                      userDataId: otherUserData!.userDataId,
                      userName: myUserData!.userName,
                      newTime: Timestamp.now(),
                    );
                    await NewFirebaseChats.updateMyUserChatTimestamp(
                      userDataId: myUserDataId,
                      otherDataId: otherUserData!.userDataId,
                      newTime: Timestamp.now(),
                    );

                    await NewFirebaseChats.updateMyUserChatTimestamp(
                      userDataId: otherUserData!.userDataId,
                      otherDataId: myUserDataId,
                      newTime: Timestamp.now(),
                    );

                    // update others chat timestamp

                    await NewFirebaseChats.updateOtherChat(
                      otherUserDataId: otherUserData!.userDataId,
                      myUserDataId: myUserData!.userDataId,
                      sessionId: newSessionId,
                      isSent: false,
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
                      sessionId: newSessionId,
                      isSent: false,
                      messageType: MessageType.text,
                    );

                    await addPreviousChats(
                      userDataId: myUserDataId,
                      pageId: otherUserData!.userDataId,
                      sessionId: newSessionId,
                    );

                    botTyping.remove(bot);
                    setState(() {});
                  }
                } catch (e) {
                  print("Getting an error ${e.toString()}");
                }

                // setState(() {
                //   allMessage.add(message);
                // });
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> addPreviousChats({
    required String userDataId,
    required String pageId,
    required String sessionId,
  }) async {
    final userChat = await ref.read(
      getNewFutureChatsProvider(
        isSent: false,
        userId: userDataId,
        otherUserDataId: pageId,
        sessionId: sessionId,
      ).future,
    );

    allMessage.clear();

    currentUserChats = userChat;
    currentUserChats.sort((a, b) => a["timeStamp"].compareTo(b["timeStamp"]));

    lastChatId = userChat.last["chatId"];
    lastChatUserInput = userChat.last["userInput"];
    lastChatAppResponse = userChat.last["appResponse"];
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
      // if (true) {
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
}
