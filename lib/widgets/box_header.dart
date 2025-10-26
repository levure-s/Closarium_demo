import 'package:flutter/material.dart';
import '../models/box.dart';

class BoxHeader extends StatelessWidget {
  final ClosetBox box;

  const BoxHeader({super.key, required this.box});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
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
      child: Row(
        children: [
          // 宝石箱アイコン
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.9),
                  Colors.white.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  blurRadius: 4,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: const Icon(
              Icons.inventory_2,
              color: Color(0xFF4A3F35), // 濃い茶色
              size: 32,
            ),
          ),

          const SizedBox(width: 16),

          // ボックス情報
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  box.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A3F35), // 濃い茶色
                    fontFamily: 'serif',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${box.size.displayName}サイズ (${box.items.length}/${box.size.maxItems})',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF707070), // 暗めのグレー
                    fontFamily: 'sans-serif',
                  ),
                ),
                if (box.description != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    box.description!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF707070),
                      fontFamily: 'sans-serif',
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),

          // 進捗インジケーター
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.9),
                  Colors.white.withOpacity(0.7),
                ],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
                BoxShadow(
                  color: Colors.white.withOpacity(0.5),
                  blurRadius: 4,
                  offset: const Offset(0, -1),
                ),
              ],
            ),
            child: Stack(
              children: [
                Center(
                  child: CircularProgressIndicator(
                    value: box.items.length / box.size.maxItems,
                    backgroundColor: const Color(0xFFE8DCC0),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF4A3F35), // 濃い茶色
                    ),
                    strokeWidth: 6,
                  ),
                ),
                Center(
                  child: Text(
                    '${box.items.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A3F35), // 濃い茶色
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
