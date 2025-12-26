import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 900;
        final horizontalPadding = constraints.maxWidth < 600 ? 20.0 : 
                                  constraints.maxWidth < 1200 ? 40.0 : 80.0;
        final titleFontSize = constraints.maxWidth < 600 ? 28.0 :
                             constraints.maxWidth < 900 ? 36.0 :
                             constraints.maxWidth < 1400 ? 48.0 : 64.0;
        
        return SingleChildScrollView(
          child: Column(
            children: [
              // Hero Section
              Container(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height - 70,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.black,
                      const Color(0xFF0000FF).withOpacity(0.3),
                    ],
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 40,
                  ),
                  child: isSmallScreen
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTextContent(context, titleFontSize),
                            const SizedBox(height: 40),
                            _buildImageSection(context),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: _buildTextContent(context, titleFontSize),
                            ),
                            SizedBox(width: horizontalPadding * 0.75),
                            Expanded(
                              flex: 4,
                              child: _buildImageSection(context),
                            ),
                          ],
                        ),
                ),
              ),
              
              // Stats Section
              _buildStatsSection(constraints, horizontalPadding),
              
              // Features Section
              _buildFeaturesSection(constraints, horizontalPadding),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTextContent(BuildContext context, double titleFontSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    final subtitleFontSize = screenWidth < 600 ? 14.0 :
                            screenWidth < 900 ? 16.0 : 20.0;
    final buttonFontSize = screenWidth < 600 ? 14.0 :
                          screenWidth < 900 ? 16.0 : 18.0;
    final buttonPadding = screenWidth < 600 ? 12.0 :
                         screenWidth < 900 ? 16.0 : 20.0;
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Power Up Your',
                style: GoogleFonts.poppins(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              Text(
                'Maintenance Strategy with',
                style: GoogleFonts.poppins(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              Text(
                'Predictive Machinery Analytics',
                style: GoogleFonts.poppins(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: screenWidth < 600 ? 20 : 40),
        Container(
          padding: EdgeInsets.all(screenWidth < 600 ? 20 : 30),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF0000FF),
                const Color(0xFF0000FF).withOpacity(0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0000FF).withOpacity(0.4),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.lightbulb_outline,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'AI-Powered Solution',
                      style: GoogleFonts.inter(
                        fontSize: subtitleFontSize * 0.9,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Harness the future of maintenance with our advanced machine learning algorithm.',
                style: GoogleFonts.inter(
                  fontSize: subtitleFontSize,
                  color: Colors.white.withOpacity(0.95),
                  height: 1.5,
                ),
              ),
              SizedBox(height: screenWidth < 600 ? 20 : 24),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: buttonPadding * 2,
                    vertical: buttonPadding,
                  ),
                  elevation: 8,
                  shadowColor: Colors.black.withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Explore',
                      style: GoogleFonts.inter(
                        fontSize: buttonFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(Icons.arrow_forward, size: buttonFontSize),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final iconSize = screenWidth < 600 ? 80.0 :
                    screenWidth < 900 ? 120.0 : 150.0;
    final buttonFontSize = screenWidth < 600 ? 14.0 :
                          screenWidth < 900 ? 16.0 : 18.0;
    final buttonPadding = screenWidth < 600 ? 12.0 :
                         screenWidth < 900 ? 16.0 : 20.0;
    
    return Container(
      constraints: BoxConstraints(
        maxHeight: screenWidth < 900 ? 400 : 500,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A1A1A),
            const Color(0xFF0000FF).withOpacity(0.2),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF0000FF).withOpacity(0.3),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0000FF).withOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: EdgeInsets.all(screenWidth < 600 ? 24 : 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: iconSize * 1.8,
                    height: iconSize * 1.8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF0000FF).withOpacity(0.3),
                          const Color(0xFF0000FF).withOpacity(0.0),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(iconSize * 0.3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0000FF).withOpacity(0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF0000FF).withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.precision_manufacturing_rounded,
                      size: iconSize,
                      color: const Color(0xFF0000FF),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenWidth < 600 ? 24 : 32),
              Text(
                'Start Your Analysis',
                style: GoogleFonts.poppins(
                  fontSize: screenWidth < 600 ? 18 : 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Upload your data and get instant predictions',
                style: GoogleFonts.inter(
                  fontSize: screenWidth < 600 ? 12 : 14,
                  color: Colors.white.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: screenWidth < 600 ? 20 : 28),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0000FF),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: buttonPadding * 2.5,
                    vertical: buttonPadding * 1.2,
                  ),
                  elevation: 8,
                  shadowColor: const Color(0xFF0000FF).withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Predict Now',
                      style: GoogleFonts.inter(
                        fontSize: buttonFontSize,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Icon(Icons.auto_graph, size: buttonFontSize),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection(BoxConstraints constraints, double horizontalPadding) {
    final isSmallScreen = constraints.maxWidth < 600;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: isSmallScreen ? 40 : 60,
      ),
      color: const Color(0xFF0A0A0A),
      child: Column(
        children: [
          Text(
            'Trusted by Industry Leaders',
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 20 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: isSmallScreen ? 30 : 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _buildStatCard('99.2%', 'Accuracy Rate', Icons.analytics_outlined, constraints),
              _buildStatCard('50K+', 'Predictions Made', Icons.trending_up, constraints),
              _buildStatCard('24/7', 'Monitoring', Icons.visibility_outlined, constraints),
              _buildStatCard('500+', 'Active Users', Icons.people_outline, constraints),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String value, String label, IconData icon, BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 600;
    final cardWidth = isSmallScreen ? constraints.maxWidth - 40 : 
                     constraints.maxWidth < 900 ? (constraints.maxWidth - 80) / 2 - 10 :
                     (constraints.maxWidth - 160) / 4 - 15;
    
    return Container(
      width: cardWidth,
      padding: EdgeInsets.all(isSmallScreen ? 20 : 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF1A1A1A),
            const Color(0xFF0000FF).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF0000FF).withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0000FF).withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: const Color(0xFF0000FF),
              size: isSmallScreen ? 28 : 32,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 28 : 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: isSmallScreen ? 12 : 14,
              color: Colors.white.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection(BoxConstraints constraints, double horizontalPadding) {
    final isSmallScreen = constraints.maxWidth < 600;
    
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: isSmallScreen ? 40 : 60,
      ),
      color: Colors.black,
      child: Column(
        children: [
          Text(
            'Powerful Features',
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 24 : 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Everything you need for predictive maintenance',
            style: GoogleFonts.inter(
              fontSize: isSmallScreen ? 14 : 16,
              color: Colors.white.withOpacity(0.7),
            ),
          ),
          SizedBox(height: isSmallScreen ? 30 : 50),
          _buildFeaturesList(constraints),
        ],
      ),
    );
  }

  Widget _buildFeaturesList(BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 600;
    final isMediumScreen = constraints.maxWidth < 900;
    final horizontalPadding = constraints.maxWidth < 600 ? 20.0 : 
                              constraints.maxWidth < 1200 ? 40.0 : 80.0;
    
    final features = [
      {
        'icon': Icons.auto_graph_rounded,
        'title': 'Real-time Predictions',
        'description': 'Get instant failure predictions with advanced ML algorithms',
        'color': const Color(0xFF0000FF),
      },
      {
        'icon': Icons.monitor_heart_outlined,
        'title': 'Continuous Monitoring',
        'description': 'Track machinery health 24/7 with automated alerts',
        'color': const Color(0xFF00BCD4),
      },
      {
        'icon': Icons.history_rounded,
        'title': 'Historical Analysis',
        'description': 'Analyze trends and patterns from your maintenance history',
        'color': const Color(0xFF9C27B0),
      },
      {
        'icon': Icons.insights_rounded,
        'title': 'Actionable Insights',
        'description': 'Make data-driven decisions with detailed analytics',
        'color': const Color(0xFFFF9800),
      },
    ];

    if (isSmallScreen) {
      return Column(
        children: features.map((feature) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildFeatureCard(feature, constraints),
        )).toList(),
      );
    } else if (isMediumScreen) {
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        children: features.map((feature) => SizedBox(
          width: (constraints.maxWidth - horizontalPadding * 2 - 20) / 2,
          child: _buildFeatureCard(feature, constraints),
        )).toList(),
      );
    } else {
      return Wrap(
        spacing: 20,
        runSpacing: 20,
        children: features.map((feature) => SizedBox(
          width: (constraints.maxWidth - horizontalPadding * 2 - 40) / 2,
          child: _buildFeatureCard(feature, constraints),
        )).toList(),
      );
    }
  }

  Widget _buildFeatureCard(Map<String, dynamic> feature, BoxConstraints constraints) {
    final isSmallScreen = constraints.maxWidth < 600;
    
    return Container(
      padding: EdgeInsets.all(isSmallScreen ? 20 : 28),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: (feature['color'] as Color).withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: (feature['color'] as Color).withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              feature['icon'] as IconData,
              color: feature['color'] as Color,
              size: isSmallScreen ? 28 : 32,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            feature['title'] as String,
            style: GoogleFonts.poppins(
              fontSize: isSmallScreen ? 18 : 20,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            feature['description'] as String,
            style: GoogleFonts.inter(
              fontSize: isSmallScreen ? 13 : 15,
              color: Colors.white.withOpacity(0.7),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
