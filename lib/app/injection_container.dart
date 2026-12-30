import 'package:get_it/get_it.dart';
import 'package:sehat_sahulat/features/guidance/data/datasources/demo_guidance_datasource.dart';
import 'package:sehat_sahulat/features/guidance/data/repositories/guidance_repository_impl.dart';
import 'package:sehat_sahulat/features/guidance/domain/repositories/guidance_repository.dart';
import 'package:sehat_sahulat/features/guidance/domain/usecases/get_guidance_result_usecase.dart';
import 'package:sehat_sahulat/features/guidance/domain/usecases/get_hospitals_usecase.dart';
import 'package:sehat_sahulat/features/guidance/guidance_di.dart';

final di = GetIt.instance;

Future<void> initializeDependencies() async {
  di.registerLazySingleton<DemoGuidanceDataSource>(
    DemoGuidanceDataSourceImpl.new,
  );
  di.registerLazySingleton<GuidanceRepository>(
    () => GuidanceRepositoryImpl(di()),
  );
  di.registerLazySingleton(() => GetHospitalsUseCase(di()));
  di.registerLazySingleton(() => GetGuidanceResultUseCase(di()));
  GuidanceDi().init();
}
