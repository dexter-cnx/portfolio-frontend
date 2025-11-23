import 'package:flutter/material.dart';

import '../../../../../injection_container.dart';
import '../../domain/entities/my_portfolio.dart';
import '../../domain/entities/profile.dart';
import '../../domain/entities/experience.dart';
import '../../domain/entities/project.dart';
import '../../domain/entities/project_part.dart';
import '../../domain/usecases/get_public_portfolio_detail.dart';

class PublicPortfolioDetailPage extends StatelessWidget {
  const PublicPortfolioDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final profileId = ModalRoute.of(context)?.settings.arguments as String?;
    if (profileId == null) {
      return const Scaffold(
        body: Center(child: Text('Missing profile id')),
      );
    }

    final usecase = sl<GetPublicPortfolioDetail>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Portfolio Detail'),
      ),
      body: FutureBuilder<MyPortfolio>(
        future: usecase(profileId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }
          final data = snapshot.data;
          if (data == null) {
            return const Center(child: Text('No data'));
          }

          final profile = data.profile;
          final experiences = data.experiences;
          final projects = data.projects;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildProfileHeader(profile),
                const SizedBox(height: 24),
                _buildSectionTitle('Experiences'),
                const SizedBox(height: 8),
                if (experiences.isEmpty)
                  const Text('No experiences yet.')
                else
                  Column(
                    children: experiences
                        .map((e) => _ExperienceTile(exp: e))
                        .toList(),
                  ),
                const SizedBox(height: 24),
                _buildSectionTitle('Projects'),
                const SizedBox(height: 8),
                if (projects.isEmpty)
                  const Text('No projects yet.')
                else
                  Column(
                    children:
                    projects.map((p) => _ProjectTile(project: p)).toList(),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildProfileHeader(Profile profile) {
    final fullName = '${profile.firstName} ${profile.lastName}'.trim();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 32,
          backgroundImage: profile.avatarUrl != null &&
              profile.avatarUrl!.isNotEmpty
              ? NetworkImage(profile.avatarUrl!)
              : null,
          child: (profile.avatarUrl == null || profile.avatarUrl!.isEmpty)
              ? Text(
            fullName.isNotEmpty ? fullName[0].toUpperCase() : '?',
            style: const TextStyle(fontSize: 24),
          )
              : null,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName.isEmpty ? 'Unnamed' : fullName,
                style:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              if (profile.about != null && profile.about!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  profile.about!,
                  style: const TextStyle(fontSize: 14),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }
}

class _ExperienceTile extends StatelessWidget {
  final Experience exp;

  const _ExperienceTile({required this.exp});

  String _formatDate(DateTime? d) {
    if (d == null) return '';
    // ตัดให้เหลือ yyyy-MM-dd ถ้าอยากเปลี่ยน format ก็แก้ตรงนี้ได้
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final start = _formatDate(exp.startDate);
    final end = _formatDate(exp.endDate);

    final periodParts = <String>[];
    if (start.isNotEmpty) periodParts.add(start);
    if (end.isNotEmpty) periodParts.add(end);

    final period = periodParts.join(' - ');

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(
          exp.position,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exp.company),
            if (period.isNotEmpty) Text(period),
            if (exp.description != null && exp.description!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(exp.description!),
              ),
          ],
        ),
      ),
    );
  }
}


class _ProjectTile extends StatelessWidget {
  final Project project;

  const _ProjectTile({required this.project});

  @override
  Widget build(BuildContext context) {
    final parts = project.parts;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ExpansionTile(
        title: Text(
          project.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: project.subtitle != null && project.subtitle!.isNotEmpty
            ? Text(project.subtitle!)
            : null,
        children: [
          if (parts.isEmpty)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('No details'),
            )
          else
            Column(
              children: parts
                  .map(
                    (part) => ListTile(
                  title: Text(part.title ?? 'Untitled'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (part.content != null &&
                          part.content!.isNotEmpty)
                        Text(part.content!),
                      if (part.linkUrl != null &&
                          part.linkUrl!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            part.linkUrl!,
                            style: const TextStyle(
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              )
                  .toList(),
            ),
        ],
      ),
    );
  }
}
