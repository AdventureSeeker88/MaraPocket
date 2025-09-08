import 'package:flutter/material.dart';

import '../Colors.dart';


class CategoryCreateScreen extends StatefulWidget {
  const CategoryCreateScreen({super.key});

  @override
  State<CategoryCreateScreen> createState() => _CategoryCreateScreenState();
}

class _CategoryCreateScreenState extends State<CategoryCreateScreen> {
  final TextEditingController _categoryNameController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();
  final TextEditingController _unitController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  bool _autoUpdate = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Create Category",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Name
            _buildTextField(
              controller: _categoryNameController,
              label: "Category Name *",
              icon: Icons.category,
            ),
            const SizedBox(height: 16),

            // Total Budget (Optional)
            _buildTextField(
              controller: _budgetController,
              label: "Total Budget (Optional)",
              icon: Icons.attach_money,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),

            // Checkbox
            Row(
              children: [
                Checkbox(
                  value: _autoUpdate,
                  activeColor: AppColors.ButtonColor,
                  onChanged: (value) {
                    setState(() {
                      _autoUpdate = value ?? false;
                    });
                  },
                ),
                Expanded(
                  child: Text(
                    "Enable Auto Daily Update",
                    style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Extra fields if checkbox selected
            if (_autoUpdate) ...[
              _buildTextField(
                controller: _unitController,
                label: "Unit of Measurement",
                icon: Icons.straighten,
              ),
              const SizedBox(height: 16),
              _buildTextField(
                controller: _priceController,
                label: "Per Unit Price",
                icon: Icons.price_change,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
            ],

            const SizedBox(height: 20),

            // Create Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.ButtonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 4,
                ),
                onPressed: () {
                  // Handle create category
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Category Created!")),
                  );
                },
                child: Text(
                  "Create",
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // Reusable TextField
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.textSecondary),
        labelStyle: TextStyle(color: AppColors.textSecondary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: AppColors.ButtonColor, width: 2),
        ),
      ),
    );
  }
}
