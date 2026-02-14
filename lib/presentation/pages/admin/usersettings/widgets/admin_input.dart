import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AdminInputText extends StatefulWidget {
  AdminInputText({
    super.key,
    this.textEditingController,
    required this.title,
    required this.onPressed,
    this.onChanged,
    this.width = 300,
    this.height = 40,
    this.widthMain = 120,
    this.heightMain = 80,
    this.textWidth = 80,
    this.hintText = "",
    this.svgPath = "",
    this.maxLines = 1,
    required this.icon,
    this.showIcon = true,
    this.readOnly = false,
    this.titleOff = false,
    this.numberOnly = false,
    this.removeBorder = false,
  });

  final TextEditingController? textEditingController;
  final Function onPressed;
  final ValueChanged<String>? onChanged;
  final String title;
  final String hintText;
  final String svgPath;
  final IconData icon;
  bool showIcon, readOnly, titleOff, numberOnly, removeBorder;
  int maxLines;
  double height, heightMain, width, widthMain, textWidth;

  @override
  State<AdminInputText> createState() => _InputTextState();
}

class _InputTextState extends State<AdminInputText> {
  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      BrowserContextMenu.disableContextMenu();
    }
  }

  @override
  void dispose() {
    if (kIsWeb) {
      BrowserContextMenu.enableContextMenu();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.widthMain,
      height: widget.heightMain,
      child: GestureDetector(
        onTap: () => widget.onPressed(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.titleOff
                ? SizedBox(height: 0)
                : Text(
                    widget.title,
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
            Container(
              height: widget.height,
              width: widget.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                border: widget.removeBorder
                    ? Border.all(width: 0, color: Colors.white)
                    : Border.all(width: 0.5, color: Colors.white),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      readOnly: widget.readOnly,
                      controller: widget.textEditingController,
                      keyboardType: TextInputType.multiline,
                      onChanged: widget.onChanged,
                      style: const TextStyle(fontSize: 14, color: Colors.white),
                      maxLines: widget.maxLines,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.only(left: 8),
                        hintText: widget.hintText,
                        hintStyle: const TextStyle(color: Colors.white54),
                      ),
                    ),
                  ),
                  widget.showIcon
                      ? Icon(widget.icon, color: Colors.white)
                      : Opacity(
                          opacity: 0.5,
                          child: SvgPicture.asset(
                            widget.svgPath,
                            fit: BoxFit.contain,
                            height: 24,
                            color: Colors.white,
                          ),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
