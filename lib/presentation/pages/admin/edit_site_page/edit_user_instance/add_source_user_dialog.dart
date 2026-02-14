import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';

class AddSourceUserDialog extends ConsumerStatefulWidget {
  const AddSourceUserDialog({
    super.key,
    required this.email,
    required this.userName,
    this.password = "SomeThing",
    required this.onAdd,
  });

  final String email;
  final String userName;
  final String password;

  final Function(
    String email,
    String userName,
    String password,
    bool isCity,
    bool isPeople,
  )
  onAdd;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddSourceUserDialogState();
}

class _AddSourceUserDialogState extends ConsumerState<AddSourceUserDialog> {
  final TextEditingController emailController = TextEditingController();

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  List<bool> isSelected = [true, false, false];
  String selectedOption = "Cities";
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
          children: [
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
            ToggleButtons(
              isSelected: isSelected,
              onPressed: (index) {
                setState(() {
                  for (int i = 0; i < isSelected.length; i++) {
                    isSelected[i] = (i == index);
                  }
                  selectedOption = isSelected[0]
                      ? "Cities"
                      : isSelected[1]
                      ? "Colonies"
                      : "People";
                  if (selectedOption == "Colonies") {
                    emailController.text =
                        "anonymousColonies@vanillainternet.com";
                  }

                  if (selectedOption == "Cities") {
                    emailController.text =
                        "anonymousCities@vanillainternet.com";
                  }

                  if (selectedOption == "People") {
                    emailController.text =
                        "anonymousPeople@vanillainternet.com";
                  }
                });
              },
              borderRadius: BorderRadius.circular(10),
              selectedColor: Colors.white,
              fillColor: ColorManager.vanillaPrimary,
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text("Cities"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text("Colonies"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text("People"),
                ),
              ],
            ),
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
                            selectedOption == "Cities",
                            selectedOption == "People",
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
