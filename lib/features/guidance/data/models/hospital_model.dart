import 'package:sehat_sahulat/features/guidance/domain/entities/hospital_entity.dart';

class HospitalModel {
  const HospitalModel({
    required this.id,
    required this.name,
    required this.shortName,
    required this.location,
    required this.departments,
    required this.opdHours,
    required this.verified,
    required this.lastVerified,
  });

  final String id;
  final String name;
  final String shortName;
  final String location;
  final List<String> departments;
  final String opdHours;
  final bool verified;
  final String lastVerified;

  factory HospitalModel.fromJson(Map<String, dynamic> json) => HospitalModel(
    id: json['id'] as String,
    name: json['name'] as String,
    shortName: json['short_name'] as String,
    location: json['location'] as String,
    departments: (json['departments'] as List<dynamic>).cast<String>(),
    opdHours: json['opd_hours'] as String,
    verified: json['verified'] as bool,
    lastVerified: json['last_verified'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'short_name': shortName,
    'location': location,
    'departments': departments,
    'opd_hours': opdHours,
    'verified': verified,
    'last_verified': lastVerified,
  };

  HospitalEntity toEntity() => HospitalEntity(
    id: id,
    name: name,
    shortName: shortName,
    location: location,
    departments: departments,
    opdHours: opdHours,
    verified: verified,
    lastVerified: lastVerified,
  );
}
