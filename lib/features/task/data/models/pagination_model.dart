import '../../domain/entities/pagination_entity.dart';

class PaginationModel extends PaginationEntity {
  const PaginationModel({
    required super.limit,
    required super.page,
    required super.total,
    required super.totalPage,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      limit: json['limit'] ?? 0,
      page: json['page'] ?? 1,
      total: json['total'] ?? 0,
      totalPage: json['total_page'] ?? 1,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'limit': limit,
      'page': page,
      'total': total,
      'total_page': totalPage,
    };
  }
}
