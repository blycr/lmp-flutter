import 'package:flutter/material.dart';
import '../services/files_service.dart';
import '../models/file_item.dart';
import '../widgets/state_widgets.dart';
import '../widgets/item_tile.dart';
import '../widgets/pagination.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});
  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final _svc = FilesService();
  List<FileItem> _items = const [];
  bool _loading = false;
  String? _error;
  int _page = 1;
  int _total = 0;
  final int _size = 20;
  String _q = '';
  String? _type;
  final String _sort = 'name';
  final String _order = 'asc';

  Future<void> _doSearch() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final p = await _svc.search(q: _q, type: _type, sort: _sort, order: _order, page: _page, pageSize: _size);
      setState(() {
        _items = p.items;
        _total = p.total;
      });
    } catch (_) {
      setState(() {
        _error = '搜索失败';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('搜索')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: '关键字'),
                  onChanged: (v) => _q = v,
                  onSubmitted: (_) {
                    _page = 1;
                    _doSearch();
                  },
                ),
              ),
              const SizedBox(width: 8),
              DropdownButton<String>(
                value: _type,
                hint: const Text('类型'),
                items: const [
                  DropdownMenuItem(value: 'file', child: Text('文件')),
                  DropdownMenuItem(value: 'dir', child: Text('目录')),
                ],
                onChanged: (v) {
                  setState(() => _type = v);
                },
              ),
              IconButton(onPressed: _doSearch, icon: const Icon(Icons.play_arrow)),
            ]),
            const SizedBox(height: 8),
            Expanded(
              child: _loading
                  ? const LoadingView()
                  : _error != null
                      ? ErrorView(message: _error!, onRetry: _doSearch)
                      : ListView.builder(
                          itemCount: _items.length,
                          itemBuilder: (c, i) {
                            final it = _items[i];
                            return ItemTile(
                              item: it,
                              onTap: () {
                                if (it.type == 'dir') {
                                  Navigator.pushNamed(context, '/browse', arguments: it.path);
                                } else {
                                  Navigator.pushNamed(context, '/detail', arguments: it.path);
                                }
                              },
                            );
                          },
                        ),
            ),
            Pagination(
              page: _page,
              total: _total,
              pageSize: _size,
              onPage: (p) {
                _page = p;
                _doSearch();
              },
            ),
          ],
        ),
      ),
    );
  }
}

