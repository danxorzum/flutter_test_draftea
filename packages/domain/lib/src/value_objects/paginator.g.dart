// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginator.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Paginator _$PaginatorFromJson(Map<String, dynamic> json) => _Paginator(
  totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
  limit: (json['limit'] as num?)?.toInt() ?? 20,
  page: (json['page'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$PaginatorToJson(_Paginator instance) =>
    <String, dynamic>{
      'totalItems': instance.totalItems,
      'limit': instance.limit,
      'page': instance.page,
    };
