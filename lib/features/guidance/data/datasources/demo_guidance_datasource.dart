import 'package:sehat_sahulat/features/guidance/data/models/guidance_result_model.dart';
import 'package:sehat_sahulat/features/guidance/data/models/hospital_model.dart';

abstract interface class DemoGuidanceDataSource {
  Future<List<HospitalModel>> getHospitals();

  Future<GuidanceResultModel> getSampleResult();
}

class DemoGuidanceDataSourceImpl implements DemoGuidanceDataSource {
  @override
  Future<List<HospitalModel>> getHospitals() async => const [
    HospitalModel(
      id: 'lrh',
      name: 'Lady Reading Hospital',
      shortName: 'LRH',
      location: 'Soekarno Chowk, Peshawar',
      departments: ['Cardiology', 'Pulmonology', 'Medicine', 'ENT'],
      opdHours: '08:00–13:00',
      verified: true,
      lastVerified: '15 Nov 2026 (sample)',
    ),
    HospitalModel(
      id: 'kth',
      name: 'Khyber Teaching Hospital',
      shortName: 'KTH',
      location: 'University Road, Peshawar',
      departments: ['Cardiology', 'Chest', 'Medicine', 'Eye'],
      opdHours: '08:30–13:30',
      verified: true,
      lastVerified: '15 Nov 2026 (sample)',
    ),
    HospitalModel(
      id: 'hmc',
      name: 'Hayatabad Medical Complex',
      shortName: 'HMC',
      location: 'Phase 4, Hayatabad',
      departments: ['Cardiology', 'Chest', 'Medicine'],
      opdHours: '08:00–13:00',
      verified: false,
      lastVerified: 'Pending',
    ),
  ];

  @override
  Future<GuidanceResultModel> getSampleResult() async =>
      const GuidanceResultModel(
        hospitalName: 'Lady Reading Hospital (LRH)',
        hospitalLocation: 'Soekarno Chowk, Peshawar',
        department: 'Pulmonology / Chest',
        departmentUrdu: 'امراضِ سینہ',
        departmentPashto: 'د سینې ناروغۍ',
        ward: 'Chest OPD · Ground',
        opdDays: 'Mon, Wed, Fri',
        entryGate: 'Gate 2',
        confidence: 94,
        visitDate: 'Wed 2 Dec',
        opdTime: '08:00–13:00',
      );
}
