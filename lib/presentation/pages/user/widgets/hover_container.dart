import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class HoverContainer extends StatefulWidget {
  final String text;
  final double screenWidth;

  const HoverContainer({
    super.key,
    required this.text,
    required this.screenWidth,
  });

  @override
  _HoverContainerState createState() => _HoverContainerState();
}

class _HoverContainerState extends State<HoverContainer> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: _isHovering ? Colors.grey[100] : Colors.white,
            borderRadius: BorderRadius.circular(20),
            // border: Border.all(width: 0.6, color: Colors.black12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: widget.screenWidth < 1000
                      ? widget.screenWidth < 600
                            ? widget.screenWidth - 100
                            : 250
                      : 410,
                  child: Text(
                    widget.text,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Icon(
                  Icons.send,
                  color: ColorManager.vanillaPrimary.withOpacity(0.6),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
