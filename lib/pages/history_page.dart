import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Second set of hardcoded predictions (from screenshot 6)
    final predictions = {
      'No Failure Rate': 12.2,
      'Power Failure Rate': 10.6,
      'Heat Dissipation Rate': 0.0,
      'Tool Wear Failure Rate': 61.2,
      'Overstrain Failure Rate': 15.8,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = constraints.maxWidth < 600 ? 20.0 :
                       constraints.maxWidth < 1200 ? 30.0 : 40.0;
        final cardSpacing = constraints.maxWidth < 600 ? 10.0 : 20.0;
        final isSmallScreen = constraints.maxWidth < 900;
        
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                // Failure Rate Cards
                _buildFailureRateCards(predictions, cardSpacing, constraints),
                SizedBox(height: padding),
                // Charts Row
                _buildChartsSection(predictions, isSmallScreen, constraints),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildFailureRateCards(Map<String, double> predictions, double spacing, BoxConstraints constraints) {
    final isVerySmall = constraints.maxWidth < 600;
    final cardList = [
      _buildFailureCard('No Failure Rate', '${predictions['No Failure Rate']}%', const Color(0xFF2A2A2A), constraints),
      _buildFailureCard('Power Failure Rate', '${predictions['Power Failure Rate']}%', const Color(0xFF2A2A2A), constraints),
      _buildFailureCard('Heat Dissipation Rate', '${predictions['Heat Dissipation Rate']}%', const Color(0xFF2A2A2A), constraints),
      _buildFailureCard('Tool Wear Failure Rate', '${predictions['Tool Wear Failure Rate']}%', const Color(0xFF2A2A2A), constraints),
      _buildFailureCard('Overstrain Failure Rate', '${predictions['Overstrain Failure Rate']}%', const Color(0xFF2A2A2A), constraints),
    ];

    if (isVerySmall) {
      return Column(
        children: cardList.map((card) => Padding(
          padding: EdgeInsets.only(bottom: spacing),
          child: card,
        )).toList(),
      );
    } else {
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        children: cardList.map((card) => SizedBox(
          width: (constraints.maxWidth - (spacing * 4) - (constraints.maxWidth < 600 ? 40 : 80)) / (constraints.maxWidth < 900 ? 2 : 5),
          child: card,
        )).toList(),
      );
    }
  }

  Widget _buildChartsSection(Map<String, double> predictions, bool isSmallScreen, BoxConstraints constraints) {
    final chartHeight = constraints.maxWidth < 600 ? 300.0 :
                       constraints.maxWidth < 900 ? 350.0 : 400.0;
    
    if (isSmallScreen) {
      return Column(
        children: [
          _buildBarChart(predictions, chartHeight, constraints),
          const SizedBox(height: 30),
          _buildPieChart(predictions, chartHeight, constraints),
        ],
      );
    } else {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: _buildBarChart(predictions, chartHeight, constraints),
          ),
          const SizedBox(width: 30),
          Expanded(
            flex: 4,
            child: _buildPieChart(predictions, chartHeight, constraints),
          ),
        ],
      );
    }
  }

  Widget _buildBarChart(Map<String, double> predictions, double height, BoxConstraints constraints) {
    final fontSize = constraints.maxWidth < 600 ? 8.0 : 10.0;
    final barWidth = constraints.maxWidth < 600 ? 20.0 :
                    constraints.maxWidth < 900 ? 30.0 : 40.0;
    
    return Container(
      height: height,
      padding: EdgeInsets.all(constraints.maxWidth < 600 ? 15 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(15),
      ),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 70,
          barTouchData: BarTouchData(enabled: true),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const labels = [
                    'No Failure',
                    'Power Failure',
                    'Tool Wear',
                    'OverStrain',
                    'Heat Dissip.',
                  ];
                  if (value.toInt() >= 0 && value.toInt() < labels.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        labels[value.toInt()],
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: fontSize,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  );
                },
                reservedSize: 30,
              ),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: Colors.white.withOpacity(0.1),
                strokeWidth: 1,
              );
            },
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [
                BarChartRodData(
                  toY: predictions['No Failure Rate']!,
                  color: const Color(0xFFFFB84D),
                  width: barWidth,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(6),
                  ),
                ),
              ],
            ),
            BarChartGroupData(
              x: 1,
              barRods: [
                BarChartRodData(
                  toY: predictions['Power Failure Rate']!,
                  color: const Color(0xFFFF5722),
                  width: barWidth,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(6),
                  ),
                ),
              ],
            ),
            BarChartGroupData(
              x: 2,
              barRods: [
                BarChartRodData(
                  toY: predictions['Tool Wear Failure Rate']!,
                  color: const Color(0xFF26C6DA),
                  width: barWidth,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(6),
                  ),
                ),
              ],
            ),
            BarChartGroupData(
              x: 3,
              barRods: [
                BarChartRodData(
                  toY: predictions['Overstrain Failure Rate']!,
                  color: const Color(0xFF9C27B0),
                  width: barWidth,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(6),
                  ),
                ),
              ],
            ),
            BarChartGroupData(
              x: 4,
              barRods: [
                BarChartRodData(
                  toY: predictions['Heat Dissipation Rate']!,
                  color: const Color(0xFF42A5F5),
                  width: barWidth,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(6),
                    topRight: Radius.circular(6),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart(Map<String, double> predictions, double height, BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 600;
    final centerRadius = constraints.maxWidth < 600 ? 50.0 :
                        constraints.maxWidth < 900 ? 60.0 : 80.0;
    final pieRadius = constraints.maxWidth < 600 ? 35.0 :
                     constraints.maxWidth < 900 ? 40.0 : 50.0;
    
    return Container(
      height: height,
      padding: EdgeInsets.all(constraints.maxWidth < 600 ? 15 : 20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(15),
      ),
      child: isSmallScreen
          ? Column(
              children: [
                Expanded(
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: centerRadius,
                      sections: _getPieChartSections(predictions, pieRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                _buildLegend(constraints),
              ],
            )
          : Row(
              children: [
                Expanded(
                  flex: 6,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: centerRadius,
                      sections: _getPieChartSections(predictions, pieRadius),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 4,
                  child: _buildLegend(constraints),
                ),
              ],
            ),
    );
  }

  List<PieChartSectionData> _getPieChartSections(Map<String, double> predictions, double radius) {
    return [
      PieChartSectionData(
        value: predictions['No Failure Rate'],
        color: const Color(0xFFFFB84D),
        radius: radius,
        title: '',
      ),
      PieChartSectionData(
        value: predictions['Power Failure Rate'],
        color: const Color(0xFFFF5722),
        radius: radius,
        title: '',
      ),
      PieChartSectionData(
        value: predictions['Tool Wear Failure Rate'],
        color: const Color(0xFF26C6DA),
        radius: radius,
        title: '',
      ),
      PieChartSectionData(
        value: predictions['Heat Dissipation Rate'] == 0 ? 0.1 : predictions['Heat Dissipation Rate'],
        color: const Color(0xFF42A5F5),
        radius: radius,
        title: '',
      ),
      PieChartSectionData(
        value: predictions['Overstrain Failure Rate'],
        color: const Color(0xFF9C27B0),
        radius: radius,
        title: '',
      ),
    ];
  }

  Widget _buildLegend(BoxConstraints constraints) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLegendItem('No Failure', const Color(0xFFFFB84D), constraints),
        const SizedBox(height: 15),
        _buildLegendItem('Power Failure', const Color(0xFFFF5722), constraints),
        const SizedBox(height: 15),
        _buildLegendItem('Tool Wear', const Color(0xFF26C6DA), constraints),
        const SizedBox(height: 15),
        _buildLegendItem('Heat Dissipation', const Color(0xFF42A5F5), constraints),
        const SizedBox(height: 15),
        _buildLegendItem('Overstrain Failure', const Color(0xFF9C27B0), constraints),
      ],
    );
  }

  Widget _buildFailureCard(String title, String percentage, Color bgColor, BoxConstraints constraints) {
    final titleFontSize = constraints.maxWidth < 600 ? 12.0 : 14.0;
    final percentageFontSize = constraints.maxWidth < 600 ? 24.0 : 32.0;
    
    return Container(
      padding: EdgeInsets.all(constraints.maxWidth < 600 ? 15 : 20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: titleFontSize,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            percentage,
            style: GoogleFonts.inter(
              fontSize: percentageFontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color, BoxConstraints constraints) {
    final fontSize = constraints.maxWidth < 600 ? 10.0 : 12.0;
    final iconSize = constraints.maxWidth < 600 ? 12.0 : 16.0;
    
    return Row(
      children: [
        Container(
          width: iconSize,
          height: iconSize,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: GoogleFonts.inter(
              fontSize: fontSize,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
