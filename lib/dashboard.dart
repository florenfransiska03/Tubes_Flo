import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class DashboardScreen extends StatelessWidget {
  final int battery;
  final int used;
  final int remaining;
  final bool isOnline;

  const DashboardScreen({
    super.key,
    required this.battery,
    required this.used,
    required this.remaining,
    required this.isOnline,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              height: 200,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Color(0XFF223148),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Selamat Datang, Floren",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Icon(
                        Icons.circle,
                        color: isOnline ? Colors.green : Colors.red,
                        size: 12,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        isOnline
                            ? "Status Sistem Aktif"
                            : "Perangkat Offline",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFFF2F4F7),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 25),

                    // 🔋 BATTERY
                    _buildCard(
                      title: 'Baterai',
                      child: _buildPieChart(
                        battery.toDouble(),
                        Colors.green,
                        "$battery%",
                      ),
                    ),

                    const SizedBox(height: 25),

                    _buildCard(
                      title: "Internet",
                      child: _buildInternetChart(
                        used: used.toDouble(),
                        remaining: remaining.toDouble(),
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

  Widget _buildCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
          )
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 25),
          child,
        ],
      ),
    );
  }

  Widget _buildPieChart(double value, Color color, String text) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 130,
          width: 130,
          child: PieChart(
            PieChartData(
              sectionsSpace: 2,
              centerSpaceRadius: 40,
              sections: [
                PieChartSectionData(
                  value: value,
                  color: color,
                  showTitle: false,
                ),
                PieChartSectionData(
                  value: 100 - value,
                  color: Colors.grey.shade300,
                  showTitle: false,
                ),
              ],
            ),
          ),
        ),
        Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  Widget _buildInternetChart({
    required double used,
    required double remaining,
  }) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              height: 130,
              width: 130,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                  sections: [
                    PieChartSectionData(
                      value: used,
                      color: Colors.grey.shade300,
                      showTitle: false,
                    ),
                    PieChartSectionData(
                      value: remaining,
                      color: Colors.blue,
                      showTitle: false,
                    ),
                  ],
                ),
              ),
            ),
            Text(
              "${remaining.toInt()} MB",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          "${used.toInt()} MB terpakai",
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}