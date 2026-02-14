import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/widget/anonymous_dialog.dart';

class FollowButton extends ConsumerStatefulWidget {
  FollowButton({
    super.key,
    required this.followingUserId,
    required this.myUserId,
    required String visitingUserId,
    this.isFollowing = false,
  });

  final String followingUserId;
  final String myUserId;
  bool isFollowing;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FollowButtonState();
}

class _FollowButtonState extends ConsumerState<FollowButton> {
  final TextEditingController emailOrPhone = TextEditingController();

  String followText = "";

  @override
  Widget build(BuildContext context) {
    if (widget.isFollowing) {
      setState(() {
        followText = "Following";
      });
    } else {
      followText = "Follow";
    }
    return Container(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.only(right: 00),
        child: Builder(
          builder: (context) {
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.vanillaPrimary,
                textStyle: const TextStyle(color: Colors.white),
              ),
              child: Text(
                followText,
                style: const TextStyle(color: ColorManager.white),
              ),
              onPressed: () async {
                if (FirebaseAuth.instance.currentUser!.isAnonymous) {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AnonymousDialog(
                        isHomeChat: false,
                        isAnonymous: true,
                        otherUserDataId: widget.followingUserId,
                        isFollow: true,
                      );
                    },
                  );
                } else if (widget.followingUserId != widget.myUserId) {
                  if (widget.isFollowing) {
                    await ref.read(
                      unfollowUserProvider(
                        myUserDataId: widget.myUserId,
                        followingUserDataId: widget.followingUserId,
                      ).future,
                    );
                    setState(() {
                      widget.isFollowing = false;
                      followText = "Follow";
                    });
                    CustomToast.successToast(context, "Unfollowed", "Success");
                  } else {
                    await ref.read(
                      followUserProvider(
                        followingUserDataId: widget.followingUserId,
                        myUserDataId: widget.myUserId,
                      ).future,
                    );
                    setState(() {
                      widget.isFollowing = true;
                      followText = "Following";
                    });
                    CustomToast.successToast(
                      context,
                      "Following user",
                      "Success",
                    );
                  }
                } else {
                  print("Inside 3nd condition");
                  CustomToast.failureToast(
                    context,
                    "Cannot follow",
                    "You cannot follow yourself",
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}
