import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/l10n/l1On.dart';

class RouteMenu extends StatefulWidget {
  const RouteMenu({
    super.key,
    required this.selectedSection,
    required this.screenWidth,
    required this.menuItems,
    required this.onTapMenu,
  });

  final String selectedSection;
  final double screenWidth;
  final List<Map<String, dynamic>> menuItems;
  final Function(String selectedMenu) onTapMenu;

  @override
  _RouteMenuState createState() => _RouteMenuState();
}

class _RouteMenuState extends State<RouteMenu> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Function to scroll to the tapped item and center it
  void _scrollToItem(int index) {
    final screenWidth = widget.screenWidth;
    double itemWidth = screenWidth < 800
        ? 210
        : 600; // The width of the menu item container
    double spacing = screenWidth < 800 ? 4 : 10; // The spacing between items

    double itemOffset = (index * (itemWidth + spacing));

    // Calculate the offset to center the item in the viewport
    double centerOffset = itemOffset - (screenWidth / 2) + (itemWidth / 2);

    // Ensure the offset doesn't exceed the ScrollController's bounds
    double maxScrollExtent = _scrollController.position.maxScrollExtent;
    double minScrollExtent = _scrollController.position.minScrollExtent;

    double finalOffset = centerOffset.clamp(minScrollExtent, maxScrollExtent);

    _scrollController.animateTo(
      finalOffset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    double buttonFontSize = 20;
    double spacing = 10;

    if (widget.screenWidth < 800) {
      buttonFontSize = 18;
      spacing = 8;
    } else if (widget.screenWidth < 560) {
      buttonFontSize = 16;
      spacing = 6;
    }

    return SizedBox(
      width: widget.screenWidth < 800 ? 180 : 400,
      child: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: SingleChildScrollView(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: widget.menuItems.asMap().entries.map((entry) {
              int index = entry.key;
              String pageName = entry.value['pageName'];

              return Padding(
                padding: EdgeInsets.symmetric(horizontal: spacing),
                child: GestureDetector(
                  onTap: () {
                    widget.onTapMenu(pageName);
                    _scrollToItem(
                      index,
                    ); // Scroll to the tapped item and center it
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        getLocalizedPageName(context, pageName),
                        style: GoogleFonts.raleway(
                          textStyle: TextStyle(
                            color: widget.selectedSection == pageName
                                ? Colors.black
                                : Colors.grey,
                            fontSize: buttonFontSize,
                            fontWeight: widget.selectedSection == pageName
                                ? FontWeight
                                      .bold // Bold for selected item
                                : FontWeight.w500,
                          ),
                        ),
                      ),
                      // Spacing between text and underline
                      const SizedBox(height: 2), // Adjust the space as needed
                      // Underline
                      Container(
                        height: 2, // Thickness of underline
                        width:
                            buttonFontSize *
                            pageName.length *
                            0.6, // Dynamic underline width
                        color: widget.selectedSection == pageName
                            ? Colors.black
                            : Colors.transparent,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
