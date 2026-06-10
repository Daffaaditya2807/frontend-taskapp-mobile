class PaginationEntity {
  const PaginationEntity({
    required this.limit,
    required this.page,
    required this.total,
    required this.totalPage,
  });

  final int limit;
  final int page;
  final int total;
  final int totalPage;

  bool get hasNextPage => page < totalPage;
}
