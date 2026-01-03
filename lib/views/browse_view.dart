import 'package:flutter/material.dart';
import '../services/files_service.dart';
import '../models/file_item.dart';
import '../widgets/state_widgets.dart';
import '../widgets/item_tile.dart';
import '../widgets/pagination.dart';

class BrowseView extends StatefulWidget {
  final String? initialPath;
  const BrowseView({super.key, this.initialPath});
  @override
  State<BrowseView> createState() => _BrowseViewState();
}

class _BrowseViewState extends State<BrowseView> {
  final _svc = FilesService();
  String? _current;
  String? _parent;
  List<FileItem> _items = const [];
  bool _loading = true;
  String? _error;
  int _page = 1;
  int _total = 0;
  final int _size = 20;
  String _filter = '';
  final String _sort = 'name';
  final String _order = 'asc';

  Future<void> _load({String? path}) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final b = await _svc.browse(
        path: path ?? _current ?? widget.initialPath,
        filter: _filter,
        sort: _sort,
        order: _order,
        page: _page,
        pageSize: _size,
      );
      setState(() {
        _items = b.items;
        _total = b.total;
        _current = b.current.isNotEmpty ? b.current : null;
        _parent = b.parent.isNotEmpty ? b.parent : null;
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
    _load(path: widget.initialPath);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_current ?? '浏览'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/search'), icon: const Icon(Icons.search)),
        ],
      ),
      body: _loading
          ? const LoadingView()
          : _error != null
              ? ErrorView(message: _error!, onRetry: () => _load())
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(children: [
                        if (_parent != null)
                          FilledButton.icon(
                            onPressed: () => _load(path: _parent),
                            icon: const Icon(Icons.arrow_upward),
                            label: const Text('上一级'),
                          ),
                        const SizedBox(width: 8),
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
                                _page = 1;
                                _load(path: it.path);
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

