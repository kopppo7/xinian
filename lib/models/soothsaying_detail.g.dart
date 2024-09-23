// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'soothsaying_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SoothsayingDetailImpl _$$SoothsayingDetailImplFromJson(
        Map<String, dynamic> json) =>
    _$SoothsayingDetailImpl(
      birthday: json['birthday'] as String?,
      eightCharacters: json['eight_characters'] as String?,
      fiveElements: json['five_elements'] as String?,
      gender: json['gender'] as String?,
      goli: json['goli'] as String?,
      lunarCalendar: json['lunar_calendar'] as String?,
      name: json['name'] as String?,
      riganlunming: json['riganlunming'] == null
          ? null
          : Riganlunming.fromJson(json['riganlunming'] as Map<String, dynamic>),
      riganrenge: json['riganrenge'] == null
          ? null
          : Riganrenge.fromJson(json['riganrenge'] as Map<String, dynamic>),
      wuxingliliang: json['wuxingliliang'] == null
          ? null
          : Wuxingliliang.fromJson(
              json['wuxingliliang'] as Map<String, dynamic>),
      zonghemingpan: json['zonghemingpan'] == null
          ? null
          : Zonghemingpan.fromJson(
              json['zonghemingpan'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SoothsayingDetailImplToJson(
        _$SoothsayingDetailImpl instance) =>
    <String, dynamic>{
      'birthday': instance.birthday,
      'eight_characters': instance.eightCharacters,
      'five_elements': instance.fiveElements,
      'gender': instance.gender,
      'goli': instance.goli,
      'lunar_calendar': instance.lunarCalendar,
      'name': instance.name,
      'riganlunming': instance.riganlunming,
      'riganrenge': instance.riganrenge,
      'wuxingliliang': instance.wuxingliliang,
      'zonghemingpan': instance.zonghemingpan,
    };

_$RiganlunmingImpl _$$RiganlunmingImplFromJson(Map<String, dynamic> json) =>
    _$RiganlunmingImpl(
      aiqingjiexi: json['aiqingjiexi'] as String,
      caiyunjiexi: json['caiyunjiexi'] as String,
      jiankangjiexi: json['jiankangjiexi'] as String,
      shiyejiexi: json['shiyejiexi'] as String,
      xinggejiexi: json['xinggejiexi'] as String,
    );

Map<String, dynamic> _$$RiganlunmingImplToJson(_$RiganlunmingImpl instance) =>
    <String, dynamic>{
      'aiqingjiexi': instance.aiqingjiexi,
      'caiyunjiexi': instance.caiyunjiexi,
      'jiankangjiexi': instance.jiankangjiexi,
      'shiyejiexi': instance.shiyejiexi,
      'xinggejiexi': instance.xinggejiexi,
    };

_$RiganrengeImpl _$$RiganrengeImplFromJson(Map<String, dynamic> json) =>
    _$RiganrengeImpl(
      ming: json['ming'] as String,
      mingjieguo: json['mingjieguo'] as String,
      riganfenxi: json['riganfenxi'] as String,
      riganrenge: json['riganrenge'] as String,
    );

Map<String, dynamic> _$$RiganrengeImplToJson(_$RiganrengeImpl instance) =>
    <String, dynamic>{
      'ming': instance.ming,
      'mingjieguo': instance.mingjieguo,
      'riganfenxi': instance.riganfenxi,
      'riganrenge': instance.riganrenge,
    };

_$WuxingliliangImpl _$$WuxingliliangImplFromJson(Map<String, dynamic> json) =>
    _$WuxingliliangImpl(
      jielun: json['jielun'] as String,
      rizhuwuxing: json['rizhuwuxing'] as String,
      shanyongshencankao: json['shanyongshencankao'] as String,
    );

Map<String, dynamic> _$$WuxingliliangImplToJson(_$WuxingliliangImpl instance) =>
    <String, dynamic>{
      'jielun': instance.jielun,
      'rizhuwuxing': instance.rizhuwuxing,
      'shanyongshencankao': instance.shanyongshencankao,
    };

_$ZonghemingpanImpl _$$ZonghemingpanImplFromJson(Map<String, dynamic> json) =>
    _$ZonghemingpanImpl(
      shengxiaogexing: json['shengxiaogexing'] as String,
      wuxingzhixing: json['wuxingzhixing'] as String,
      yicongshihangye: json['yicongshihangye'] as String,
      yuerishimingli: Yuerishimingli.fromJson(
          json['yuerishimingli'] as Map<String, dynamic>),
      yunshi: json['yunshi'] as String,
    );

Map<String, dynamic> _$$ZonghemingpanImplToJson(_$ZonghemingpanImpl instance) =>
    <String, dynamic>{
      'shengxiaogexing': instance.shengxiaogexing,
      'wuxingzhixing': instance.wuxingzhixing,
      'yicongshihangye': instance.yicongshihangye,
      'yuerishimingli': instance.yuerishimingli,
      'yunshi': instance.yunshi,
    };

_$YuerishimingliImpl _$$YuerishimingliImplFromJson(Map<String, dynamic> json) =>
    _$YuerishimingliImpl(
      ri: json['ri'] as String,
      shi: json['shi'] as String,
      yue: json['yue'] as String,
    );

Map<String, dynamic> _$$YuerishimingliImplToJson(
        _$YuerishimingliImpl instance) =>
    <String, dynamic>{
      'ri': instance.ri,
      'shi': instance.shi,
      'yue': instance.yue,
    };
