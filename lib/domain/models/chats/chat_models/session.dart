
class Session {
  String userRole;
  String roleDescription;
  String myUserDataId;
  String promptOrPost;
  String otherUserDataId;
  String backText;
  List<String> responses = [];
  bool isPost;
  bool trigger;
  bool isHomeChat;
  Session({
    this.isHomeChat = true,
    this.trigger = false,
    this.userRole = "",
    this.roleDescription = "",
    this.myUserDataId = "",
    this.promptOrPost = "",
    this.otherUserDataId = "",
    this.backText = "",
    this.isPost = true,
    this.responses = const [],
  });
}
