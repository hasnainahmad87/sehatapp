import 'package:sehat_sahulat/features/guidance/domain/entities/guidance_result_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/repositories/guidance_repository.dart';

class GetGuidanceResultUseCase {
  const GetGuidanceResultUseCase(this._repository);

  final GuidanceRepository _repository;

  Future<GuidanceResultEntity> call(String symptomText) async {
    final normalized = symptomText.toLowerCase();
    const redFlags = [
      'chest pain',
      "can't breathe",
      'cant breathe',
      'unconscious',
      'seizure',
      'stroke',
      'heavy bleeding',
      'fainting',
      'سینے میں',
      'فالج',
      'دورہ',
      'په سینه',
    ];

    if (redFlags.any(normalized.contains)) {
      return const GuidanceResultEntity(
        status: GuidanceStatus.emergency,
        hospitalName: '',
        hospitalLocation: '',
        department: '',
        departmentUrdu: '',
        departmentPashto: '',
        ward: '',
        opdDays: '',
        entryGate: '',
        confidence: 0,
        visitDate: '',
        opdTime: '',
      );
    }

    return _repository.getSampleResult();
  }
}
