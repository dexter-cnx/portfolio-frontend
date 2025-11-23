import '../../domain/entities/my_portfolio.dart';
import '../../domain/entities/experience.dart';
import '../../domain/entities/project.dart';
import '../../domain/entities/profile.dart';
import 'experience_model.dart';
import 'profile_model.dart';
import 'project_model.dart';

class MyPortfolioModel extends MyPortfolio {
  const MyPortfolioModel({
    required super.profile,
    required super.experiences,
    required super.projects,
  });

  factory MyPortfolioModel.fromJson(Map<String, dynamic> json) {
    return MyPortfolioModel(
      profile: ProfileModel.fromJson(json['profile']),
      experiences: (json['experiences'] as List<dynamic>)
          .map((e) => ExperienceModel.fromJson(e))
          .toList(),
      projects: (json['projects'] as List<dynamic>)
          .map((e) => ProjectModel.fromJson(e))
          .toList(),
    );
  }
}
