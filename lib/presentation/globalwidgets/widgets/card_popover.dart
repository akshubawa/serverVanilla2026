import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CardPopOver extends ConsumerStatefulWidget {
  const CardPopOver(
      {super.key,
      required this.onPressEdit,
      required this.onPressDelete,
      this.showEdit = true});
  final VoidCallback? onPressEdit;
  final VoidCallback? onPressDelete;
  final bool showEdit;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _CardPopOverState();
}

class _CardPopOverState extends ConsumerState<CardPopOver> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if(widget.showEdit == true)
        GestureDetector(
          onTap: widget.onPressEdit,
          child: const SizedBox(
            height: 50,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Edit"),
                  Icon(
                    IconlyLight.edit,
                  ),
                ],
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: widget.onPressDelete,
          child: const SizedBox(
            height: 50,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "delete",
                    style: TextStyle(color: Colors.redAccent),
                  ),
                  Icon(
                    IconlyLight.delete,
                    color: Colors.redAccent,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
