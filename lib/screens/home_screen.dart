import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();

  // Text input controllers for continuous values
  final Map<String, TextEditingController> textControllers = {
    for (var field in ['age', 'trestbps', 'chol', 'thalach', 'oldpeak'])
      field: TextEditingController()
  };

  // Categorical dropdown values
  final Map<String, dynamic> dropdownValues = {
    'sex': null,
    'cp': null,
    'fbs': null,
    'restecg': null,
    'exang': null,
    'slope': null,
    'ca': null,
    'thal': null,
  };

  // Dropdown options with value + label
  final Map<String, List<Map<String, dynamic>>> dropdownOptions = {
    'sex': [
      {'label': 'Female (0)', 'value': 0},
      {'label': 'Male (1)', 'value': 1},
    ],
    'cp': [
      {'label': 'Typical Angina (0)', 'value': 0},
      {'label': 'Atypical Angina (1)', 'value': 1},
      {'label': 'Non-anginal Pain (2)', 'value': 2},
      {'label': 'Asymptomatic (3)', 'value': 3},
    ],
    'fbs': [
      {'label': 'No (0)', 'value': 0},
      {'label': 'Yes (1)', 'value': 1},
    ],
    'restecg': [
      {'label': 'Normal (0)', 'value': 0},
      {'label': 'ST-T Abnormality (1)', 'value': 1},
      {'label': 'Left Ventricular Hypertrophy (2)', 'value': 2},
    ],
    'exang': [
      {'label': 'No (0)', 'value': 0},
      {'label': 'Yes (1)', 'value': 1},
    ],
    'slope': [
      {'label': 'Upsloping (0)', 'value': 0},
      {'label': 'Flat (1)', 'value': 1},
      {'label': 'Downsloping (2)', 'value': 2},
    ],
    'ca': [
      {'label': '0', 'value': 0},
      {'label': '1', 'value': 1},
      {'label': '2', 'value': 2},
      {'label': '3', 'value': 3},
    ],
    'thal': [
      {'label': 'Normal (1)', 'value': 1},
      {'label': 'Fixed Defect (2)', 'value': 2},
      {'label': 'Reversible Defect (3)', 'value': 3},
    ],
  };

  void _submitForm() async {
    if (_formKey.currentState!.validate() &&
        !dropdownValues.values.any((value) => value == null)) {
      final inputData = <String, double>{};

      textControllers.forEach((key, controller) {
        inputData[key] = double.parse(controller.text);
      });

      dropdownValues.forEach((key, value) {
        inputData[key] = value.toDouble();
      });

      final prediction = await ApiService.predict(inputData);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(result: prediction),
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF4DB6AC), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        title: const Text('Heart Disease Prediction'),
        backgroundColor: const Color(0xFF81C784),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Numeric input fields
              ...textControllers.entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: TextFormField(
                    controller: entry.value,
                    decoration: _inputDecoration(entry.key),
                    keyboardType: TextInputType.number,
                    validator: (value) =>
                        value!.isEmpty ? 'Enter ${entry.key}' : null,
                  ),
                ),
              ),

              // Dropdown fields
              ...dropdownValues.entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: DropdownButtonFormField(
                    value: entry.value,
                    decoration: _inputDecoration(entry.key),
                    items: dropdownOptions[entry.key]!
                        .map((opt) => DropdownMenuItem(
                              value: opt['value'],
                              child: Text(opt['label']),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        dropdownValues[entry.key] = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? 'Select ${entry.key}' : null,
                  ),
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4DB6AC),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: const Text('Predict'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
