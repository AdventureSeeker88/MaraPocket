import 'package:flutter/material.dart';
import 'colors.dart';

class BudgetDetailScreen extends StatelessWidget {
  final String categoryName;
  final double budget;
  final double spent;
  final double remaining;

  const BudgetDetailScreen({
    super.key,
    required this.categoryName,
    required this.budget,
    required this.spent,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    double progress = spent / budget;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "$categoryName Details",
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
        child: Column(
          children: [
            // 🎨 Stylish Budget Summary Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.accentGreen, Colors.blueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _summaryItem(Icons.account_balance_wallet, "Budget", "\$${budget.toStringAsFixed(2)}",
                          Colors.white),
                      _summaryItem(Icons.arrow_upward, "Spent", "\$${spent.toStringAsFixed(2)}", Colors.red[200]!),
                      _summaryItem(Icons.arrow_downward, "Remaining", "\$${remaining.toStringAsFixed(2)}",
                          Colors.greenAccent[100]!),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Progress Bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      color: progress > 0.8 ? Colors.red : Colors.white,
                      minHeight: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 📜 Transaction List
            Expanded(
              child: ListView.builder(
                itemCount: 8, // demo data
                itemBuilder: (context, index) {
                  bool isIncome = index % 2 == 0;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: AppColors.CardColor,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12.withOpacity(0.05),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: isIncome ? Colors.green : Colors.red,
                        child: Icon(
                          isIncome ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        isIncome ? "Income #$index" : "Expense #$index",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      subtitle: Text("Date: 2025-09-05", style: TextStyle(color: AppColors.textSecondary)),
                      trailing: Text(
                        isIncome ? "+\$500" : "-\$300",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: isIncome ? Colors.green : Colors.red,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // 🎯 Two Floating Buttons
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton.extended(
            heroTag: "incomeBtn",
            backgroundColor: Colors.green,
            icon: const Icon(Icons.arrow_downward, color: Colors.white),
            label: const Text("Income", style: TextStyle(color: Colors.white)),
            onPressed: () {
              _showAddDialog(context, "Income");
            },
          ),
          FloatingActionButton.extended(
            heroTag: "expenseBtn",
            backgroundColor: Colors.red,
            icon: const Icon(Icons.arrow_upward, color: Colors.white),
            label: const Text("Expense", style: TextStyle(color: Colors.white)),
            onPressed: () {
              _showAddDialog(context, "Expense");
            },
          ),
        ],
      ),
    );
  }

  // 🔹 Budget summary item widget
  Widget _summaryItem(IconData icon, String title, String value, Color color) {
    return Column(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 2),
        Text(value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            )),
      ],
    );
  }

  // 🔹 Modal bottom sheet
  void _showAddDialog(BuildContext context, String type) {
    final TextEditingController amountController = TextEditingController();
    final TextEditingController noteController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Add $type",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
              const SizedBox(height: 16),

              // Amount
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Amount",
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 12),

              // Description
              TextField(
                controller: noteController,
                decoration: InputDecoration(
                  labelText: "Description",
                  prefixIcon: const Icon(Icons.note_alt_outlined),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 18),

              // Save button
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: type == "Income" ? AppColors.accentGreen : Colors.red,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  // Save logic here
                },
                child: Text("Save $type", style: const TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ],
          ),
        );
      },
    );
  }
}
