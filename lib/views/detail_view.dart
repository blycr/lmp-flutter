import 'package:flutter/material.dart';
import '../services/files_service.dart';
import '../models/file_item.dart';
import '../widgets/state_widgets.dart';
import '../utils/formatters.dart';

class DetailView extends StatefulWidget {
  final String path;
  const DetailView({super.key, required this.path});
  @override
  State<DetailView> createState() => _DetailViewState();
}

class _DetailViewState extends State<DetailView> {
  final _svc = FilesService();
  FileItem? _item;
  bool _loading = true;
  String? _error;

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final it = await _svc.meta(widget.path);
      setState(() {
        _item = it;
      });
    } catch (_) {
      setState(() {
        _error = '加载详情失败';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _download() async {
    try {
      await _svc.downloadBytes(widget.path);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('下载已开始')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('下载失败')));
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
      appBar: AppBar(title: const Text('详情')),
      body: _loading
          ? const LoadingView()
          : _error != null
              ? ErrorView(message: _error!, onRetry: _load)
              : _item == null
                  ? const EmptyView(message: '无数据')
                  : Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(_item!.name, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Text('类型：${_item!.type}'),
                        Text('大小：${formatBytes(_item!.size)}'),
                        Text('修改时间：${formatTime(_item!.modTime)}'),
                        Text('路径：${_item!.path}'),
                        const SizedBox(height: 16),
                        if (_item!.type == 'file') FilledButton.icon(onPressed: _download, icon: const Icon(Icons.download), label: const Text('下载')),
                      ]),
                    ),
    );
  }
}

