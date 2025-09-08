import 'package:flutter/material.dart';
import 'BudgetViewDetail.dart';
import 'colors.dart';

class BudgetViewScreen extends StatelessWidget {
  const BudgetViewScreen({super.key});

  final List<Map<String, dynamic>> categories = const [
    {"name": "Milk", "budget": 5000, "spent": 2000, "icon": Icons.local_drink},
    {"name": "Health", "budget": 8000, "spent": 3500, "icon": Icons.health_and_safety},
    {"name": "Floor Rice", "budget": 10000, "spent": 4500, "icon": Icons.rice_bowl},
    {"name": "Transport", "budget": 6000, "spent": 2800, "icon": Icons.directions_car},
    {"name": "Entertainment", "budget": 4000, "spent": 1200, "icon": Icons.movie},
    {"name": "Other", "budget": 7000, "spent": 3300, "icon": Icons.category},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          "Budget Overview",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.95,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemBuilder: (context, index) {
            final category = categories[index];
            final remaining = category["budget"] - category["spent"];
            final spentPercentage = category["spent"] / category["budget"];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BudgetDetailScreen(
                      categoryName: category["name"],
                      budget: category["budget"].toDouble(),
                      spent: category["spent"].toDouble(),
                      remaining: remaining.toDouble(),
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon + Name
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.accentGreen.withOpacity(0.1),
                          child: Icon(category["icon"], color: AppColors.textSecondary),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            category["name"],
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    // Budget, Spent, Remaining
                    Text(
                      "\$${category["spent"]} / \$${category["budget"]}",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // Progress bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: spentPercentage,
                        backgroundColor: Colors.grey.shade200,
                        color: spentPercentage > 0.7 ? Colors.red : Colors.blue,
                        minHeight: 8,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Remaining label
                    Text(
                      "Remaining: \$${remaining}",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
