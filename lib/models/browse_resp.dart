import 'file_item.dart';

class BrowseResp {
  final List<FileItem> items;
  final int page;
  final int total;
  final String current;
  final String parent;
  const BrowseResp({
    required this.items,
    required this.page,
    required this.total,
    required this.current,
    required this.parent,
  });
}

