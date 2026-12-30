import 'package:sehat_sahulat/app/injection_container.dart';
import 'package:sehat_sahulat/features/guidance/presentation/providers/guidance_provider.dart';

class GuidanceDi {
  void init() {
    di.registerFactory(() => GuidanceProvider(di(), di()));
  }
}
