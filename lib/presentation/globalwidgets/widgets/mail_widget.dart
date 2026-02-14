import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MailWidget extends ConsumerStatefulWidget {
  const MailWidget({
    super.key,
    required this.subject,
    required this.body,
    required this.timeStamp,
  });

  final String subject;
  final String body;
  final String timeStamp;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MailWidgetState();
}

class _MailWidgetState extends ConsumerState<MailWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 500,
      decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 0.5),
          borderRadius: const BorderRadius.all(Radius.circular(20))),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.start, children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Icon(
                      IconlyLight.paper,
                      size: 14,
                    ),
                  ),
                  Text(widget.subject),
                ],
              ),
              Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Icon(
                      IconlyLight.timeCircle,
                      size: 14,
                    ),
                  ),
                  Text(
                    widget.timeStamp,
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  )
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Icon(
                      IconlyLight.paper,
                      size: 14,
                    ),
                  ),
                  SizedBox(
                    width: 550,
                    child: Text(
                      widget.body,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      maxLines: 3,
                    ),
                  )
                ],
              ),
            ],
          ),
        ]),
      ),
    );
  }
}
