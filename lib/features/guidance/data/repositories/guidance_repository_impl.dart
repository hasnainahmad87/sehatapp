import 'package:sehat_sahulat/features/guidance/data/datasources/demo_guidance_datasource.dart';
import 'package:sehat_sahulat/features/guidance/domain/entities/guidance_result_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/entities/hospital_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/repositories/guidance_repository.dart';

class GuidanceRepositoryImpl implements GuidanceRepository {
  const GuidanceRepositoryImpl(this._dataSource);

  final DemoGuidanceDataSource _dataSource;

  @override
  Future<List<HospitalEntity>> getHospitals() async {
    final models = await _dataSource.getHospitals();
    return models.map((model) => model.toEntity()).toList(growable: false);
  }

  @override
  Future<GuidanceResultEntity> getSampleResult() async {
    final model = await _dataSource.getSampleResult();
    return model.toEntity();
  }
}
