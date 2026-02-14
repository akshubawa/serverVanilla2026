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
import 'package:servervanilla2026/presentation/globalwidgets/widgets/email_selection.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/input_box.dart';

class SendMailDialog extends ConsumerStatefulWidget {
  const SendMailDialog({super.key, required this.emails});

  final List<String> emails;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SendMailDialogState();
}

class _SendMailDialogState extends ConsumerState<SendMailDialog> {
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
        width: 760,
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
            Column(
              children: [
                const SizedBox(height: 8),
                const Text(
                  "Vanilla Internet",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                EmailSelectionWidget(
                  emails: widget.emails,
                  controller: multipleSearchController,
                ),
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
                    SizedBox(height: 10),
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

            // SizedBox(
            //   height: 10,
            // ),

            // InputText(
            //   widthMain: 300,
            //   width: 400,
            //   height: 320,
            //   heightMain: 340,
            //   title: "Body",
            //   titleOff: true,
            //   maxLines: 15,
            //   onPressed: () {},
            //   icon: IconlyBold.category,
            //   textEditingController: bodyController,
            //   showIcon: false,
            //   hintText: "Body",
            //   textWidth: 299,
            // ),
            // SizedBox(
            //   height: 20,
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomButton(
                  text: "Cancel",
                  bgColor: Colors.grey,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  textColor: Colors.white,
                ),
                CustomButton(
                  text: "Send",
                  bgColor: ColorManager.vanillaPrimary,
                  onPressed: () async {
                    print("Tapped on send");
                    List selectedEmails =
                        multipleSearchController.getPickedItemsCallback!();

                    print("This are selected mails $selectedEmails");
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

                    if (selectedEmails.isEmpty) {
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
                              bcc: selectedEmails as List<String>,
                              message: MessageModel(
                                subject: subjectController.text,
                                text: "Sent from admin",
                                html: formatText(bodyController.text),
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
