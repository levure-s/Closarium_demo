import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/closet_provider.dart';
import '../models/box.dart';
import '../models/item.dart';
import '../widgets/item_card.dart';
import '../widgets/box_header.dart';

class ClosetScreen extends StatelessWidget {
  const ClosetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F0), // 淡いクリーム色
      appBar: AppBar(
        title: const Text(
          'Closarium',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF4A3F35), // 濃い茶色
            fontSize: 20,
          ),
        ),
        backgroundColor: const Color(0xFFF0EAD6), // 暖かみのあるベージュ
        elevation: 0,
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.9),
                  Colors.white.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.settings, color: Color(0xFF4A3F35)),
              onPressed: () {
                // 設定画面への遷移（後で実装）
              },
            ),
          ),
        ],
      ),
      body: Consumer<ClosetProvider>(
        builder: (context, closetProvider, child) {
          if (closetProvider.currentBox == null) {
            return const Center(
              child: Text(
                'ボックスがありません',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          final currentBox = closetProvider.currentBox!;

          return Column(
            children: [
              // ボックスヘッダー
              BoxHeader(box: currentBox),

              // ボックス一覧タブ
              _buildBoxTabs(context, closetProvider),

              // メインのクローゼットグリッド
              Expanded(
                child: _buildClosetGrid(context, closetProvider, currentBox),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBoxTabs(BuildContext context, ClosetProvider closetProvider) {
    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: closetProvider.boxes.length,
        itemBuilder: (context, index) {
          final box = closetProvider.boxes[index];
          final isSelected = closetProvider.currentBox?.id == box.id;

          return GestureDetector(
            onTap: () => closetProvider.setCurrentBox(box.id),
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF4A3F35) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color:
                      isSelected
                          ? const Color(0xFF4A3F35)
                          : Colors.grey.shade300,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    box.name,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${box.items.length}/${box.size.maxItems}',
                    style: TextStyle(
                      color: isSelected ? Colors.white70 : Colors.grey.shade600,
                      fontSize: 10,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildClosetGrid(
    BuildContext context,
    ClosetProvider closetProvider,
    ClosetBox box,
  ) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFF0EAD6), // 暖かみのあるベージュ
            const Color(0xFFE8DCC0), // 少し濃いベージュ
          ],
        ),
        borderRadius: BorderRadius.circular(20), // より丸い角
        boxShadow: [
          // 外側のシャドウ（立体感）
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
          // 内側のハイライト
          BoxShadow(
            color: Colors.white.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: _PuzzleGridView(
          box: box,
          onItemMoved: (itemId, targetRow, targetCol) {
            closetProvider.moveItemToPosition(itemId, targetRow, targetCol);
          },
          onItemsSwapped: (itemId1, itemId2) {
            closetProvider.swapItems(itemId1, itemId2);
          },
          onItemTap: (item) => _showItemDetail(context, item),
          onItemDelete:
              (itemId) => closetProvider.removeItemFromCurrentBox(itemId),
        ),
      ),
    );
  }

  void _showItemDetail(BuildContext context, ClosetItem item) {
    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // アイテム画像
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      item.imagePath,
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 200,
                          height: 200,
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.image_not_supported,
                            size: 50,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // アイテム情報
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),

                  Text(
                    item.category,
                    style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  ),
                  if (item.description != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      item.description!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 20),

                  // 閉じるボタン
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A3F35), // 濃い茶色
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      shadowColor: Colors.black.withOpacity(0.2),
                    ),
                    child: const Text(
                      '閉じる',
                      style: TextStyle(
                        fontFamily: 'sans-serif',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }
}

class _PuzzleGridView extends StatefulWidget {
  final ClosetBox box;
  final Function(String itemId, int targetRow, int targetCol) onItemMoved;
  final Function(String itemId1, String itemId2) onItemsSwapped;
  final Function(ClosetItem item) onItemTap;
  final Function(String itemId) onItemDelete;

  const _PuzzleGridView({
    required this.box,
    required this.onItemMoved,
    required this.onItemsSwapped,
    required this.onItemTap,
    required this.onItemDelete,
  });

  @override
  State<_PuzzleGridView> createState() => _PuzzleGridViewState();
}

class _PuzzleGridViewState extends State<_PuzzleGridView> {
  int? _targetIndex;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: widget.box.size.cols,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemCount: widget.box.size.rows * widget.box.size.cols,
      itemBuilder: (context, index) {
        final row = index ~/ widget.box.size.cols;
        final col = index % widget.box.size.cols;
        final item = widget.box.getItemAt(row, col);

        return _buildItemSlot(
          item: item,
          row: row,
          col: col,
          isEmpty: item == null,
        );
      },
    );
  }

  Widget _buildItemSlot({
    required ClosetItem? item,
    required int row,
    required int col,
    required bool isEmpty,
  }) {
    final isTarget = _targetIndex == row * widget.box.size.cols + col;

    return DragTarget<ClosetItem>(
      onWillAccept: (data) {
        if (data == null) return false;
        setState(() {
          _targetIndex = row * widget.box.size.cols + col;
        });
        return true;
      },
      onAccept: (data) {
        if (isEmpty) {
          // 空きスロットに移動
          widget.onItemMoved(data.id, row, col);
        } else if (item != null) {
          // 既存のアイテムと入れ替え
          widget.onItemsSwapped(data.id, item.id);
        }

        setState(() {
          _targetIndex = null;
        });
      },
      onLeave: (data) {
        setState(() {
          _targetIndex = null;
        });
      },
      builder: (context, candidateData, rejectedData) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16), // より丸い角
            border: Border.all(
              color:
                  isTarget ? const Color(0xFF4A3F35) : const Color(0xFFE8DCC0),
              width: isTarget ? 3 : 1,
              style: isEmpty ? BorderStyle.solid : BorderStyle.solid,
            ),
            color:
                isTarget
                    ? const Color(0xFF4A3F35).withOpacity(0.1)
                    : Colors.transparent,
          ),
          child: isEmpty ? _buildEmptySlot() : _buildItemCard(item!, row, col),
        );
      },
    );
  }

  Widget _buildEmptySlot() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFF0EAD6).withOpacity(0.5),
            const Color(0xFFE8DCC0).withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE8DCC0),
          width: 2,
          style: BorderStyle.solid,
        ),
      ),
      child: const Center(
        child: Icon(
          Icons.add,
          color: Color(0xFF707070), // 暗めのグレー
          size: 32,
        ),
      ),
    );
  }

  Widget _buildItemCard(ClosetItem item, int row, int col) {
    return Draggable<ClosetItem>(
      data: item,
      onDragStarted: () {
        // ドラッグ開始時の処理（必要に応じて追加）
      },
      onDragEnd: (details) {
        setState(() {
          _targetIndex = null;
        });
      },
      feedback: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.9),
                    Colors.white.withOpacity(0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(
                item.iconPath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade300,
                    child: const Center(
                      child: Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                        size: 30,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
      childWhenDragging: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFFE8DCC0).withOpacity(0.5),
              const Color(0xFFD4C4A8).withOpacity(0.3),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE8DCC0),
            style: BorderStyle.solid,
            width: 2,
          ),
        ),
        child: const Center(
          child: Icon(Icons.drag_indicator, color: Color(0xFF707070), size: 32),
        ),
      ),
      child: ItemCard(
        item: item,
        onTap: () => widget.onItemTap(item),
        onDelete: () => widget.onItemDelete(item.id),
      ),
    );
  }
}
