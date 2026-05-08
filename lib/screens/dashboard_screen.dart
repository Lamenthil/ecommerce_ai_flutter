import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/project_model.dart';
import '../theme/app_colors.dart';
import '../widgets/kpi_card.dart';
import 'routes.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final project = context.watch<ProjectModel>();

    return Scaffold(
      body: Column(
        children: [
          // Gradient header
          Container(
            decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pushNamed(context, Routes.projects),
                          icon: const Icon(LucideIcons.menu, color: Colors.white),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pushNamed(context, Routes.profile),
                          icon: const Icon(LucideIcons.user, color: Colors.white),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Hello, Kara 👋',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      project.projectName,
                      style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              children: [
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.25,
                  children: const [
                    KpiCard(
                      icon: LucideIcons.dollarSign,
                      value: r'$4,230',
                      label: 'Monthly Profit',
                      color: AppColors.success,
                    ),
                    KpiCard(
                      icon: LucideIcons.alertTriangle,
                      value: 'Medium',
                      label: 'Risk Score',
                      color: AppColors.warning,
                    ),
                    KpiCard(
                      icon: LucideIcons.trendingUp,
                      value: '120 units',
                      label: 'Break-even Point',
                      color: AppColors.info,
                    ),
                    KpiCard(
                      icon: LucideIcons.heart,
                      value: '85%',
                      label: 'Customer Satisfaction',
                      color: AppColors.accent,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _ActionButton(
                  icon: LucideIcons.barChart3,
                  title: 'Detailed Analysis',
                  description: 'View risks, operations & roadmap',
                  onTap: () => Navigator.pushNamed(context, Routes.analysis),
                ),
                const SizedBox(height: 12),
                _ActionButton(
                  icon: LucideIcons.lightbulb,
                  title: 'Scenario Simulation',
                  description: 'Compare lean, balanced & aggressive plans',
                  onTap: () => Navigator.pushNamed(context, Routes.scenarioSimulation),
                ),
                const SizedBox(height: 12),
                _ActionButton(
                  icon: LucideIcons.messageSquare,
                  title: 'Ask AI Advisor',
                  description: 'Get personalized business advice',
                  onTap: () => Navigator.pushNamed(context, Routes.aiChat),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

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
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
                  const SizedBox(height: 4),
                  Text(description, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            const Icon(LucideIcons.chevronRight, color: AppColors.textSecondary, size: 18),
          ],
        ),
      ),
    );
  }
}
