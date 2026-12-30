import 'package:sehat_sahulat/features/guidance/domain/entities/guidance_result_entity.dart';

class GuidanceResultModel {
  const GuidanceResultModel({
    required this.hospitalName,
    required this.hospitalLocation,
    required this.department,
    required this.departmentUrdu,
    required this.departmentPashto,
    required this.ward,
    required this.opdDays,
    required this.entryGate,
    required this.confidence,
    required this.visitDate,
    required this.opdTime,
  });

  final String hospitalName;
  final String hospitalLocation;
  final String department;
  final String departmentUrdu;
  final String departmentPashto;
  final String ward;
  final String opdDays;
  final String entryGate;
  final int confidence;
  final String visitDate;
  final String opdTime;

  factory GuidanceResultModel.fromJson(Map<String, dynamic> json) =>
      GuidanceResultModel(
        hospitalName: json['hospital_name'] as String,
        hospitalLocation: json['hospital_location'] as String,
        department: json['department'] as String,
        departmentUrdu: json['department_urdu'] as String,
        departmentPashto: json['department_pashto'] as String,
        ward: json['ward'] as String,
        opdDays: json['opd_days'] as String,
        entryGate: json['entry_gate'] as String,
        confidence: json['confidence'] as int,
        visitDate: json['visit_date'] as String,
        opdTime: json['opd_time'] as String,
      );

  Map<String, dynamic> toJson() => {
    'hospital_name': hospitalName,
    'hospital_location': hospitalLocation,
    'department': department,
    'department_urdu': departmentUrdu,
    'department_pashto': departmentPashto,
    'ward': ward,
    'opd_days': opdDays,
    'entry_gate': entryGate,
    'confidence': confidence,
    'visit_date': visitDate,
    'opd_time': opdTime,
  };

  GuidanceResultEntity toEntity() => GuidanceResultEntity(
    status: confidence < 60
        ? GuidanceStatus.needsReview
        : GuidanceStatus.recommended,
    hospitalName: hospitalName,
    hospitalLocation: hospitalLocation,
    department: department,
    departmentUrdu: departmentUrdu,
    departmentPashto: departmentPashto,
    ward: ward,
    opdDays: opdDays,
    entryGate: entryGate,
    confidence: confidence,
    visitDate: visitDate,
    opdTime: opdTime,
  );
}
