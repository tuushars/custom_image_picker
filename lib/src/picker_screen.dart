import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';

import 'media_controller.dart';
import 'media_grid.dart';

class CustomImagePicker extends StatefulWidget {
  final bool multiSelect;
  final int? maxSelection;
  final Function(List<AssetEntity>) onDone;

  const CustomImagePicker({
    super.key,
    required this.onDone,
    this.multiSelect = true,
    this.maxSelection,
  }) : assert(
  maxSelection == null || maxSelection > 0,
  'maxSelection must be > 0',
  );

  @override
  State<CustomImagePicker> createState() =>
      _CustomImagePickerState();
}

class _CustomImagePickerState extends State<CustomImagePicker> {
  late final MediaController controller;

  @override
  void initState() {
    super.initState();
    controller = MediaController(
      context: context,
      multiSelect: widget.multiSelect,
      maxSelection: widget.maxSelection,
    );
    controller.loadAlbum();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gallery"),
        actions: [
          TextButton(
            onPressed: () {
              widget.onDone(controller.selected);
              Navigator.pop(context);
            },
            child: const Text("Next"),
          )
        ],
      ),
      body: AnimatedBuilder(
        animation: controller,
        builder: (_, _) {
          return MediaGrid(
            controller: controller,
            onDone: (a) {
              widget.onDone(a);
              Navigator.pop(context);
            },
          );
        },
      ),
    );
  }
}
