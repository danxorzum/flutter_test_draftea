import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginator.freezed.dart';
part 'paginator.g.dart';

/// {@template paginator}
/// Paginator value object.
///
/// Use for cursor-based pagination. When creating an initial paginator,
/// [totalItems] defaults to 0 and will be updated after the first API response.
/// {@endtemplate}
@freezed
sealed class Paginator with _$Paginator {
  /// {@macro paginator}
  const factory Paginator({
    /// Total number of items. Defaults to 0 for initial requests.
    @Default(0) int totalItems,

    /// Number of items per page.
    @Default(20) int limit,

    /// Current page (1-indexed).
    @Default(1) int page,
  }) = _Paginator;

  /// Creates a [Paginator] from a JSON object.
  factory Paginator.fromJson(Map<String, dynamic> json) =>
      _$PaginatorFromJson(json);
}

/// Paginator extensions.
extension PaginatorExt on Paginator {
  /// Total number of pages.
  int get totalPages {
    if (totalItems == 0) return 1;
    return (totalItems / limit).ceil();
  }

  /// Offset of the current page.
  int get offset => (page - 1) * limit;

  /// Whether there is a next page.
  bool get hasNextPage => page < totalPages;

  /// Whether there is a previous page.
  bool get hasPreviousPage => page > 1;

  /// Get next paginator.
  Paginator get next => hasNextPage
      ? Paginator(
          page: page + 1,
          limit: limit,
          totalItems: totalItems,
        )
      : this;

  /// Get previous paginator.
  Paginator get previous => hasPreviousPage
      ? Paginator(
          page: page - 1,
          limit: limit,
          totalItems: totalItems,
        )
      : this;
}
