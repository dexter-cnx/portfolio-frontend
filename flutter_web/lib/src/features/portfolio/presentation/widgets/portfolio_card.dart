import 'package:flutter/material.dart';
import '../../domain/entities/profile.dart';

class PortfolioCard extends StatelessWidget {
  final Profile profile;
  final VoidCallback? onTap;

  const PortfolioCard({
    super.key,
    required this.profile,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fullName = '${profile.firstName} ${profile.lastName}'.trim();

    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Text(
            fullName.isNotEmpty ? fullName[0].toUpperCase() : '?',
          ),
        ),
        title: Text(fullName.isEmpty ? 'Unnamed' : fullName),
        subtitle: profile.about != null && profile.about!.isNotEmpty
            ? Text(
          profile.about!,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        )
            : null,
      ),
    );
  }
}
