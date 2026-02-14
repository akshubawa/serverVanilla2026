import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';

class AddTargetUserDialog extends ConsumerStatefulWidget {
  const AddTargetUserDialog({
    super.key,
    required this.email,
    required this.userName,
    this.password = "SomeThing",
    required this.onAdd,
    required this.userEmailExsists,
  });

  final String email;
  final String userName;
  final String password;
  final bool userEmailExsists;

  final Function(String email, String userName, String password) onAdd;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddTargetUserDialogState();
}

class _AddTargetUserDialogState extends ConsumerState<AddTargetUserDialog> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    emailController.text = widget.email;
    usernameController.text = widget.userName;
    passwordController.text = widget.password;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 600,
        height: 500,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 10),
            if (!widget.userEmailExsists)
              Text("Email exsists", textAlign: TextAlign.center),
            if (widget.userEmailExsists)
              Text(
                "Email doesn't exsists so a new would be created",
                textAlign: TextAlign.center,
              ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 16,
              ),
              child: TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 16,
              ),
              child: TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 16,
              ),
              child: TextField(
                controller: passwordController,
                obscureText: false,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(height: 20),
            isLoading
                ? CircularProgressIndicator()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CustomButton(
                        text: "Cancel",
                        height: 40,
                        width: 100,
                        bgColor: Colors.white,
                        borderRadius: 16,
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        textColor: ColorManager.vanillaPrimary,
                      ),
                      CustomButton(
                        text: "Add",
                        height: 40,
                        width: 100,
                        bgColor: ColorManager.vanillaPrimary,
                        borderRadius: 16,
                        onPressed: () {
                          setState(() {
                            isLoading = true;
                          });
                          widget.onAdd(
                            emailController.text,
                            usernameController.text,
                            passwordController.text,
                          );
                          setState(() {
                            isLoading = false;
                          });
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
}
