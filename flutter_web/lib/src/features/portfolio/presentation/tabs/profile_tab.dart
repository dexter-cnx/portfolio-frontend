import 'package:flutter/material.dart';

import '../../domain/entities/profile.dart';

class ProfileTab extends StatefulWidget {
  final Profile profile;
  final Future<void> Function(Profile) onSave;

  const ProfileTab({
    super.key,
    required this.profile,
    required this.onSave,
  });

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  late TextEditingController firstNameCtrl;
  late TextEditingController lastNameCtrl;
  late TextEditingController aboutCtrl;
  bool isFeatured = false;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    firstNameCtrl = TextEditingController(text: widget.profile.firstName);
    lastNameCtrl = TextEditingController(text: widget.profile.lastName);
    aboutCtrl = TextEditingController(text: widget.profile.about ?? '');
    isFeatured = widget.profile.isFeatured;
  }

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    aboutCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => loading = true);
    final updated = widget.profile.copyWith(
      firstName: firstNameCtrl.text.trim(),
      lastName: lastNameCtrl.text.trim(),
      about: aboutCtrl.text.trim(),
      isFeatured: isFeatured,
    );
    try {
      await widget.onSave(updated);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile saved')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: ListView(
        children: [
          Text('Basic Info', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: firstNameCtrl,
            decoration: const InputDecoration(labelText: 'First name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: lastNameCtrl,
            decoration: const InputDecoration(labelText: 'Last name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: aboutCtrl,
            maxLines: 4,
            decoration: const InputDecoration(labelText: 'About'),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Featured portfolio'),
            value: isFeatured,
            onChanged: (v) => setState(() => isFeatured = v),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: loading ? null : _save,
            icon: const Icon(Icons.save),
            label: Text(loading ? 'Saving...' : 'Save'),
          ),
        ],
      ),
    );
  }
}
