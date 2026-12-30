import 'package:flutter/foundation.dart';
import 'package:sehat_sahulat/core/enums/app_language.dart';
import 'package:sehat_sahulat/features/guidance/domain/entities/guidance_result_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/entities/hospital_entity.dart';
import 'package:sehat_sahulat/features/guidance/domain/usecases/get_guidance_result_usecase.dart';
import 'package:sehat_sahulat/features/guidance/domain/usecases/get_hospitals_usecase.dart';

class GuidanceProvider extends ChangeNotifier {
  GuidanceProvider(this._getHospitals, this._getGuidanceResult);

  final GetHospitalsUseCase _getHospitals;
  final GetGuidanceResultUseCase _getGuidanceResult;

  AppLanguage _language = AppLanguage.english;
  List<HospitalEntity> _hospitals = const [];
  GuidanceResultEntity? _result;
  String _symptomText = '';
  String _selectedDistrict = 'Lower Dir';
  String _selectedHospital = 'Auto-detect from slip';
  String _directoryFilter = 'All';
  bool _isRecording = false;
  bool _isLoading = false;
  String? _errorMessage;

  AppLanguage get language => _language;
  List<HospitalEntity> get hospitals => _hospitals;
  GuidanceResultEntity? get result => _result;
  String get symptomText => _symptomText;
  String get selectedDistrict => _selectedDistrict;
  String get selectedHospital => _selectedHospital;
  String get directoryFilter => _directoryFilter;
  bool get isRecording => _isRecording;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<HospitalEntity> get filteredHospitals => _hospitals
      .where(
        (hospital) =>
            _directoryFilter == 'All' || hospital.shortName == _directoryFilter,
      )
      .toList(growable: false);

  Future<void> loadHospitals() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _hospitals = await _getHospitals();
    } catch (error) {
      _errorMessage = 'Unable to load the sample hospital list: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadInitialResult() async {
    try {
      _result = await _getGuidanceResult('');
      notifyListeners();
    } catch (error) {
      _errorMessage = 'Unable to load the sample route: $error';
      notifyListeners();
    }
  }

  void setLanguage(AppLanguage language) {
    _language = language;
    notifyListeners();
  }

  void setSymptomText(String value) {
    _symptomText = value;
    notifyListeners();
  }

  void setDistrict(String value) {
    _selectedDistrict = value;
    notifyListeners();
  }

  void setHospital(String value) {
    _selectedHospital = value;
    notifyListeners();
  }

  void setDirectoryFilter(String value) {
    _directoryFilter = value;
    notifyListeners();
  }

  Future<GuidanceStatus> checkSymptoms() async {
    _result = await _getGuidanceResult(_symptomText);
    notifyListeners();
    return _result!.status;
  }

  Future<GuidanceStatus> selectSample(String sample) async {
    switch (sample) {
      case 'A':
        _symptomText = 'Refer to chest clinic, cough for 3 weeks';
        _result = await _getGuidanceResult(_symptomText);
      case 'B':
        _symptomText = 'سینے میں شدید درد اور سانس میں دشواری';
        _result = await _getGuidanceResult(_symptomText);
      case 'C':
        _symptomText = 'Unreadable referral slip';
        _result = const GuidanceResultEntity(
          status: GuidanceStatus.needsReview,
          hospitalName: 'Lady Reading Hospital (LRH)',
          hospitalLocation: 'Soekarno Chowk, Peshawar',
          department: 'Select a department with the help desk',
          departmentUrdu: 'مدد کے ڈیسک سے شعبہ منتخب کریں',
          departmentPashto: 'د مرستې له څانګې سره څانګه وټاکئ',
          ward: 'Help desk review',
          opdDays: 'Confirm at reception',
          entryGate: 'Gate 2',
          confidence: 42,
          visitDate: 'Confirm at reception',
          opdTime: 'Confirm at reception',
        );
      default:
        _symptomText = '';
        _result = null;
    }
    notifyListeners();
    return _result?.status ?? GuidanceStatus.recommended;
  }

  void toggleRecording() {
    _isRecording = !_isRecording;
    if (!_isRecording) {
      _symptomText = 'Cough and mild breathlessness for 3 weeks';
    }
    notifyListeners();
  }
}
