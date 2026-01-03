class Paged<T> {
  final List<T> items;
  final int page;
  final int total;
  const Paged({required this.items, required this.page, required this.total});
}

