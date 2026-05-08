import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../models/project_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_colors.dart';
import '../widgets/gradient_button.dart';
import '../widgets/input_field.dart';
import '../widgets/select_field.dart';
import 'routes.dart';

class CreateProjectScreen extends StatefulWidget {
  const CreateProjectScreen({super.key});

  @override
  State<CreateProjectScreen> createState() => _CreateProjectScreenState();
}

class _CreateProjectScreenState extends State<CreateProjectScreen> {
  final _productName = TextEditingController(text: 'Organic Skincare Set');
  final _budget = TextEditingController(text: '5000');

  String _category = 'Beauty';
  String _channel = 'Marketplace';
  bool _saving = false;

  @override
  void dispose() {
    _productName.dispose();
    _budget.dispose();
    super.dispose();
  }

  Future<void> _startAnalysis() async {
    final budget = double.tryParse(_budget.text.trim()) ?? 0;
    final product = _productName.text.trim().isEmpty ? 'New Product' : _productName.text.trim();

    final auth = context.read<AuthService>();
    final user = auth.currentUser;

    if (user == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please log in first.')));
      Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false);
      return;
    }

    setState(() => _saving = true);
    try {
      // Update local state (UI demo KPIs etc.)
      context.read<ProjectModel>().updateBasics(
            productName: product,
            category: _category,
            salesChannel: _channel,
            budget: budget,
          );

      // Save to Firestore
      final ref = await context.read<FirestoreService>().createProject(
            userId: user.uid,
            productName: product,
            category: _category,
            salesChannel: _channel,
            budget: budget,
          );

      // Store last project id (optional)
      context.read<ProjectModel>().projectId = ref.id;

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.dashboard);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not save project: ${e.toString()}')));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Project', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      InputField(
                        label: 'Product Name',
                        placeholder: 'e.g., Handmade Jewelry',
                        icon: LucideIcons.shoppingBag,
                        controller: _productName,
                      ),
                      const SizedBox(height: 16),
                      SelectField(
                        label: 'Category',
                        icon: LucideIcons.layers,
                        value: _category,
                        items: const ['Beauty', 'Fashion', 'Accessories', 'Home', 'Electronics'],
                        onChanged: (v) => setState(() => _category = v ?? _category),
                      ),
                      const SizedBox(height: 16),
                      SelectField(
                        label: 'Sales Channel',
                        icon: LucideIcons.store,
                        value: _channel,
                        items: const ['Marketplace', 'Shopify', 'Instagram'],
                        onChanged: (v) => setState(() => _channel = v ?? _channel),
                      ),
                      const SizedBox(height: 16),
                      InputField(
                        label: 'Budget',
                        placeholder: 'e.g., 10000',
                        icon: LucideIcons.wallet,
                        controller: _budget,
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 8),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Tip: You can fine-tune numbers later in Scenario Simulation.',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              GradientButton(
                label: _saving ? 'Saving...' : 'Start Analysis',
                onPressed: _saving ? null : _startAnalysis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
