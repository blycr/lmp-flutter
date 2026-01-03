import 'package:dio/dio.dart';
import '../models/file_item.dart';
import '../models/paged.dart';
import '../models/browse_resp.dart';
import 'api_client.dart';

class FilesService {
  final Dio _dio = ApiClient().dio;

  Future<Paged<FileItem>> listTop({
    String? filter,
    String sort = 'name',
    String order = 'asc',
    int page = 1,
    int pageSize = 50,
  }) async {
    final Response<Map<String, dynamic>> resp = await _dio.get<Map<String, dynamic>>('/files', queryParameters: {
      if (filter != null && filter.isNotEmpty) 'filter': filter,
      'sort': sort,
      'order': order,
      'page': page,
      'page_size': pageSize,
    });
    final m = resp.data as Map<String, dynamic>;
    final items = (m['items'] as List? ?? []).map((e) => FileItem.fromJson(e)).toList();
    return Paged(items: items, page: (m['page'] ?? 1) as int, total: (m['total'] ?? items.length) as int);
  }

  Future<BrowseResp> browse({
    String? path,
    String? filter,
    String sort = 'name',
    String order = 'asc',
    int page = 1,
    int pageSize = 50,
  }) async {
    final Response<Map<String, dynamic>> resp = await _dio.get<Map<String, dynamic>>('/browse', queryParameters: {
      if (path != null && path.isNotEmpty) 'path': Uri.encodeComponent(path),
      if (filter != null && filter.isNotEmpty) 'filter': filter,
      'sort': sort,
      'order': order,
      'page': page,
      'page_size': pageSize,
    });
    final m = resp.data as Map<String, dynamic>;
    final items = (m['items'] as List? ?? []).map((e) => FileItem.fromJson(e)).toList();
    return BrowseResp(
      items: items,
      page: (m['page'] ?? 1) as int,
      total: (m['total'] ?? items.length) as int,
      current: m['current'] ?? '',
      parent: m['parent'] ?? '',
    );
  }

  Future<Paged<FileItem>> search({
    String? q,
    String? type,
    String sort = 'name',
    String order = 'asc',
    int? minSize,
    int? maxSize,
    DateTime? modifiedAfter,
    DateTime? modifiedBefore,
    int page = 1,
    int pageSize = 50,
  }) async {
    final params = <String, dynamic>{
      if (q != null && q.isNotEmpty) 'q': q,
      if (type != null && (type == 'file' || type == 'dir')) 'type': type,
      'sort': sort,
      'order': order,
      'page': page,
      'page_size': pageSize,
      if (minSize != null) 'min_size': minSize,
      if (maxSize != null) 'max_size': maxSize,
      if (modifiedAfter != null) 'modified_after': modifiedAfter.millisecondsSinceEpoch ~/ 1000,
      if (modifiedBefore != null) 'modified_before': modifiedBefore.millisecondsSinceEpoch ~/ 1000,
    };
    final Response<Map<String, dynamic>> resp = await _dio.get<Map<String, dynamic>>('/search', queryParameters: params);
    final m = resp.data as Map<String, dynamic>;
    final items = (m['items'] as List? ?? []).map((e) => FileItem.fromJson(e)).toList();
    return Paged(items: items, page: (m['page'] ?? 1) as int, total: (m['total'] ?? items.length) as int);
  }

  Future<FileItem> meta(String path) async {
    final Response<Map<String, dynamic>> resp =
        await _dio.get<Map<String, dynamic>>('/meta', queryParameters: {'path': Uri.encodeComponent(path)});
    return FileItem.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<Response<List<int>>> downloadBytes(String path, {String? range}) async {
    final resp = await _dio.get<List<int>>(
      '/download',
      queryParameters: {'path': Uri.encodeComponent(path)},
      options: Options(responseType: ResponseType.bytes, headers: {if (range != null) 'Range': range}),
    );
    return resp;
  }
}

