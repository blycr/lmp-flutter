import 'package:flutter/material.dart';
import '../models/file_item.dart';
import '../utils/formatters.dart';

class ItemTile extends StatelessWidget {
  final FileItem item;
  final VoidCallback? onTap;
  const ItemTile({super.key, required this.item, this.onTap});
  @override
  Widget build(BuildContext context) {
    final icon = item.type == 'dir' ? Icons.folder : Icons.insert_drive_file;
    return ListTile(
      leading: Icon(icon),
      title: Text(item.name),
      subtitle: Text('${item.type.toUpperCase()} • ${formatBytes(item.size)} • ${formatTime(item.modTime)}'),
      onTap: onTap,
      trailing: item.type == 'file' ? IconButton(onPressed: onTap, icon: const Icon(Icons.download)) : null,
    );
  }
}

