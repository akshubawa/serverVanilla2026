import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class InputText extends StatefulWidget {
  InputText({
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
  State<InputText> createState() => _InputTextState();
}

class _InputTextState extends State<InputText> {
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
    return SizedBox(
      width: widget.widthMain,
      height: widget.heightMain,
      child: GestureDetector(
        onTap: () => widget.onPressed(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.titleOff
                ? const SizedBox(height: 0)
                : Text(widget.title, style: const TextStyle(fontSize: 18)),
            Container(
              height: widget.height,
              width: widget.width,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                border: widget.removeBorder
                    ? Border.all(width: 0, color: Colors.white)
                    : Border.all(width: 0.4),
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
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black38,
                      ),
                      maxLines: widget.maxLines,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.only(left: 8),
                        hintText: widget.hintText,
                      ),
                      contextMenuBuilder:
                          (
                            BuildContext context,
                            EditableTextState editableTextState,
                          ) {
                            final List<ContextMenuButtonItem> buttonItems = [];

                            buttonItems.addAll(
                              editableTextState.contextMenuButtonItems,
                            );

                            buttonItems.add(
                              ContextMenuButtonItem(
                                label: 'Bold',
                                onPressed: () {
                                  final String selectionText = editableTextState
                                      .textEditingValue
                                      .selection
                                      .textInside(
                                        editableTextState.textEditingValue.text,
                                      );
                                  final String newText = '**$selectionText**';
                                  widget.textEditingController?.text =
                                      editableTextState.textEditingValue.text
                                          .replaceRange(
                                            editableTextState
                                                .textEditingValue
                                                .selection
                                                .start,
                                            editableTextState
                                                .textEditingValue
                                                .selection
                                                .end,
                                            newText,
                                          );
                                },
                              ),
                            );

                            buttonItems.add(
                              ContextMenuButtonItem(
                                label: 'Italic',
                                onPressed: () {
                                  final String selectionText = editableTextState
                                      .textEditingValue
                                      .selection
                                      .textInside(
                                        editableTextState.textEditingValue.text,
                                      );
                                  final String newText = '_${selectionText}_';
                                  widget.textEditingController?.text =
                                      editableTextState.textEditingValue.text
                                          .replaceRange(
                                            editableTextState
                                                .textEditingValue
                                                .selection
                                                .start,
                                            editableTextState
                                                .textEditingValue
                                                .selection
                                                .end,
                                            newText,
                                          );
                                },
                              ),
                            );

                            return AdaptiveTextSelectionToolbar(
                              anchors: editableTextState.contextMenuAnchors,
                              children: buttonItems.map((
                                ContextMenuButtonItem buttonItem,
                              ) {
                                return CupertinoButton(
                                  borderRadius: null,
                                  color: ColorManager.primaryColor,
                                  disabledColor: const Color(0xffaaaaff),
                                  onPressed: buttonItem.onPressed,
                                  padding: const EdgeInsets.all(10.0),
                                  pressedOpacity: 0.7,
                                  child: SizedBox(
                                    width: 200.0,
                                    child: Text(
                                      CupertinoTextSelectionToolbarButton.getButtonLabel(
                                        context,
                                        buttonItem,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            );
                          },
                    ),
                  ),
                  widget.showIcon
                      ? Icon(widget.icon)
                      : Opacity(
                          opacity: 0.5,
                          child: SvgPicture.asset(
                            widget.svgPath,
                            fit: BoxFit.contain,
                            height: 24,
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
