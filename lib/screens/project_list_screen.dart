import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/project_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_button.dart';
import 'routes.dart';

class ProjectListScreen extends StatelessWidget {
  const ProjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthService>().currentUser;
    if (user == null) {
      // Not logged in
      return Scaffold(
        appBar: AppBar(title: const Text('Projects', style: TextStyle(fontWeight: FontWeight.w900))),
        body: const Center(child: Text('Please log in to see your projects.')),
      );
    }

    final stream = context.read<FirestoreService>().userProjectsStream(user.uid);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: stream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final docs = snapshot.data!.docs;
                  if (docs.isEmpty) {
                    return const Center(child: Text('No projects yet. Create your first one!'));
                  }

                  return ListView.separated(
                    itemCount: docs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final d = docs[i];
                      final data = d.data();
                      final productName = (data['productName'] ?? 'Project').toString();
                      final category = (data['category'] ?? '').toString();
                      final channel = (data['salesChannel'] ?? '').toString();
                      final subtitle = [category, channel].where((e) => e.isNotEmpty).join(' • ');

                      return _ProjectTile(
                        title: '$productName Project',
                        subtitle: subtitle,
                        onTap: () {
                          // Load into local model and go dashboard
                          context.read<ProjectModel>().projectId = d.id;
                          context.read<ProjectModel>().updateBasics(
                                productName: productName,
                                category: category.isEmpty ? 'General' : category,
                                salesChannel: channel.isEmpty ? 'Marketplace' : channel,
                                budget: (data['budget'] is num) ? (data['budget'] as num).toDouble() : 0.0,
                              );
                          Navigator.pushReplacementNamed(context, Routes.dashboard);
                        },
                      );
                    },
                  );
                },
              ),
            ),
            GradientButton(
              label: 'Create New Project',
              onPressed: () => Navigator.pushNamed(context, Routes.createProject),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProjectTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProjectTile({required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(LucideIcons.folderOpen, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, size: 18, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
