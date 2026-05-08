import 'package:flutter/foundation.dart';

class ProjectModel extends ChangeNotifier {
  String? projectId;
  String projectName = 'Organic Skincare Set Project';
  String productName = 'Organic Skincare Set';
  String category = 'Beauty';
  String salesChannel = 'Marketplace';
  double budget = 5000;

  // Demo KPI values
  String monthlyProfit = r'$4,230';
  String riskScoreLabel = 'Medium';
  String breakEvenPoint = '120 units';
  String satisfaction = '85%';

  void updateBasics({
    required String productName,
    required String category,
    required String salesChannel,
    required double budget,
  }) {
    this.productName = productName;
    this.category = category;
    this.salesChannel = salesChannel;
    this.budget = budget;
    projectName = '$productName Project';
    notifyListeners();
  }
}
