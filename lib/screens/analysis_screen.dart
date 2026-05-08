import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../theme/app_colors.dart';
import '../widgets/risk_card.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Analysis', style: TextStyle(fontWeight: FontWeight.w900)),
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorColor: AppColors.primary,
            tabs: [
              Tab(text: 'Risks'),
              Tab(text: 'Satisfaction'),
              Tab(text: 'Operations'),
              Tab(text: 'Roadmap'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _RisksTab(),
            _SatisfactionTab(),
            _OperationsTab(),
            _RoadmapTab(),
          ],
        ),
      ),
    );
  }
}

class _RisksTab extends StatelessWidget {
  const _RisksTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        RiskCard(
          title: 'High competition in category',
          severity: 'Medium',
          description: 'Many sellers offer similar skincare bundles. Differentiation is key.',
          solutions: [
            'Create a strong brand story and visuals',
            'Bundle with a unique value add (free sample / guide)',
            'Focus on niche keywords and targeted ads',
          ],
        ),
        SizedBox(height: 12),
        RiskCard(
          title: 'Returns due to skin sensitivity',
          severity: 'High',
          description: 'Customers may return products if they experience irritation or dislike scent/texture.',
          solutions: [
            'Provide clear ingredient list and allergy warnings',
            'Add usage guidance and patch-test recommendation',
            'Offer a sample-size option to reduce friction',
          ],
        ),
        SizedBox(height: 12),
        RiskCard(
          title: 'Logistics delays impacting reviews',
          severity: 'Medium',
          description: 'Late deliveries can reduce ratings and increase support load.',
          solutions: [
            'Choose a reliable shipping partner with SLA',
            'Set realistic delivery expectations on product page',
            'Automate tracking and proactive updates',
          ],
        ),
      ],
    );
  }
}

class _SatisfactionTab extends StatelessWidget {
  const _SatisfactionTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoCard(
          icon: LucideIcons.package,
          title: 'Packaging experience',
          description: 'Use premium-looking packaging and include a thank-you card to boost perceived value.',
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: LucideIcons.truck,
          title: 'Delivery expectations',
          description: 'Set clear delivery time and provide tracking updates to reduce anxiety.',
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: LucideIcons.headphones,
          title: 'Customer support',
          description: 'Reply within 6 hours, and use friendly templates for common questions.',
        ),
      ],
    );
  }
}

class _OperationsTab extends StatelessWidget {
  const _OperationsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _InfoCard(
          icon: LucideIcons.factory,
          title: 'Suppliers',
          description: 'Validate supplier reliability with sample orders and consistent lead times.',
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: LucideIcons.badgeCheck,
          title: 'Quality control',
          description: 'Create a checklist for packaging, labeling, and batch tracking.',
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: LucideIcons.clipboardList,
          title: 'Operational checklist',
          description: 'Product photos, listing copy, return policy, support templates, and shipping SLA.',
        ),
      ],
    );
  }
}

class _RoadmapTab extends StatelessWidget {
  const _RoadmapTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        _WeekCard(
          week: 'Week 1',
          tasks: [
            'Validate product idea and competitors',
            'Finalize supplier & sample order',
            'Prepare brand assets (logo, palette)',
          ],
        ),
        SizedBox(height: 12),
        _WeekCard(
          week: 'Week 2',
          tasks: [
            'Create product listing copy and photos',
            'Define return policy and FAQ templates',
            'Set packaging and unboxing experience',
          ],
        ),
        SizedBox(height: 12),
        _WeekCard(
          week: 'Week 3',
          tasks: [
            'Launch with a small ad budget',
            'Track conversion and feedback',
            'Iterate on pricing and creatives',
          ],
        ),
        SizedBox(height: 12),
        _WeekCard(
          week: 'Week 4',
          tasks: [
            'Scale best-performing ads',
            'Improve support speed and automation',
            'Plan second bundle / upsell product',
          ],
        ),
      ],
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _InfoCard({required this.icon, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 6),
                  Text(description, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeekCard extends StatelessWidget {
  final String week;
  final List<String> tasks;

  const _WeekCard({required this.week, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(week, style: const TextStyle(fontWeight: FontWeight.w900)),
            const SizedBox(height: 10),
            ...tasks.map(
              (t) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ', style: TextStyle(color: AppColors.textSecondary)),
                    Expanded(
                      child: Text(
                        t,
                        style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, height: 1.35),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
