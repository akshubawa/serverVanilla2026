import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/toast.dart';

class RestoreAdminRouteDialog extends StatefulWidget {
  const RestoreAdminRouteDialog({super.key, required this.fetch});
  final Function({required int position}) fetch;

  @override
  State<RestoreAdminRouteDialog> createState() =>
      _RestoreAdminRouteDialogState();
}

class _RestoreAdminRouteDialogState extends State<RestoreAdminRouteDialog> {
  final TextEditingController _positionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Restore'),
      content: SizedBox(
        height: 100,
        child: Column(
          children: [
            TextField(
              controller: _positionController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: "Enter Position"),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Back'),
        ),
        TextButton(
          onPressed: () async {
            String position = _positionController.text.trim();

            if (position.isNotEmpty && int.tryParse(position) != null) {
              int parsedPosition = int.parse(position);
              await widget.fetch(position: parsedPosition);
              Navigator.of(context).pop();
            } else {
              CustomToast.failureToast(
                context,
                "Enter a position in number",
                "",
              );
            }
          },
          child: Text('Restore'),
        ),
      ],
    );
  }
}
