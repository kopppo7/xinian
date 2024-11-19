// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day_chinese_zodiac_luck.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DayChineseZodiacLuckImpl _$$DayChineseZodiacLuckImplFromJson(
        Map<String, dynamic> json) =>
    _$DayChineseZodiacLuckImpl(
      birthday: json['birthday'] as String?,
      content: json['content'] as String?,
      dataList: (json['dataList'] as List<dynamic>?)
          ?.map((e) => DataList.fromJson(e as Map<String, dynamic>))
          .toList(),
      gender: (json['gender'] as num?)?.toInt(),
      name: json['name'] as String?,
      shengxiao: json['shengxiao'] as String?,
    );

Map<String, dynamic> _$$DayChineseZodiacLuckImplToJson(
        _$DayChineseZodiacLuckImpl instance) =>
    <String, dynamic>{
      'birthday': instance.birthday,
      'content': instance.content,
      'dataList': instance.dataList,
      'gender': instance.gender,
      'name': instance.name,
      'shengxiao': instance.shengxiao,
    };

_$DataListImpl _$$DataListImplFromJson(Map<String, dynamic> json) =>
    _$DataListImpl(
      introduce: json['introduce'] as String?,
      title: json['title'] as String?,
    );

Map<String, dynamic> _$$DataListImplToJson(_$DataListImpl instance) =>
    <String, dynamic>{
      'introduce': instance.introduce,
      'title': instance.title,
    };
