import 'package:my_new_app/data/datasources/naari_seed_data.dart';
import 'package:my_new_app/data/models/ai_model_option.dart';
import 'package:my_new_app/data/models/project_model.dart';
import 'package:my_new_app/data/models/stage_info_model.dart';

class ProjectRepository {
  const new();

  List<ProjectModel> getSavedProjects() => NaariSeedData.savedProjects;

  List<StageInfoModel> getStages() => NaariSeedData.stages;

  List<AiModelOption> getAiModels() => NaariSeedData.aiModels;

  String generateLyrics(String theme, String mood) =>
      NaariSeedData.generateLyrics(theme, mood);
}
