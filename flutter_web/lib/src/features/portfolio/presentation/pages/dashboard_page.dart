import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../injection_container.dart';
import '../controllers/dashboard_controller.dart';
import '../state/dashboard_state.dart';
import '../tabs/profile_tab.dart';
import '../tabs/experiences_tab.dart';
import '../tabs/projects_tab.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<DashboardController>(
      create: (_) => sl<DashboardController>()..load(),
      child: Consumer<DashboardController>(
        builder: (context, ctrl, _) {
          final state = ctrl.state;

          if (state.status == DashboardStatus.loading ||
              state.status == DashboardStatus.initial) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (state.status == DashboardStatus.error) {
            return Scaffold(
              appBar: AppBar(title: const Text('Dashboard')),
              body: Center(child: Text('Error: ${state.error}')),
            );
          }

          final data = state.data!;

          return DefaultTabController(
            length: 3,
            child: Scaffold(
              appBar: AppBar(
                title: const Text('My Portfolio Dashboard'),
                bottom: const TabBar(
                  tabs: [
                    Tab(text: 'Profile'),
                    Tab(text: 'Experiences'),
                    Tab(text: 'Projects'),
                  ],
                ),
              ),
              body: TabBarView(
                children: [
                  ProfileTab(
                    profile: data.profile,
                    onSave: ctrl.updateProfile,
                  ),
                  ExperiencesTab(
                    profileId: data.profile.id,
                    initialExperiences: data.experiences,
                  ),
                  ProjectsTab(
                    profileId: data.profile.id,
                    initialProjects: data.projects,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
