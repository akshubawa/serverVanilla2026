import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_social_button/flutter_social_button.dart';

class ShareDialog extends ConsumerStatefulWidget {
  const ShareDialog({
    super.key,
    required this.onLinkedIn,
    required this.onTwitter,
    required this.onWhatsApp,
    required this.onEmail,
    required this.onCopy,
    required this.userUrl,
  });
  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);
  final VoidCallback onLinkedIn;
  final VoidCallback onTwitter;
  final VoidCallback onWhatsApp;
  final VoidCallback onEmail;
  final VoidCallback onCopy;

  final String userUrl;

  @override
  ConsumerState<ShareDialog> createState() => _ShareDialogState();
}

class _ShareDialogState extends ConsumerState<ShareDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 300,
        height: 200,
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15.0),
            boxShadow: [
              BoxShadow(
                  offset: const Offset(12, 26),
                  blurRadius: 50,
                  spreadRadius: 0,
                  color: Colors.grey.withOpacity(.1)),
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(
              height: 8,
            ),
            Stack(
              children: [
                const Center(
                  child: Text(
                    "Vanilla Internet",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(
                      Icons.cancel_outlined,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 6,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FlutterSocialButton(
                  onTap: widget.onLinkedIn,
                  buttonType: ButtonType.linkedin,
                  mini: true,
                ),
                FlutterSocialButton(
                  onTap: widget.onTwitter,
                  buttonType: ButtonType.twitter,
                  mini: true,
                ),
                FlutterSocialButton(
                  onTap: widget.onWhatsApp,
                  buttonType: ButtonType.whatsapp,
                  mini: true,
                ),
                FlutterSocialButton(
                  onTap: widget.onEmail,
                  buttonType: ButtonType.email,
                  mini: true,
                ),
              ],
            ),
            const SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: widget.onCopy,
                        icon: const Icon(
                          Icons.copy,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
