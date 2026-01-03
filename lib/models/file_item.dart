class FileItem {
  final String name;
  final String path;
  final int size;
  final String type; // "file" | "dir"
  final DateTime modTime;
  final String parent;

  const FileItem({
    required this.name,
    required this.path,
    required this.size,
    required this.type,
    required this.modTime,
    required this.parent,
  });

  factory FileItem.fromJson(Map<String, dynamic> j) {
    return FileItem(
      name: j['name'] ?? '',
      path: j['path'] ?? '',
      size: (j['size'] ?? 0) as int,
      type: j['type'] ?? '',
      modTime: _parseTime(j['mod_time']),
      parent: j['parent'] ?? '',
    );
  }

  static DateTime _parseTime(dynamic v) {
    if (v == null) return DateTime.fromMillisecondsSinceEpoch(0).toUtc();
    if (v is String) {
      try {
        return DateTime.parse(v).toUtc();
      } catch (_) {}
    }
    return DateTime.fromMillisecondsSinceEpoch(0).toUtc();
  }
}

