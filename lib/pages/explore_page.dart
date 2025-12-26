import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 900;
        final horizontalPadding = constraints.maxWidth < 600 ? 20.0 :
                                  constraints.maxWidth < 1200 ? 40.0 : 80.0;
        final titleFontSize = constraints.maxWidth < 600 ? 32.0 :
                             constraints.maxWidth < 900 ? 40.0 : 56.0;
        
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(horizontalPadding),
            child: isSmallScreen
                ? Column(
                    children: [
                      _buildRobotImage(context, constraints),
                      SizedBox(height: horizontalPadding),
                      _buildFeatures(context, titleFontSize, constraints),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 5,
                        child: _buildRobotImage(context, constraints),
                      ),
                      SizedBox(width: horizontalPadding),
                      Expanded(
                        flex: 5,
                        child: _buildFeatures(context, titleFontSize, constraints),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  Widget _buildRobotImage(BuildContext context, BoxConstraints constraints) {
    final imageHeight = constraints.maxWidth < 600 ? 300.0 :
                       constraints.maxWidth < 900 ? 400.0 : 600.0;
    final iconSize = constraints.maxWidth < 600 ? 120.0 :
                    constraints.maxWidth < 900 ? 180.0 : 250.0;
    
    return Container(
      height: imageHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0000FF).withOpacity(0.2),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Container(
          color: const Color(0xFF0A1929),
          child: Center(
            child: Icon(
              Icons.precision_manufacturing,
              size: iconSize,
              color: const Color(0xFF0000FF).withOpacity(0.5),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatures(BuildContext context, double titleFontSize, BoxConstraints constraints) {
    final spacing = constraints.maxWidth < 600 ? 20.0 :
                   constraints.maxWidth < 900 ? 30.0 : 40.0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            'Features',
            style: GoogleFonts.poppins(
              fontSize: titleFontSize,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(height: spacing * 1.5),
        _buildFeatureItem(
          'Proactive\nmaintainance',
          'Our predictive maintenance tool allows businesses to take proactive measures to ensure their machines are running at peak performance, minimizing the risk of costly downtime.',
          Colors.blue,
          constraints,
        ),
        SizedBox(height: spacing),
        _buildFeatureItem(
          'Data-Driven\nInsights',
          'Our tool harnesses vast amounts of data to provide accurate insights into machine performance, providing valuable information for enhancing operations and optimizing maintenance schedules.',
          const Color(0xFF0000FF),
          constraints,
        ),
        SizedBox(height: spacing),
        _buildFeatureItem(
          'Intuitive Dashboard',
          'Our user-friendly dashboard provides a clear and concise overview of machine performance, allowing for quick and informed decisions.',
          Colors.blue,
          constraints,
        ),
      ],
    );
  }

  Widget _buildFeatureItem(String title, String description, Color color, BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 600;
    final containerWidth = constraints.maxWidth < 600 ? 120.0 :
                          constraints.maxWidth < 900 ? 140.0 : 180.0;
    final containerHeight = constraints.maxWidth < 600 ? 80.0 :
                           constraints.maxWidth < 900 ? 100.0 : 120.0;
    final titleFontSize = constraints.maxWidth < 600 ? 14.0 :
                         constraints.maxWidth < 900 ? 16.0 : 18.0;
    final descriptionFontSize = constraints.maxWidth < 600 ? 12.0 :
                               constraints.maxWidth < 900 ? 14.0 : 16.0;
    final spacing = constraints.maxWidth < 600 ? 15.0 : 30.0;
    
    return isSmallScreen
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                description,
                style: GoogleFonts.inter(
                  fontSize: descriptionFontSize,
                  color: Colors.white.withOpacity(0.8),
                  height: 1.6,
                ),
              ),
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: containerWidth,
                height: containerHeight,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(60),
                    bottomLeft: Radius.circular(60),
                    topRight: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              SizedBox(width: spacing),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 10.0),
                  child: Text(
                    description,
                    style: GoogleFonts.inter(
                      fontSize: descriptionFontSize,
                      color: Colors.white.withOpacity(0.8),
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ],
          );
  }
}
