import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class ProfilePic extends ConsumerStatefulWidget {
  const ProfilePic({
    super.key,
    required this.editFunction,
    required this.image,
    this.showEdit = false,
  });
  final VoidCallback editFunction;
  final String image;
  final bool showEdit;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfilePicState();
}

class _ProfilePicState extends ConsumerState<ProfilePic> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.topCenter,
        children: <Widget>[
          Align(
            alignment: Alignment.topCenter,
            child: Stack(
              children: [
                if (widget.image.isNotEmpty)
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: Border.all(
                        color: ColorManager.vanillaPrimary,
                        width: 3,
                      ),
                    ),
                    child: ClipRect(
                      child: Image.network(
                        widget.image,
                        width: 140,
                        height: 240,
                        fit: BoxFit.fitHeight,
                      ),
                    ),
                  ),
                if (widget.image.isEmpty)
                  Container(
                    width: 100,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: Border.all(color: Colors.grey, width: 2),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 50,
                      color: Colors.grey,
                    ),
                  ),
                if (widget.showEdit)
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: InkWell(
                      onTap: widget.editFunction,
                      child: const CircleAvatar(
                        backgroundColor: ColorManager.vanillaPrimary,
                        radius: 12,
                        child: Icon(Icons.edit, size: 16, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
