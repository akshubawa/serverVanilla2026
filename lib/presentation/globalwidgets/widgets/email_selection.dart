import 'package:flutter/material.dart';
import 'package:multiple_search_selection/multiple_search_selection.dart'; // Import your multiple_search package

class EmailSelectionWidget extends StatelessWidget {
  final List<String> emails;
  final MultipleSearchController controller;

  const EmailSelectionWidget({super.key, 
    required this.emails,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 380,
      width: 300,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // MultipleSearchSelection<String>(
            
          //   searchField: TextField(
          //     decoration: InputDecoration(
          //       hintText: 'Search emails',
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(6),
          //       ),
          //     ),
          //   ),
          //   onSearchChanged: (text) {
          //     print('Text is $text');
          //   },
          //   items: emails,
          //   fieldToCheck: (email) => email,
          //   // itemBuilder: (email, index,t) {
          //   //   return Container(
          //   //     height: 30,
          //   //     // decoration: BoxDecoration(
          //   //     //   borderRadius: BorderRadius.circular(6),
          //   //     //   color: Colors.white,
          //   //     // ),
          //   //     child: Padding(
          //   //       padding: const EdgeInsets.all(4.0),
          //   //       child: Text(email),
          //   //     ),
          //   //   );
          //   // },
          //   pickedItemBuilder: (email) {
          //     return Container(
          //       height: 30,
          //       // decoration: BoxDecoration(
          //       //   color: Colors.white,
          //       //   border: Border.all(color: Colors.grey[400]!),
          //       // ),
          //       child: Padding(
          //         padding: const EdgeInsets.all(4),
          //         child: Row(
          //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //           children: [
          //             Text(email),
          //             Icon(IconlyLight.closeSquare),
          //           ],
          //         ),
          //       ),
          //     );
          //   },
          //   onTapShowedItem: () {},
          //   onPickedChange: (items) {},
            
          //   onItemAdded: (item) {},
          //   onItemRemoved: (item) {},
          //   sortShowedItems: true,
          //   sortPickedItems: true,
          //   caseSensitiveSearch: false,
          //   clearSearchFieldOnSelect: true,
          //   onTapClearAll: () {
          //     // 
          //   },
          //   pickedItemSpacing: 0,
          //   pickedItemsContainerMaxHeight: 100,
          //   // showedItemContainerHeight: 50,
          //   fuzzySearch: FuzzySearch.jaro,
          //   itemsVisibility: ShowedItemsVisibility.alwaysOn,
          //   title: Text(
          //     'Emails',
          //     style: TextStyle(
          //       fontSize: 16,
          //       fontWeight: FontWeight.bold,
          //     ),
          //   ),
          //   clearAllButton: Icon(IconlyLight.delete),
          //   showSelectAllButton: true,
          //   maximumShowItemsHeight: 80,
          //   controller: controller,
          // ),
        ],
      ),
    );
  }
}
