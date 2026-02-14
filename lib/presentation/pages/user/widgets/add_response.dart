import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/add_dialog.dart';

class AddResponse extends ConsumerStatefulWidget {
  const AddResponse({
    super.key,
    required this.onPress,
    required this.responseController,
  });
  final VoidCallback onPress;
  final TextEditingController responseController;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddResponseState();
}

class _AddResponseState extends ConsumerState<AddResponse> {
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
              color: Colors.grey.withOpacity(.1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            const SizedBox(height: 6),
            SizedBox(
              width: 210,
              child: TextField(
                controller: widget.responseController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: const InputDecoration(
                  hintText: "Add response",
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
                SimpleBtn1(text: "Add", onPressed: widget.onPress),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
