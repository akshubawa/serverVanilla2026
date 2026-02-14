import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:multiple_search_selection/multiple_search_selection.dart';

import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/domain/models/admin/mail/mail_model.dart';
import 'package:servervanilla2026/domain/models/chats/message/message_model.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/input_box.dart';

class SendProfileMailDialog extends ConsumerStatefulWidget {
  const SendProfileMailDialog({
    super.key,
    required this.emails,
    required this.userName,
  });

  final List<String> emails;
  final String userName;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SendProfileMailDialogState();
}

class _SendProfileMailDialogState extends ConsumerState<SendProfileMailDialog> {
  TextEditingController bodyController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  MultipleSearchController multipleSearchController =
      MultipleSearchController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 460,
        height: 500,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              offset: const Offset(12, 26),
              blurRadius: 50,
              spreadRadius: 0,
              color: Colors.grey.withOpacity(.1),
            ),
          ],
        ),
        child: Column(
          children: [
            const Column(
              children: [
                SizedBox(height: 8),
                Text(
                  "servervanilla2026",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
              ],
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    InputText(
                      widthMain: 300,
                      width: 300,
                      height: 100,
                      heightMain: 100,
                      titleOff: true,
                      title: "Subject",
                      hintText: "Subject",
                      textEditingController: subjectController,
                      onPressed: () {},
                      icon: IconlyLight.paper,
                      showIcon: false,
                      textWidth: 299,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 10),
                    InputText(
                      widthMain: 300,
                      width: 300,
                      height: 200,
                      heightMain: 220,
                      titleOff: true,
                      title: "Body",
                      hintText: "Body",
                      textEditingController: bodyController,
                      onPressed: () {},
                      icon: IconlyLight.paper,
                      showIcon: false,
                      textWidth: 299,
                      maxLines: 8,
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomButton(
                  text: "Cancel",
                  bgColor: Colors.grey,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  textColor: Colors.white,
                ),
                const SizedBox(width: 40),
                CustomButton(
                  text: "Send",
                  bgColor: ColorManager.vanillaPrimary,
                  onPressed: () async {
                    if (subjectController.text.isEmpty) {
                      CustomToast.failureToast(
                        context,
                        "Subject empty",
                        "Subject is required",
                      );
                      return;
                    }
                    if (bodyController.text.isEmpty) {
                      CustomToast.failureToast(
                        context,
                        "Body empty",
                        "Subject is required",
                      );
                      return;
                    }

                    if (widget.emails.isEmpty) {
                      CustomToast.failureToast(
                        context,
                        "No users selected",
                        "Please select users to want to send email",
                      );
                      return;
                    } else {
                      try {
                        // for (String email in selectedEmails) {
                        final user = await ref.read(
                          addtoMailProvider(
                            mail: MailModel(
                              bcc: widget.emails,
                              message: MessageModel(
                                subject: subjectController.text,
                                text: "Sent from admin",
                                html: formatText(
                                  "This was sent by ${widget.userName} ${bodyController.text} ",
                                ),
                              ),
                            ),
                          ).future,
                        );
                        // }
                        Navigator.of(context).pop();
                        CustomToast.successToast(
                          context,
                          "Email sent",
                          "Email has been sent successfully",
                        );
                      } catch (e) {
                        CustomToast.failureToast(
                          context,
                          "Failed",
                          e.toString(),
                        );
                      }
                    }
                  },
                  textColor: Colors.white,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String formatText(String text) {
    return text.replaceAll(RegExp(r'\n'), '<br>');
  }
}
