import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';

class MediaController extends ChangeNotifier {
  MediaController({
    required this.multiSelect,
    this.maxSelection,
    required this.context,
  });
  final bool multiSelect;
  final int? maxSelection;
  final BuildContext context;

  List<AssetEntity> media = [];
  List<AssetEntity> selected = [];

  int _page = 0;
  final int _pageSize = 60;
  AssetPathEntity? album;

  Future<void> loadAlbum() async {
    final permission = await PhotoManager.requestPermissionExtend();
    debugPrint('Permission: $permission');
    if (!permission.hasAccess) {
      debugPrint('❌ Permission not granted');
      return;
    }

    final albums = await PhotoManager.getAssetPathList(
      type: RequestType.common,
      hasAll: true,
      onlyAll: true,
    );

    debugPrint('Albums found: ${albums.length}');

    if (albums.isEmpty) {
      debugPrint('❌ No albums found');
      return;
    }

    album = albums.first;

    _page = 0;
    media.clear();

    await loadMore();
  }


  Future<void> loadMore() async {
    if (album == null) return;

    final newMedia = await album!.getAssetListPaged(
      page: _page,
      size: _pageSize,
    );

    debugPrint('Loaded assets: ${newMedia.length}');

    media.addAll(newMedia);
    _page++;
    notifyListeners();
  }


  void toggleSelect(AssetEntity asset) {
    if (!multiSelect) {
      selected
        ..clear()
        ..add(asset);
      notifyListeners();
      return;
    }

    if (selected.contains(asset)) {
      selected.remove(asset);
      notifyListeners();
      return;
    }

    if (maxSelection != null && selected.length >= maxSelection!) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Max limit reached: $maxSelection", style: TextStyle(color: Colors.white)), behavior: SnackBarBehavior.floating, margin: EdgeInsets.all(20)));
      return;
    }

    selected.add(asset);
    notifyListeners();
  }
}
