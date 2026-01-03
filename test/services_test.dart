import 'package:flutter_test/flutter_test.dart';
import 'package:lmp_flutter/services/files_service.dart';
import 'package:lmp_flutter/models/paged.dart';
import 'package:lmp_flutter/models/file_item.dart';

void main() {
  test('Search params build', () {
    final svc = FilesService();
    // This is a smoke test on method existence; actual HTTP is not executed here.
    expect(svc.search(q: 'a', type: 'file', page: 2, pageSize: 10), isA<Future<Paged<FileItem>>>());
  });
}

