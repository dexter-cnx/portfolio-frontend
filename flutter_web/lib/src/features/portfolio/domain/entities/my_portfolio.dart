import 'profile.dart';
import 'experience.dart';
import 'project.dart';

class MyPortfolio {
  final Profile profile;
  final List<Experience> experiences;
  final List<Project> projects;

  const MyPortfolio({
    required this.profile,
    required this.experiences,
    required this.projects,
  });

  MyPortfolio copyWith({
    Profile? profile,
    List<Experience>? experiences,
    List<Project>? projects,
  }) {
    return MyPortfolio(
      profile: profile ?? this.profile,
      experiences: experiences ?? this.experiences,
      projects: projects ?? this.projects,
    );
  }
}
