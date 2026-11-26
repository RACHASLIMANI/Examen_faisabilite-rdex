// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'engineer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Engineer _$EngineerFromJson(Map<String, dynamic> json) => $checkedCreate(
      '_Engineer',
      json,
      ($checkedConvert) {
        final val = _Engineer(
          matricule: $checkedConvert('matricule', (v) => v as String),
          fullName: $checkedConvert('fullName', (v) => v as String),
          structure: $checkedConvert('structure', (v) => v as String),
          role: $checkedConvert('role', (v) => v as String),
          structureCode: $checkedConvert('structureCode', (v) => v as String?),
          direction: $checkedConvert('direction', (v) => v as String?),
          offline: $checkedConvert('offline', (v) => v as bool? ?? false),
        );
        return val;
      },
    );

Map<String, dynamic> _$EngineerToJson(_Engineer instance) => <String, dynamic>{
      'matricule': instance.matricule,
      'fullName': instance.fullName,
      'structure': instance.structure,
      'role': instance.role,
      'structureCode': instance.structureCode,
      'direction': instance.direction,
      'offline': instance.offline,
    };
