import 'package:sehat_sahulat/features/guidance/domain/entities/guidance_result_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/entities/hospital_entity.dart';

abstract interface class GuidanceRepository {
  Future<List<HospitalEntity>> getHospitals();

  Future<GuidanceResultEntity> getSampleResult();
}
