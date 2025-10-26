import 'package:flutter/material.dart';
import '../models/box.dart';
import '../models/item.dart';

class ClosetProvider extends ChangeNotifier {
  List<ClosetBox> _boxes = [];
  ClosetBox? _currentBox;

  List<ClosetBox> get boxes => List.unmodifiable(_boxes);
  ClosetBox? get currentBox => _currentBox;

  // デモ用のサンプルデータを初期化
  void initializeDemoData() {
    _boxes = _createDemoBoxes();
    _currentBox = _boxes.isNotEmpty ? _boxes.first : null;
    notifyListeners();
  }

  List<ClosetBox> _createDemoBoxes() {
    final now = DateTime.now();

    // サンプルアイテムを作成（assetsの画像を使用）
    final sampleItems = [
      ClosetItem(
        id: '1',
        name: 'デニムジャケット',
        imagePath: 'assets/photos/zz-32270_122-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_1iwqyd1iwqyd1iwq.png',
        category: 'アウター',
        createdAt: now.subtract(const Duration(days: 1)),
        description: 'お気に入りのデニムジャケット',
        row: 0,
        col: 0,
      ),
      ClosetItem(
        id: '2',
        name: '白いブラウス',
        imagePath: 'assets/photos/zz-32502_050-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_1n528m1n528m1n52.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 2)),
        description: '清潔感のある白いブラウス',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '3',
        name: '黒いスカート',
        imagePath: 'assets/photos/zz-32275_094-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_2f5txr2f5txr2f5t.png',
        category: 'ボトムス',
        createdAt: now.subtract(const Duration(days: 3)),
        description: 'エレガントな黒いスカート',
        row: 0,
        col: 2,
      ),
      ClosetItem(
        id: '4',
        name: 'カラフルなドレス',
        imagePath: 'assets/photos/zz-31404_094-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_3lncqk3lncqk3lnc.png',
        category: 'ワンピース',
        createdAt: now.subtract(const Duration(days: 4)),
        description: '華やかなカラフルドレス',
        row: 1,
        col: 0,
      ),
      ClosetItem(
        id: '5',
        name: 'コート',
        imagePath: 'assets/photos/zz-32377_651-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_3uk15k3uk15k3uk1.png',
        category: 'アウター',
        createdAt: now.subtract(const Duration(days: 5)),
        description: '暖かいコート',
        row: 0,
        col: 0,
      ),
      ClosetItem(
        id: '6',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-31959_126-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_4uwojw4uwojw4uwo.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '7',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-30870_671-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_8eiy7b8eiy7b8eiy.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '8',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-31364_094-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_87xdnj87xdnj87xd.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '9',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-30745_130-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_cw4ivdcw4ivdcw4i.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '10',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-32451_424-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_gwdct8gwdct8gwdc.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '11',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-31511_011-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_hptvh7hptvh7hptv.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '12',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-32435_090-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_inew70inew70inew.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '13',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-32547_272-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_ozsmeozsmeozsmeo.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '14',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-32270_122-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_t2405xt2405xt240.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '15',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-32425_030-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_w9ikn1w9ikn1w9ik.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
      ClosetItem(
        id: '16',
        name: 'カジュアルシャツ',
        imagePath: 'assets/photos/zz-30063_030-1.avif',
        iconPath: 'assets/icons/Gemini_Generated_Image_wan4vuwan4vuwan4.png',
        category: 'トップス',
        createdAt: now.subtract(const Duration(days: 6)),
        description: 'リラックスできるカジュアルシャツ',
        row: 0,
        col: 1,
      ),
    ];

    // サンプルボックスを作成
    return [
      ClosetBox(
        id: 'box1',
        name: '春のコーデ',
        size: BoxSize.medium,
        items: sampleItems.take(16).toList(),
        createdAt: now.subtract(const Duration(days: 7)),
        description: '春らしいコーディネート用',
        themeColor: '0xFFE8F5E8',
      ),
      ClosetBox(
        id: 'box2',
        name: '夏の装い',
        size: BoxSize.small,
        items: sampleItems.skip(4).take(2).toList(),
        createdAt: now.subtract(const Duration(days: 6)),
        description: '夏の爽やかな装い',
        themeColor: '0xFFE3F2FD',
      ),
    ];
  }

  // 現在のボックスを設定
  void setCurrentBox(String boxId) {
    _currentBox = _boxes.firstWhere(
      (box) => box.id == boxId,
      orElse:
          () =>
              _boxes.isNotEmpty
                  ? _boxes.first
                  : throw Exception('Box not found'),
    );
    notifyListeners();
  }

  // ボックスを追加
  void addBox(ClosetBox box) {
    _boxes.add(box);
    if (_currentBox == null) {
      _currentBox = box;
    }
    notifyListeners();
  }

  // ボックスを削除
  void removeBox(String boxId) {
    _boxes.removeWhere((box) => box.id == boxId);
    if (_currentBox?.id == boxId) {
      _currentBox = _boxes.isNotEmpty ? _boxes.first : null;
    }
    notifyListeners();
  }

  // 現在のボックスにアイテムを追加
  void addItemToCurrentBox(ClosetItem item) {
    if (_currentBox == null) return;

    final boxIndex = _boxes.indexWhere((box) => box.id == _currentBox!.id);
    if (boxIndex == -1) return;

    _boxes[boxIndex] = _boxes[boxIndex].addItem(item);
    _currentBox = _boxes[boxIndex];
    notifyListeners();
  }

  // 現在のボックスからアイテムを削除
  void removeItemFromCurrentBox(String itemId) {
    if (_currentBox == null) return;

    final boxIndex = _boxes.indexWhere((box) => box.id == _currentBox!.id);
    if (boxIndex == -1) return;

    _boxes[boxIndex] = _boxes[boxIndex].removeItem(itemId);
    _currentBox = _boxes[boxIndex];
    notifyListeners();
  }

  // アイテムを指定位置に移動
  void moveItemToPosition(String itemId, int targetRow, int targetCol) {
    if (_currentBox == null) return;

    final boxIndex = _boxes.indexWhere((box) => box.id == _currentBox!.id);
    if (boxIndex == -1) return;

    _boxes[boxIndex] = _boxes[boxIndex].moveItemToPosition(
      itemId,
      targetRow,
      targetCol,
    );
    _currentBox = _boxes[boxIndex];
    notifyListeners();
  }

  // 2つのアイテムの位置を入れ替え
  void swapItems(String itemId1, String itemId2) {
    if (_currentBox == null) return;

    final boxIndex = _boxes.indexWhere((box) => box.id == _currentBox!.id);
    if (boxIndex == -1) return;

    _boxes[boxIndex] = _boxes[boxIndex].swapItems(itemId1, itemId2);
    _currentBox = _boxes[boxIndex];
    notifyListeners();
  }

  // ボックスを更新
  void updateBox(ClosetBox updatedBox) {
    final boxIndex = _boxes.indexWhere((box) => box.id == updatedBox.id);
    if (boxIndex == -1) return;

    _boxes[boxIndex] = updatedBox;
    if (_currentBox?.id == updatedBox.id) {
      _currentBox = updatedBox;
    }
    notifyListeners();
  }
}
