import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class ScenarioComparisonScreen extends StatelessWidget {
  const ScenarioComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scenario Comparison', style: TextStyle(fontWeight: FontWeight.w900)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Comparison', style: TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      columns: const [
                        DataColumn(label: Text('Metric')),
                        DataColumn(label: Text('Lean')),
                        DataColumn(label: Text('Balanced')),
                        DataColumn(label: Text('Aggressive')),
                      ],
                      rows: const [
                        DataRow(cells: [
                          DataCell(Text('Monthly Profit')),
                          DataCell(Text(r'$1,200')),
                          DataCell(Text(r'$4,230')),
                          DataCell(Text(r'$10,800')),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Risk Score')),
                          DataCell(Text('40')),
                          DataCell(Text('50')),
                          DataCell(Text('80')),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Break-even')),
                          DataCell(Text('180')),
                          DataCell(Text('120')),
                          DataCell(Text('260')),
                        ]),
                        DataRow(cells: [
                          DataCell(Text('Difficulty')),
                          DataCell(Text('Low')),
                          DataCell(Text('Medium')),
                          DataCell(Text('High')),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.auto_awesome, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'AI Recommendation',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'The Balanced scenario is the most suitable option because it provides stable profit with manageable risk.',
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
