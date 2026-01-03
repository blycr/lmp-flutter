import 'package:flutter/material.dart';
import '../services/files_service.dart';
import '../models/file_item.dart';
import '../widgets/state_widgets.dart';
import '../widgets/item_tile.dart';
import '../widgets/pagination.dart';

class TopListView extends StatefulWidget {
  const TopListView({super.key});
  @override
  State<TopListView> createState() => _TopListViewState();
}

class _TopListViewState extends State<TopListView> {
  final _svc = FilesService();
  List<FileItem> _items = const [];
  bool _loading = true;
  String? _error;
  int _page = 1;
  int _total = 0;
  final int _size = 20;
  String _filter = '';
  String _sort = 'name';
  String _order = 'asc';

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final p = await _svc.listTop(filter: _filter, sort: _sort, order: _order, page: _page, pageSize: _size);
      setState(() {
        _items = p.items;
        _total = p.total;
      });
    } catch (_) {
      setState(() {
        _error = '加载失败';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('共享目录顶层'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/search'), icon: const Icon(Icons.search)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/settings'), icon: const Icon(Icons.settings)),
        ],
      ),
      body: _loading
          ? const LoadingView()
          : _error != null
              ? ErrorView(message: _error!, onRetry: _load)
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(children: [
                        Expanded(
                          child: TextField(
                            decoration: const InputDecoration(prefixIcon: Icon(Icons.filter_alt), hintText: '过滤名称'),
                            onSubmitted: (v) {
                              _filter = v;
                              _page = 1;
                              _load();
                            },
                          ),
                        ),
                        PopupMenuButton<String>(
                          initialValue: _sort,
                          onSelected: (v) {
                            _sort = v;
                            _load();
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(value: 'name', child: Text('按名称')),
                            const PopupMenuItem(value: 'size', child: Text('按大小')),
                            const PopupMenuItem(value: 'time', child: Text('按时间')),
                            const PopupMenuItem(value: 'type', child: Text('按类型')),
                          ],
                          child: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Icon(Icons.sort),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _order = _order == 'asc' ? 'desc' : 'asc';
                            _load();
                          },
                          icon: Icon(_order == 'asc' ? Icons.arrow_downward : Icons.arrow_upward),
                        ),
                      ]),
                    ),
                    Expanded(
                      child: ListView.builder(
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
                        _load();
                      },
                    ),
                  ],
                ),
    );
  }
}

