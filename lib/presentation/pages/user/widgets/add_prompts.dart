import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';

class AddPrompts extends ConsumerStatefulWidget {
  const AddPrompts({
    super.key,
    required this.onPress,
    required this.promptsController,
  });
  final Function(String) onPress;
  final TextEditingController promptsController;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddPromptsState();
}

class _AddPromptsState extends ConsumerState<AddPrompts> {
  String selectedLanguage = 'en';
  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 300,
        height: 280,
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                const Text("Select Language: "),
                DropdownButton<String>(
                  value: selectedLanguage,
                  icon: const Icon(Icons.arrow_downward),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedLanguage = newValue!;
                    });
                  },
                  items: <String>['en', 'hi'].map<DropdownMenuItem<String>>((
                    String value,
                  ) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value == 'en' ? 'English' : 'Hindi'),
                    );
                  }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: 210,
              child: TextField(
                controller: widget.promptsController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: const InputDecoration(
                  hintText: "Add Prompt",
                  hintStyle: TextStyle(fontSize: 14),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SimpleBtn1(
                  text: "Cancel",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  invertedColors: true,
                ),
                SimpleBtn1(
                  text: "Add",
                  onPressed: () => widget.onPress(selectedLanguage),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
