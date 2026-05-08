import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/gradient_button.dart';
import '../widgets/scenario_card.dart';
import 'routes.dart';

class ScenarioSimulationScreen extends StatelessWidget {
  const ScenarioSimulationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scenario Simulation', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Compare strategies',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 6),
              const Text(
                'Lean, Balanced, and Aggressive plans with key metrics.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ScenarioCard(
                      title: 'Lean Plan',
                      subtitle: 'Low budget • Lower risk',
                      unitProfit: r'$7.10',
                      monthlyProfit: r'$1,200',
                      risk: '40 (Medium)',
                      breakEven: '180 orders',
                      onTap: () {},
                    ),
                    const SizedBox(width: 12),
                    ScenarioCard(
                      title: 'Balanced Plan',
                      subtitle: 'Steady growth • Manageable risk',
                      unitProfit: r'$12.50',
                      monthlyProfit: r'$4,230',
                      risk: '50 (Medium)',
                      breakEven: '120 orders',
                      highlighted: true,
                      onTap: () {},
                    ),
                    const SizedBox(width: 12),
                    ScenarioCard(
                      title: 'Aggressive Plan',
                      subtitle: 'High spend • High return',
                      unitProfit: r'$18.90',
                      monthlyProfit: r'$10,800',
                      risk: '80 (High)',
                      breakEven: '260 orders',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              GradientButton(
                label: 'Compare Scenarios',
                onPressed: () => Navigator.pushNamed(context, Routes.scenarioComparison),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
