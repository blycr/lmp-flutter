import 'package:flutter_test/flutter_test.dart';
import 'package:lmp_flutter/models/file_item.dart';

void main() {
  test('FileItem fromJson', () {
    final it = FileItem.fromJson({
      'name': 'a.txt',
      'path': '/a/a.txt',
      'size': 10,
      'type': 'file',
      'mod_time': '2024-01-01T00:00:00Z',
      'parent': '/a',
    });
    expect(it.name, 'a.txt');
    expect(it.type, 'file');
    expect(it.size, 10);
    expect(it.parent, '/a');
  });
}

