import 'item.dart';

enum BoxSize {
  small(3, 3, '小'),
  medium(4, 4, '中'),
  large(5, 5, '大');

  const BoxSize(this.rows, this.cols, this.displayName);

  final int rows;
  final int cols;
  final String displayName;

  int get maxItems => rows * cols;
}

class ClosetBox {
  final String id;
  final String name;
  final BoxSize size;
  final List<ClosetItem> items;
  final DateTime createdAt;
  final String? description;
  final String? themeColor;

  const ClosetBox({
    required this.id,
    required this.name,
    required this.size,
    required this.items,
    required this.createdAt,
    this.description,
    this.themeColor,
  });

  // ボックス内の空きスロット数を取得
  int get availableSlots => size.maxItems - items.length;

  // ボックスが満杯かどうか
  bool get isFull => availableSlots <= 0;

  // ボックスが空かどうか
  bool get isEmpty => items.isEmpty;

  // アイテムを追加（空きスロットがある場合のみ）
  ClosetBox addItem(ClosetItem item) {
    if (isFull) return this;

    // 最初の空きスロットに配置
    final position = _findFirstEmptySlot();
    if (position == null) return this;

    final itemWithPosition = item.copyWith(
      row: position['row'],
      col: position['col'],
    );

    final updatedItems = List<ClosetItem>.from(items)..add(itemWithPosition);
    return copyWith(items: updatedItems);
  }

  // 最初の空きスロットを見つける
  Map<String, int>? _findFirstEmptySlot() {
    for (int row = 0; row < size.rows; row++) {
      for (int col = 0; col < size.cols; col++) {
        final isOccupied = items.any(
          (item) => item.row == row && item.col == col,
        );
        if (!isOccupied) {
          return {'row': row, 'col': col};
        }
      }
    }
    return null;
  }

  // アイテムを削除
  ClosetBox removeItem(String itemId) {
    final updatedItems = items.where((item) => item.id != itemId).toList();
    return copyWith(items: updatedItems);
  }

  // アイテムを指定位置に移動
  ClosetBox moveItemToPosition(String itemId, int targetRow, int targetCol) {
    if (targetRow < 0 ||
        targetRow >= size.rows ||
        targetCol < 0 ||
        targetCol >= size.cols) {
      return this;
    }

    final updatedItems =
        items.map((item) {
          if (item.id == itemId) {
            return item.copyWith(row: targetRow, col: targetCol);
          }
          return item;
        }).toList();

    return copyWith(items: updatedItems);
  }

  // 2つのアイテムの位置を入れ替え
  ClosetBox swapItems(String itemId1, String itemId2) {
    final item1 = items.firstWhere((item) => item.id == itemId1);
    final item2 = items.firstWhere((item) => item.id == itemId2);

    final updatedItems =
        items.map((item) {
          if (item.id == itemId1) {
            return item.copyWith(row: item2.row, col: item2.col);
          } else if (item.id == itemId2) {
            return item.copyWith(row: item1.row, col: item1.col);
          }
          return item;
        }).toList();

    return copyWith(items: updatedItems);
  }

  // 指定位置のアイテムを取得
  ClosetItem? getItemAt(int row, int col) {
    try {
      return items.firstWhere((item) => item.row == row && item.col == col);
    } catch (e) {
      return null;
    }
  }

  // 指定位置が空かどうか
  bool isPositionEmpty(int row, int col) {
    return getItemAt(row, col) == null;
  }

  // JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'size': size.name,
      'items': items.map((item) => item.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'description': description,
      'themeColor': themeColor,
    };
  }

  factory ClosetBox.fromJson(Map<String, dynamic> json) {
    return ClosetBox(
      id: json['id'] as String,
      name: json['name'] as String,
      size: BoxSize.values.firstWhere(
        (size) => size.name == json['size'],
        orElse: () => BoxSize.medium,
      ),
      items:
          (json['items'] as List<dynamic>)
              .map(
                (itemJson) =>
                    ClosetItem.fromJson(itemJson as Map<String, dynamic>),
              )
              .toList(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      description: json['description'] as String?,
      themeColor: json['themeColor'] as String?,
    );
  }

  ClosetBox copyWith({
    String? id,
    String? name,
    BoxSize? size,
    List<ClosetItem>? items,
    DateTime? createdAt,
    String? description,
    String? themeColor,
  }) {
    return ClosetBox(
      id: id ?? this.id,
      name: name ?? this.name,
      size: size ?? this.size,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      description: description ?? this.description,
      themeColor: themeColor ?? this.themeColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClosetBox && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'ClosetBox(id: $id, name: $name, size: ${size.displayName}, items: ${items.length}/${size.maxItems})';
  }
}
