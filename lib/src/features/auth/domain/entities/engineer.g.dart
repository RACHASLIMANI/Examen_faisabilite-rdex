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
          direction: $checkedConvert('direction', (v) => v as String?),
        );
        return val;
      },
    );

Map<String, dynamic> _$EngineerToJson(_Engineer instance) => <String, dynamic>{
      'matricule': instance.matricule,
      'fullName': instance.fullName,
      'structure': instance.structure,
      'role': instance.role,
      'direction': instance.direction,
    };
