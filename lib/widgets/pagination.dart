import 'package:flutter/material.dart';

class Pagination extends StatelessWidget {
  final int page;
  final int total;
  final int pageSize;
  final ValueChanged<int> onPage;
  const Pagination({super.key, required this.page, required this.total, required this.pageSize, required this.onPage});
  @override
  Widget build(BuildContext context) {
    final int maxPage = (total / pageSize).ceil().clamp(1, 1 << 30);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: page > 1 ? () => onPage(page - 1) : null, icon: const Icon(Icons.chevron_left)),
        Text('$page / $maxPage'),
        IconButton(onPressed: page < maxPage ? () => onPage(page + 1) : null, icon: const Icon(Icons.chevron_right)),
      ],
    );
  }
}

