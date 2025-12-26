import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PredictionsResultPage extends StatelessWidget {
  const PredictionsResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Multiple hardcoded predictions with failure types
    final prediction1 = {
      'name': 'Bearing Analysis #1',
      'failureType': 'Normal',
      'confidence': 94.7,
      'timestamp': 'Nov 28, 2024 - 14:23',
      'No Failure Rate': 94.7,
      'Inner Ball Failure': 2.1,
      'Outer Ball Failure': 1.8,
      'Inner-Outer Ball Failure': 1.4,
    };

    final prediction2 = {
      'name': 'Bearing Analysis #2',
      'failureType': 'Inner Ball',
      'confidence': 87.3,
      'timestamp': 'Nov 28, 2024 - 14:18',
      'No Failure Rate': 8.2,
      'Inner Ball Failure': 87.3,
      'Outer Ball Failure': 2.5,
      'Inner-Outer Ball Failure': 2.0,
    };

    final prediction3 = {
      'name': 'Bearing Analysis #3',
      'failureType': 'Outer Ball',
      'confidence': 82.6,
      'timestamp': 'Nov 28, 2024 - 14:12',
      'No Failure Rate': 10.4,
      'Inner Ball Failure': 3.2,
      'Outer Ball Failure': 82.6,
      'Inner-Outer Ball Failure': 3.8,
    };

    final allPredictions = [prediction1, prediction2, prediction3];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Prediction Results',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.download_outlined, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final padding = constraints.maxWidth < 600 ? 20.0 :
                         constraints.maxWidth < 1200 ? 30.0 : 40.0;
          
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header with Recent button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Analysis Overview',
                        style: GoogleFonts.poppins(
                          fontSize: constraints.maxWidth < 600 ? 18 : 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: constraints.maxWidth < 600 ? 12 : 16,
                          vertical: constraints.maxWidth < 600 ? 6 : 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFF0000FF).withOpacity(0.5)),
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xFF0000FF).withOpacity(0.1),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time,
                              color: const Color(0xFF0000FF),
                              size: constraints.maxWidth < 600 ? 16 : 18,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'Recent',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF0000FF),
                                fontSize: constraints.maxWidth < 600 ? 13 : 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: padding),
                  // Show all predictions
                  ...allPredictions.asMap().entries.map((entry) {
                    final index = entry.key;
                    final prediction = entry.value;
                    return Column(
                      children: [
                        _buildPredictionCard(prediction, constraints),
                        if (index < allPredictions.length - 1)
                          SizedBox(height: padding),
                      ],
                    );
                  }).toList(),
                  SizedBox(height: padding),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPredictionCard(Map<String, dynamic> prediction, BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 700;
    final failureType = prediction['failureType'] as String;
    final confidence = prediction['confidence'] as double;
    
    // Determine status color based on failure type
    Color getStatusColor() {
      switch (failureType.toLowerCase()) {
        case 'normal':
          return const Color(0xFF4CAF50); // Green
        case 'inner ball':
          return const Color(0xFFFF9800); // Orange
        case 'outer ball':
          return const Color(0xFFFF5722); // Red
        case 'inner-outer ball':
          return const Color(0xFFE91E63); // Pink/Red
        default:
          return const Color(0xFF0000FF); // Blue
      }
    }

    final statusColor = getStatusColor();
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A1A1A),
            statusColor.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: statusColor.withOpacity(0.4),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  failureType == 'Normal'
                      ? Icons.check_circle_rounded
                      : Icons.warning_amber_rounded,
                  color: statusColor,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      prediction['name'] as String,
                      style: GoogleFonts.poppins(
                        fontSize: constraints.maxWidth < 600 ? 16 : 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      prediction['timestamp'] as String,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.5),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: statusColor.withOpacity(0.5),
                    width: 1,
                  ),
                ),
                child: Text(
                  failureType,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: statusColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Confidence Score
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.analytics_outlined,
                          size: 16,
                          color: Colors.white.withOpacity(0.6),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Confidence Score',
                          style: GoogleFonts.inter(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${confidence.toStringAsFixed(1)}%',
                          style: GoogleFonts.poppins(
                            fontSize: constraints.maxWidth < 600 ? 32 : 40,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Icon(
                            Icons.trending_up,
                            color: statusColor,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: confidence / 100,
              minHeight: 8,
              backgroundColor: Colors.white.withOpacity(0.1),
              valueColor: AlwaysStoppedAnimation<Color>(statusColor),
            ),
          ),
          const SizedBox(height: 24),
          // Failure Type Breakdown
          Text(
            'Failure Type Breakdown',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          // Breakdown cards
          isSmallScreen
              ? Column(
                  children: [
                    _buildBreakdownItem(
                      'No Failure',
                      prediction['No Failure Rate'] as double,
                      Icons.check_circle_outline,
                      const Color(0xFF4CAF50),
                      constraints,
                    ),
                    const SizedBox(height: 12),
                    _buildBreakdownItem(
                      'Inner Ball',
                      prediction['Inner Ball Failure'] as double,
                      Icons.warning_amber_outlined,
                      const Color(0xFFFF9800),
                      constraints,
                    ),
                    const SizedBox(height: 12),
                    _buildBreakdownItem(
                      'Outer Ball',
                      prediction['Outer Ball Failure'] as double,
                      Icons.error_outline,
                      const Color(0xFFFF5722),
                      constraints,
                    ),
                    const SizedBox(height: 12),
                    _buildBreakdownItem(
                      'Inner-Outer',
                      prediction['Inner-Outer Ball Failure'] as double,
                      Icons.dangerous_outlined,
                      const Color(0xFFE91E63),
                      constraints,
                    ),
                  ],
                )
              : Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: (constraints.maxWidth - 60 - 12) / 2,
                      child: _buildBreakdownItem(
                        'No Failure',
                        prediction['No Failure Rate'] as double,
                        Icons.check_circle_outline,
                        const Color(0xFF4CAF50),
                        constraints,
                      ),
                    ),
                    SizedBox(
                      width: (constraints.maxWidth - 60 - 12) / 2,
                      child: _buildBreakdownItem(
                        'Inner Ball',
                        prediction['Inner Ball Failure'] as double,
                        Icons.warning_amber_outlined,
                        const Color(0xFFFF9800),
                        constraints,
                      ),
                    ),
                    SizedBox(
                      width: (constraints.maxWidth - 60 - 12) / 2,
                      child: _buildBreakdownItem(
                        'Outer Ball',
                        prediction['Outer Ball Failure'] as double,
                        Icons.error_outline,
                        const Color(0xFFFF5722),
                        constraints,
                      ),
                    ),
                    SizedBox(
                      width: (constraints.maxWidth - 60 - 12) / 2,
                      child: _buildBreakdownItem(
                        'Inner-Outer',
                        prediction['Inner-Outer Ball Failure'] as double,
                        Icons.dangerous_outlined,
                        const Color(0xFFE91E63),
                        constraints,
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildBreakdownItem(
    String label,
    double value,
    IconData icon,
    Color color,
    BoxConstraints constraints,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.7),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${value.toStringAsFixed(1)}%',
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
