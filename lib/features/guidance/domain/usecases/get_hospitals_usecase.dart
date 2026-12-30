import 'package:sehat_sahulat/features/guidance/domain/entities/hospital_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/repositories/guidance_repository.dart';

class GetHospitalsUseCase {
  const GetHospitalsUseCase(this._repository);

  final GuidanceRepository _repository;

  Future<List<HospitalEntity>> call() => _repository.getHospitals();
}
