import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/user/details/firebase_userdetails.dart';

class AddDialog extends ConsumerStatefulWidget {
  const AddDialog({
    super.key,
    required this.linkFunction,
    required this.questionController,
    this.isToggle = true,
    this.isEdit = false,
    this.isEditBots = false,
    this.editUser = "",
  });
  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);
  final Function linkFunction;
  final TextEditingController questionController;
  final bool isToggle;
  final bool isEdit;
  final bool isEditBots;
  final String editUser;

  @override
  ConsumerState<AddDialog> createState() => _AddAddDialogState();
}

class _AddAddDialogState extends ConsumerState<AddDialog> {
  String? _selectedOption = "system";
  List<String> _filteredUserNames = [];
  List<Map<String, String>> userNames = [];
  bool _isLoading = false;
  Map<String, String> selectedUser = {};

  void _filterUserNames() {
    setState(() {
      _isLoading = true;
    });
    _filteredUserNames = userNames
        .where(
          (user) =>
              _selectedOption == null || user['userType'] == _selectedOption,
        )
        .map((user) => user['userName']!)
        .toList();
    setState(() {
      _isLoading = false;
    });
  }

  Future<List<String>> _getOptions(String searchText) async {
    if (searchText.isEmpty) {
      return _filteredUserNames;
    }
    return _filteredUserNames
        .where(
          (username) =>
              username.toLowerCase().contains(searchText.toLowerCase()),
        )
        .toList();
  }

  Future<void> fetchUsernames() async {
    setState(() {
      _isLoading = true;
    });

    userNames = await FirebaseUserDetails.getUserNamesAndTypes();
    _filterUserNames();

    setState(() {
      _isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    fetchUsernames();
    _filterUserNames();
  }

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
            Text(
              widget.isEdit
                  ? "Edit ${widget.isToggle ? "Toggle" : "Bot"}"
                  : "Add ${widget.isToggle ? "Toggle" : "Bot"}",
              style: const TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            if (widget.isToggle)
              SizedBox(
                width: 210,
                child: TextField(
                  controller: widget.questionController,
                  textAlign: TextAlign.left,
                  textInputAction: TextInputAction.go,
                  onChanged: (value) {},
                  decoration: const InputDecoration(
                    hintText: "Add toggle",
                    hintStyle: TextStyle(fontSize: 14),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(width: 1, color: Colors.black),
                    ),
                  ),
                ),
              ),
            if (!widget.isToggle)
              SizedBox(
                width: 280,
                child: Autocomplete(
                  initialValue: TextEditingValue(
                    text: widget.isEdit ? widget.editUser : "",
                  ),
                  optionsBuilder: (TextEditingValue textEditingValue) async {
                    _filterUserNames();
                    return _getOptions(textEditingValue.text);
                  },
                  optionsViewBuilder: (context, onSelected, options) {
                    const maxHeight = 300.0;
                    final containerHeight = options.length * 56.0;
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        color: ColorManager.primaryColor,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: SizedBox(
                          height: containerHeight > maxHeight
                              ? maxHeight
                              : containerHeight,
                          width: 340,
                          child: _isLoading
                              ? const Center(child: CircularProgressIndicator())
                              : SizedBox(
                                  height: containerHeight > maxHeight
                                      ? maxHeight - 40
                                      : containerHeight - 40,
                                  width: 300,
                                  child: ListView.builder(
                                    itemCount: options.length,
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: false,
                                    itemBuilder: (context, index) {
                                      final item = options.elementAt(index);
                                      return InkWell(
                                        onTap: () {
                                          onSelected(item);
                                        },
                                        child: Padding(
                                          padding: const EdgeInsets.all(16),
                                          child: Text(
                                            item,
                                            style: const TextStyle(
                                              color: ColorManager.white,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                        ),
                      ),
                    );
                  },
                  onSelected: (username) async {
                    Map<String, String>? selectedCheckUser = userNames
                        .firstWhere((user) => user['userName'] == username);

                    String selectedValue = selectedCheckUser['userDataId']!;
                    setState(() {
                      selectedUser = {username: selectedValue};
                    });
                  },
                  fieldViewBuilder:
                      (
                        context,
                        textEditingController,
                        focusNode,
                        onFieldSubmitted,
                      ) {
                        return TextField(
                          controller: textEditingController,
                          focusNode: focusNode,
                          onEditingComplete: onFieldSubmitted,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: Builder(
                              builder: (context) {
                                return GestureDetector(
                                  onTap: () {
                                    showPopover(
                                      context: context,
                                      bodyBuilder: (context) => Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          InputChip(
                                            label: const Text("System"),
                                            selected:
                                                _selectedOption == 'system',
                                            onSelected: (bool selected) {
                                              _selectedOption = selected
                                                  ? 'system'
                                                  : null;

                                              _filterUserNames();
                                              setState(() {});
                                              Navigator.of(context).pop();
                                            },
                                            selectedColor:
                                                ColorManager.primaryColor,
                                          ),
                                          InputChip(
                                            label: const Text("Personal"),
                                            selected:
                                                _selectedOption == 'personal',
                                            onSelected: (bool selected) {
                                              _selectedOption = selected
                                                  ? 'personal'
                                                  : null;
                                              _filterUserNames();
                                              setState(() {});
                                              Navigator.of(context).pop();
                                            },
                                            selectedColor:
                                                ColorManager.primaryColor,
                                          ),
                                          InputChip(
                                            label: const Text("Business"),
                                            selected:
                                                _selectedOption == 'business',
                                            onSelected: (bool selected) {
                                              _selectedOption = selected
                                                  ? 'business'
                                                  : null;
                                              _filterUserNames();
                                              setState(() {});
                                              Navigator.of(context).pop();
                                            },
                                            selectedColor:
                                                ColorManager.primaryColor,
                                          ),
                                        ],
                                      ),
                                      onPop: () => print('Popover was popped!'),
                                      direction: PopoverDirection.bottom,
                                      width: 400,
                                      height: 60,
                                      arrowHeight: 15,
                                      arrowWidth: 30,
                                    );
                                  },
                                  child: const Icon(
                                    IconlyLight.filter2,
                                    size: 20,
                                  ),
                                );
                              },
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            hintText: "Search for users",
                            hintStyle: const TextStyle(color: Colors.grey),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 20.0,
                            ),
                            border: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.white,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.white,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                          ),
                        );
                      },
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
                  text: widget.isEdit ? " Update " : " Add ",
                  onPressed: () async {
                    print("This is selectedUser $selectedUser");
                    await widget.linkFunction(selectedUser);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class SimpleBtn1 extends StatelessWidget {
  final String text;
  final Function() onPressed;
  final bool invertedColors;
  const SimpleBtn1({
    required this.text,
    required this.onPressed,
    this.invertedColors = false,
    super.key,
  });
  final primaryColor = ColorManager.primaryColor;
  final accentColor = const Color(0xffffffff);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        alignment: Alignment.center,
        side: WidgetStateProperty.all(
          BorderSide(width: 1, color: primaryColor),
        ),
        padding: WidgetStateProperty.all(
          const EdgeInsets.only(right: 25, left: 25, top: 0, bottom: 0),
        ),
        backgroundColor: WidgetStateProperty.all(
          invertedColors ? accentColor : primaryColor,
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: invertedColors ? primaryColor : accentColor,
          fontSize: 16,
        ),
      ),
    );
  }
}
