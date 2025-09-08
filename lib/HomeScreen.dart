import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double total = 50000;
    final double spent = 20000;
    final double remaining = total - spent;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Revenue Dashboard",
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Text(
              "Hello, Laura 👋",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Here’s your revenue insights",
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),

            // Revenue Summary (Aligned professional cards)
            Row(
              children: [
                Expanded(
                    child: _buildRevenueCard(
                        "Total Budget", "\$ ${total.toStringAsFixed(0)}", AppColors.cardGreen)),
                const SizedBox(width: 12),
                Expanded(
                    child: _buildRevenueCard(
                        "Spent", "\$ ${spent.toStringAsFixed(0)}", AppColors.cardLight)),
                const SizedBox(width: 12),
                Expanded(
                    child: _buildRevenueCard(
                        "Remaining", "\$ ${remaining.toStringAsFixed(0)}", AppColors.accentGreen)),
              ],
            ),
            const SizedBox(height: 30),

            // Graph Title
            Text(
              "Comparison",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),

            // Comparison Chart
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                child: SfCartesianChart(
                  primaryXAxis: CategoryAxis(
                    majorGridLines: const MajorGridLines(width: 0),
                  ),
                  primaryYAxis: NumericAxis(
                    majorGridLines: const MajorGridLines(width: 0),
                  ),
                  series: <CartesianSeries>[
                    ColumnSeries<RevenueCompare, String>(
                      dataSource: [
                        RevenueCompare("Total", total, AppColors.cardGreen),
                        RevenueCompare("Spent", spent, AppColors.cardLight),
                        RevenueCompare("Remaining", remaining, AppColors.accentGreen),
                      ],
                      xValueMapper: (RevenueCompare data, _) => data.label,
                      yValueMapper: (RevenueCompare data, _) => data.value,
                      pointColorMapper: (RevenueCompare data, _) => data.color,
                      borderRadius: BorderRadius.circular(12),
                      width: 0.5,
                      dataLabelSettings: const DataLabelSettings(isVisible: true),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Card UI
  Widget _buildRevenueCard(String title, String value, Color color) {
    return Container(
      height: 120, // fixed height to align cards evenly
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title,
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

// Chart data model
class RevenueCompare {
  final String label;
  final double value;
  final Color color;

  RevenueCompare(this.label, this.value, this.color);
}
