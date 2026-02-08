import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

import 'media_controller.dart';

class MediaGrid extends StatelessWidget {
  final MediaController controller;
  final Function(List<AssetEntity>) onDone;

  const MediaGrid({super.key, required this.controller, required this.onDone});

  String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final secs = twoDigits(duration.inSeconds.remainder(60));

    if (duration.inHours > 0) {
      return '$hours:$minutes:$secs';
    } else {
      return '$minutes:$secs'; // Instagram style
    }
  }


  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: controller.media.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 1,
        mainAxisSpacing: 1,
      ),
      itemBuilder: (context, index) {
        final asset = controller.media[index];
        final selectedIndex =
        controller.selected.indexOf(asset);

        return GestureDetector(
          onTap: () {
            controller.toggleSelect(asset);

            if (!controller.multiSelect) {
              onDone(controller.selected);
            }
          },
          child: Stack(
            children: [
              Positioned.fill(
                child: AssetEntityImage(
                  asset,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }

                    final expected = loadingProgress.expectedTotalBytes;
                    final loaded = loadingProgress.cumulativeBytesLoaded;

                    return Center(
                      child: CircularProgressIndicator.adaptive(
                        value: expected != null ? (loaded / expected) : null,
                      ),
                    );
                  },
                ),
              ),
              if (controller.multiSelect && selectedIndex != -1)
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.blue,
                    child: Text(
                      '${selectedIndex + 1}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              if (asset.type == AssetType.video)
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    margin: .all(5),
                    padding: .symmetric(horizontal: 5),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8)
                    ),
                    child: Row(
                      mainAxisSize: .min,
                      spacing: 5,
                      children: [
                        Icon(Icons.videocam, color: Colors.white,),
                        Text(_formatDuration(asset.duration), style: TextStyle(color: Colors.white),)
                      ],
                    ),
                  ),
                )
            ],
          ),
        );
      },
    );
  }
}
