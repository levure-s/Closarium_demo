class ClosetItem {
  final String id;
  final String name;
  final String imagePath; // 詳細表示用の写真
  final String iconPath; // アイテムカード用のアイコン
  final String category;
  final DateTime createdAt;
  final String? description;
  final int? row; // グリッド内の行位置
  final int? col; // グリッド内の列位置

  const ClosetItem({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.iconPath,
    required this.category,
    required this.createdAt,
    this.description,
    this.row,
    this.col,
  });

  // JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imagePath': imagePath,
      'iconPath': iconPath,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'description': description,
      'row': row,
      'col': col,
    };
  }

  factory ClosetItem.fromJson(Map<String, dynamic> json) {
    return ClosetItem(
      id: json['id'] as String,
      name: json['name'] as String,
      imagePath: json['imagePath'] as String,
      iconPath: json['iconPath'] as String,
      category: json['category'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      description: json['description'] as String?,
      row: json['row'] as int?,
      col: json['col'] as int?,
    );
  }

  ClosetItem copyWith({
    String? id,
    String? name,
    String? imagePath,
    String? iconPath,
    String? category,
    DateTime? createdAt,
    String? description,
    int? row,
    int? col,
  }) {
    return ClosetItem(
      id: id ?? this.id,
      name: name ?? this.name,
      imagePath: imagePath ?? this.imagePath,
      iconPath: iconPath ?? this.iconPath,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      description: description ?? this.description,
      row: row ?? this.row,
      col: col ?? this.col,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ClosetItem && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'ClosetItem(id: $id, name: $name, category: $category)';
  }
}
