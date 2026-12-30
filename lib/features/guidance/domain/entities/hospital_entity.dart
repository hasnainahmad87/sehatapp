class HospitalEntity {
  const HospitalEntity({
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
}
