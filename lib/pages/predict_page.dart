import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'predictions_result_page.dart';

class PredictPage extends StatefulWidget {
  const PredictPage({super.key});

  @override
  State<PredictPage> createState() => _PredictPageState();
}

class _PredictPageState extends State<PredictPage> {
  final _formKey = GlobalKey<FormState>();
  final _machineNameController = TextEditingController();
  final _airTempController = TextEditingController();
  final _processTempController = TextEditingController();
  final _rotationalSpeedController = TextEditingController();
  final _torqueController = TextEditingController();
  final _toolWearController = TextEditingController();

  String _selectedModel = 'Balanced Bagging';
  String _selectedType = 'Low';

  @override
  void dispose() {
    _machineNameController.dispose();
    _airTempController.dispose();
    _processTempController.dispose();
    _rotationalSpeedController.dispose();
    _torqueController.dispose();
    _toolWearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontalPadding = constraints.maxWidth < 600 ? 20.0 :
                                  constraints.maxWidth < 1200 ? 40.0 : 80.0;
        final spacing = constraints.maxWidth < 600 ? 15.0 :
                       constraints.maxWidth < 900 ? 20.0 : 30.0;
        final isSmallScreen = constraints.maxWidth < 700;
        
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(horizontalPadding),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name input
                  Text(
                    'Name',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: spacing * 0.33),
                  TextFormField(
                    controller: _machineNameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter Machine Name',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.3)),
                      filled: true,
                      fillColor: const Color(0xFF1A1A1A),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  SizedBox(height: spacing),
                  // Model selection
                  Text(
                    'Model',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: spacing * 0.33),
                  isSmallScreen
                      ? Column(
                          children: [
                            _buildModelButton('Balanced Bagging'),
                            const SizedBox(height: 10),
                            _buildModelButton('Balanced Random Forest'),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              child: _buildModelButton('Balanced Bagging'),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildModelButton('Balanced Random Forest'),
                            ),
                          ],
                        ),
                  SizedBox(height: spacing),
                  // Type selection
                  Text(
                    'Type',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: spacing * 0.33),
                  Wrap(
                    spacing: 15,
                    runSpacing: 10,
                    children: [
                      _buildTypeButton('Low'),
                      _buildTypeButton('Medium'),
                      _buildTypeButton('High'),
                    ],
                  ),
                  SizedBox(height: spacing * 1.33),
                  // Parameter inputs in grid
                  isSmallScreen
                      ? Column(
                          children: [
                            _buildParameterInput(
                              'Air Temperature',
                              'C',
                              _airTempController,
                            ),
                            SizedBox(height: spacing),
                            _buildParameterInput(
                              'Process Temperature',
                              'C',
                              _processTempController,
                            ),
                            SizedBox(height: spacing),
                            _buildParameterInput(
                              'Rotational Speed',
                              'rpm',
                              _rotationalSpeedController,
                            ),
                            SizedBox(height: spacing),
                            _buildParameterInput(
                              'Torque',
                              'Nm',
                              _torqueController,
                            ),
                            SizedBox(height: spacing),
                            _buildParameterInput(
                              'Tool wear',
                              'min',
                              _toolWearController,
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _buildParameterInput(
                                    'Air Temperature',
                                    'C',
                                    _airTempController,
                                  ),
                                ),
                                const SizedBox(width: 40),
                                Expanded(
                                  child: _buildParameterInput(
                                    'Process Temperature',
                                    'C',
                                    _processTempController,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildParameterInput(
                                    'Rotational Speed',
                                    'rpm',
                                    _rotationalSpeedController,
                                  ),
                                ),
                                const SizedBox(width: 40),
                                Expanded(
                                  child: _buildParameterInput(
                                    'Torque',
                                    'Nm',
                                    _torqueController,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing),
                            _buildParameterInput(
                              'Tool wear',
                              'min',
                              _toolWearController,
                            ),
                          ],
                        ),
                  SizedBox(height: spacing * 2),
                  // Predict button
                  Center(
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(
                        maxHeight: 200,
                      ),
                      padding: EdgeInsets.all(constraints.maxWidth < 600 ? 30 : 60),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0000FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: ElevatedButton(
                          onPressed: _handlePredict,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              horizontal: constraints.maxWidth < 600 ? 40 : 80,
                              vertical: constraints.maxWidth < 600 ? 18 : 25,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Text(
                            'Predict',
                            style: GoogleFonts.inter(
                              fontSize: constraints.maxWidth < 600 ? 18 : 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildModelButton(String model) {
    final isSelected = _selectedModel == model;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedModel = model;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0000FF) : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            model,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: Colors.white,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTypeButton(String type) {
    final isSelected = _selectedType == type;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0000FF) : const Color(0xFF1A1A1A),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          type,
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Colors.white,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildParameterInput(
    String label,
    String unit,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            suffixText: unit,
            suffixStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
            filled: true,
            fillColor: const Color(0xFF1A1A1A),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  void _handlePredict() {
    // Navigate to predictions result page with hardcoded predictions
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PredictionsResultPage(),
      ),
    );
  }
}
