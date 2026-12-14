import 'package:get/get.dart';
import 'package:my_new_app/core/services/naari_navigation_service.dart';
import 'package:my_new_app/data/repositories/auth_repository.dart';
import 'package:my_new_app/data/repositories/project_repository.dart';
import 'package:my_new_app/data/repositories/studio_producer_repository.dart';

/// GetX Initial Binding registering repositories and navigation services.
class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get
      ..put<NaariNavigationService>(NaariNavigationService(), permanent: true)
      ..lazyPut<AuthRepository>(() => const AuthRepository(), fenix: true)
      ..lazyPut<ProjectRepository>(() => const ProjectRepository(), fenix: true)
      ..lazyPut<ProducerChatRepository>(
        () => const ProducerChatRepository(),
        fenix: true,
      )
      ..lazyPut<StudioRepository>(() => const StudioRepository(), fenix: true);
  }
}
