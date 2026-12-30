enum GuidanceStatus { recommended, needsReview, emergency }

class GuidanceResultEntity {
  const GuidanceResultEntity({
    required this.status,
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

  final GuidanceStatus status;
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

  bool get requiresHumanReview => status == GuidanceStatus.needsReview;
  bool get isEmergency => status == GuidanceStatus.emergency;
}
