// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PageImpl _$$PageImplFromJson(Map<String, dynamic> json) => _$PageImpl(
      current: (json['current'] as num?)?.toInt(),
      optimizeCountSql: json['optimizeCountSql'] as bool?,
      orders: (json['orders'] as List<dynamic>?)
          ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList(),
      pages: (json['pages'] as num?)?.toInt(),
      records: (json['records'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList(),
      searchCount: json['searchCount'] as bool?,
      size: (json['size'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$PageImplToJson(_$PageImpl instance) =>
    <String, dynamic>{
      'current': instance.current,
      'optimizeCountSql': instance.optimizeCountSql,
      'orders': instance.orders,
      'pages': instance.pages,
      'records': instance.records,
      'searchCount': instance.searchCount,
      'size': instance.size,
      'total': instance.total,
    };

_$OrderImpl _$$OrderImplFromJson(Map<String, dynamic> json) => _$OrderImpl(
      asc: json['asc'] as bool?,
      column: json['column'] as String?,
    );

Map<String, dynamic> _$$OrderImplToJson(_$OrderImpl instance) =>
    <String, dynamic>{
      'asc': instance.asc,
      'column': instance.column,
    };
