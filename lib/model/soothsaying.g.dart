// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soothsaying.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SoothsayingImpl _$$SoothsayingImplFromJson(Map<String, dynamic> json) =>
    _$SoothsayingImpl(
      name: json['name'] as String?,
      gender: json['gender'] as String?,
      birthday: json['birthday'] as String?,
      lunarCalendar: json['lunarCalendar'] as String?,
      eightCharacters: json['eightCharacters'] as String?,
      fiveElements: json['fiveElements'] as String?,
      wuxingliliang: json['wuxingliliang'] == null
          ? null
          : Wuxingliliang.fromJson(
              json['wuxingliliang'] as Map<String, dynamic>),
      riganrenge: json['riganrenge'] == null
          ? null
          : Riganrenge.fromJson(json['riganrenge'] as Map<String, dynamic>),
      riganlunming: json['riganlunming'] == null
          ? null
          : Riganlunming.fromJson(json['riganlunming'] as Map<String, dynamic>),
      zonghemingpan: json['zonghemingpan'] == null
          ? null
          : Zonghemingpan.fromJson(
              json['zonghemingpan'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SoothsayingImplToJson(_$SoothsayingImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'gender': instance.gender,
      'birthday': instance.birthday,
      'lunarCalendar': instance.lunarCalendar,
      'eightCharacters': instance.eightCharacters,
      'fiveElements': instance.fiveElements,
      'wuxingliliang': instance.wuxingliliang,
      'riganrenge': instance.riganrenge,
      'riganlunming': instance.riganlunming,
      'zonghemingpan': instance.zonghemingpan,
    };

_$RiganlunmingImpl _$$RiganlunmingImplFromJson(Map<String, dynamic> json) =>
    _$RiganlunmingImpl(
      xinggejiexi: json['xinggejiexi'] as String?,
      aiqingjiexi: json['aiqingjiexi'] as String?,
      shiyejiexi: json['shiyejiexi'] as String?,
      caiyunjiexi: json['caiyunjiexi'] as String?,
      jiankangjiexi: json['jiankangjiexi'] as String?,
    );

Map<String, dynamic> _$$RiganlunmingImplToJson(_$RiganlunmingImpl instance) =>
    <String, dynamic>{
      'xinggejiexi': instance.xinggejiexi,
      'aiqingjiexi': instance.aiqingjiexi,
      'shiyejiexi': instance.shiyejiexi,
      'caiyunjiexi': instance.caiyunjiexi,
      'jiankangjiexi': instance.jiankangjiexi,
    };

_$RiganrengeImpl _$$RiganrengeImplFromJson(Map<String, dynamic> json) =>
    _$RiganrengeImpl(
      riganfenxi: json['riganfenxi'] as String?,
      riganrenge: json['riganrenge'] as String?,
      ming: json['ming'] as String?,
      mingjieguo: json['mingjieguo'] as String?,
    );

Map<String, dynamic> _$$RiganrengeImplToJson(_$RiganrengeImpl instance) =>
    <String, dynamic>{
      'riganfenxi': instance.riganfenxi,
      'riganrenge': instance.riganrenge,
      'ming': instance.ming,
      'mingjieguo': instance.mingjieguo,
    };

_$WuxingliliangImpl _$$WuxingliliangImplFromJson(Map<String, dynamic> json) =>
    _$WuxingliliangImpl(
      rizhuwuxing: json['rizhuwuxing'] as String?,
      shanyongshencankao: json['shanyongshencankao'] as String?,
      jielun: json['jielun'] as String?,
    );

Map<String, dynamic> _$$WuxingliliangImplToJson(_$WuxingliliangImpl instance) =>
    <String, dynamic>{
      'rizhuwuxing': instance.rizhuwuxing,
      'shanyongshencankao': instance.shanyongshencankao,
      'jielun': instance.jielun,
    };

_$ZonghemingpanImpl _$$ZonghemingpanImplFromJson(Map<String, dynamic> json) =>
    _$ZonghemingpanImpl(
      wuxingzhixing: json['wuxingzhixing'] as String?,
      yicongshihangye: json['yicongshihangye'] as String?,
      yuerishimingli: json['yuerishimingli'] == null
          ? null
          : Yuerishimingli.fromJson(
              json['yuerishimingli'] as Map<String, dynamic>),
      shengxiaogexing: json['shengxiaogexing'] as String?,
      yunshi: json['yunshi'] as String?,
    );

Map<String, dynamic> _$$ZonghemingpanImplToJson(_$ZonghemingpanImpl instance) =>
    <String, dynamic>{
      'wuxingzhixing': instance.wuxingzhixing,
      'yicongshihangye': instance.yicongshihangye,
      'yuerishimingli': instance.yuerishimingli,
      'shengxiaogexing': instance.shengxiaogexing,
      'yunshi': instance.yunshi,
    };

_$YuerishimingliImpl _$$YuerishimingliImplFromJson(Map<String, dynamic> json) =>
    _$YuerishimingliImpl(
      yue: json['yue'] as String?,
      ri: json['ri'] as String?,
      shi: json['shi'] as String?,
    );

Map<String, dynamic> _$$YuerishimingliImplToJson(
        _$YuerishimingliImpl instance) =>
    <String, dynamic>{
      'yue': instance.yue,
      'ri': instance.ri,
      'shi': instance.shi,
    };
