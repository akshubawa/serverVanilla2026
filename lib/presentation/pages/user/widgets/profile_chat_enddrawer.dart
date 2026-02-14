import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;

import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class ChatDrawer extends StatelessWidget {
  final double screenWidth;
  final double screenHeight;
  final List<Map<String, dynamic>> userChatPages;
  final List<String> userPageNames;
  final String? selectedPage;
  final Function(String sessionId, String selectedPageId, bool isSent)
  onSessionTap;
  final bool isSent;
  final List<Map<String, dynamic>> sessionsWithChatsSent;
  final List<Map<String, dynamic>> sessionsWithChatsReceived;
  final int selectedSentIndex;
  final int selectedReceivedIndex;

  const ChatDrawer({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.userChatPages,
    required this.userPageNames,
    required this.selectedPage,
    required this.onSessionTap,
    required this.isSent,
    required this.sessionsWithChatsSent,
    required this.sessionsWithChatsReceived,
    required this.selectedSentIndex,
    required this.selectedReceivedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: SizedBox(
          width: screenWidth * 0.25,
          height: screenHeight,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(40),
                bottomLeft: Radius.circular(40),
              ),
              shape: BoxShape.rectangle,
              color: ColorManager.sourcingLight,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(2, -2),
                  blurRadius: 2,
                  spreadRadius: 6,
                  color: Colors.black.withOpacity(0.1),
                  inset: true,
                ),
                BoxShadow(
                  offset: const Offset(-2, -2),
                  blurRadius: 2,
                  spreadRadius: 1,
                  color: Colors.black.withOpacity(0.3),
                  inset: true,
                ),
              ],
            ),
            child: Column(
              children: [
                // Chats section
                SizedBox(
                  height: screenHeight / 2,
                  child: Column(
                    children: [
                      const Text(
                        "Chats",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: ColorManager.vanillaPrimary,
                        ),
                      ),
                      if (userChatPages.isNotEmpty)
                        SingleChildScrollView(
                          child: SizedBox(
                            height: screenHeight / 2 - 60,
                            width: screenWidth * 0.24,
                            child: ListView.builder(
                              shrinkWrap: true,
                              itemCount: userPageNames.length,
                              scrollDirection: Axis.vertical,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ),
                                  child: InkWell(
                                    onTap: () {
                                      // Call the onSessionTap callback function
                                      onSessionTap(
                                        "",
                                        userChatPages[index]['userDataId'],
                                        true,
                                      );
                                    },
                                    child: Container(
                                      width: 280,
                                      decoration: BoxDecoration(
                                        color:
                                            selectedPage == userPageNames[index]
                                            ? ColorManager.vanillaPrimary
                                            : Colors.white,
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0,
                                          vertical: 8,
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              IconlyLight.profile,
                                              color:
                                                  selectedPage ==
                                                      userPageNames[index]
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                            const SizedBox(width: 10),
                                            SizedBox(
                                              width: 189,
                                              child: Text(
                                                userPageNames[index],
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color:
                                                      selectedPage ==
                                                          userPageNames[index]
                                                      ? Colors.white
                                                      : Colors.black,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Sessions section
                SizedBox(
                  height: screenHeight / 2,
                  child: Column(
                    children: [
                      const Text(
                        "Session",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: ColorManager.vanillaPrimary,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Toggle between Sent and Received sessions
                      Container(
                        width: 220,
                        height: 40,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(10),
                          ),
                          border: Border.all(color: Colors.white),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () => onSessionTap("", "", true),
                              child: Container(
                                height: 30,
                                width: 80,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: isSent
                                        ? ColorManager.vanillaPrimary
                                        : Colors.black.withOpacity(0.2),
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
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSent
                                          ? Colors.white
                                          : ColorManager.vanillaPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => onSessionTap("", "", false),
                              child: Container(
                                height: 30,
                                width: 80,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: !isSent
                                        ? ColorManager.vanillaPrimary
                                        : Colors.black.withOpacity(0.2),
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(4),
                                  ),
                                  color: !isSent
                                      ? ColorManager.vanillaPrimary
                                      : Colors.transparent,
                                ),
                                child: Center(
                                  child: Text(
                                    "Received",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: !isSent
                                          ? Colors.white
                                          : ColorManager.vanillaPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Render either Sent or Received sessions
                      SizedBox(
                        height: screenHeight / 2 - 90,
                        width: 280,
                        child:
                            (isSent
                                    ? sessionsWithChatsSent
                                    : sessionsWithChatsReceived)
                                .isEmpty
                            ? const Center(child: Text("No chats"))
                            : ListView.builder(
                                itemCount:
                                    (isSent
                                            ? sessionsWithChatsSent
                                            : sessionsWithChatsReceived)
                                        .length,
                                itemBuilder: (context, index) {
                                  final sessionPrompt = (isSent
                                      ? sessionsWithChatsSent
                                      : sessionsWithChatsReceived)[index]["sessionPrompt"];
                                  final sessionId = (isSent
                                      ? sessionsWithChatsSent
                                      : sessionsWithChatsReceived)[index]["sessionId"];
                                  final isSelected = isSent
                                      ? selectedSentIndex == index
                                      : selectedReceivedIndex == index;
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(10),
                                        ),
                                        border: Border.all(
                                          color: isSelected
                                              ? ColorManager.vanillaPrimary
                                              : ColorManager.vanillaTextColor
                                                    .withOpacity(0.1),
                                        ),
                                        color: isSelected
                                            ? ColorManager.vanillaPrimary
                                            : ColorManager.vanillaSecondry,
                                      ),
                                      child: ListTile(
                                        onTap: () {
                                          onSessionTap(sessionId, "", isSent);
                                        },
                                        title: Text(
                                          sessionPrompt,
                                          style: GoogleFonts.raleway(
                                            textStyle: TextStyle(
                                              fontSize: 12,
                                              color: isSelected
                                                  ? Colors.white
                                                  : Colors.black,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
