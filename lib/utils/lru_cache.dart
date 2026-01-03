class LruCache<K, V> {
  final int maxSize;
  final _map = <K, _Entry<K, V>>{};
  _Entry<K, V>? _head;
  _Entry<K, V>? _tail;
  LruCache(this.maxSize);
  V? get(K key) {
    final e = _map[key];
    if (e == null) return null;
    _moveToHead(e);
    return e.value;
  }
  void set(K key, V value) {
    final e = _map[key];
    if (e != null) {
      e.value = value;
      _moveToHead(e);
      return;
    }
    final ne = _Entry(key, value);
    _map[key] = ne;
    _addToHead(ne);
    if (_map.length > maxSize) {
      _evictTail();
    }
  }
  void _addToHead(_Entry<K, V> e) {
    e.prev = null;
    e.next = _head;
    if (_head != null) _head!.prev = e;
    _head = e;
    _tail ??= e;
  }
  void _moveToHead(_Entry<K, V> e) {
    if (e == _head) return;
    if (e.prev != null) e.prev!.next = e.next;
    if (e.next != null) e.next!.prev = e.prev;
    if (_tail == e) _tail = e.prev;
    e.prev = null;
    e.next = _head;
    if (_head != null) _head!.prev = e;
    _head = e;
  }
  void _evictTail() {
    if (_tail == null) return;
    _map.remove(_tail!.key);
    if (_tail!.prev != null) {
      _tail = _tail!.prev;
      _tail!.next = null;
    } else {
      _head = null;
      _tail = null;
    }
  }
}

class _Entry<K, V> {
  final K key;
  V value;
  _Entry<K, V>? prev;
  _Entry<K, V>? next;
  _Entry(this.key, this.value);
}

