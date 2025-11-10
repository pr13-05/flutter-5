import 'package:flutter/material.dart';

void main() {
  runApp(const SmartAgricultureApp());
}

class SmartAgricultureApp extends StatelessWidget {
  const SmartAgricultureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CropInputScreen(),
    );
  }
}

// ------------------- SCREEN 1: INPUT -------------------

class CropInputScreen extends StatefulWidget {
  const CropInputScreen({super.key});

  @override
  State<CropInputScreen> createState() => _CropInputScreenState();
}

class _CropInputScreenState extends State<CropInputScreen> {
  final TextEditingController cropNameController = TextEditingController();
  final TextEditingController fieldIdController = TextEditingController();
  final TextEditingController reading1Controller = TextEditingController();
  final TextEditingController reading2Controller = TextEditingController();
  final TextEditingController reading3Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text(
          "Crop Input Screen",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildInputField("Crop Name", cropNameController),
              const SizedBox(height: 15),
              _buildInputField("Field ID", fieldIdController),
              const SizedBox(height: 15),
              _buildInputField("Soil Moisture (%)", reading1Controller),
              const SizedBox(height: 15),
              _buildInputField("Temperature (°C)", reading2Controller),
              const SizedBox(height: 15),
              _buildInputField("Humidity (%)", reading3Controller),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  if (cropNameController.text.isNotEmpty &&
                      fieldIdController.text.isNotEmpty &&
                      reading1Controller.text.isNotEmpty &&
                      reading2Controller.text.isNotEmpty &&
                      reading3Controller.text.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CropResultScreen(
                          cropName: cropNameController.text,
                          fieldId: fieldIdController.text,
                          reading1: double.parse(reading1Controller.text),
                          reading2: double.parse(reading2Controller.text),
                          reading3: double.parse(reading3Controller.text),
                        ),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text(
                  "Submit",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable input field
  Widget _buildInputField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      keyboardType:
          label.contains("°C") || label.contains("%") ? TextInputType.number : TextInputType.text,
    );
  }
}

// ------------------- SCREEN 2: RESULT -------------------

class CropResultScreen extends StatelessWidget {
  final String cropName;
  final String fieldId;
  final double reading1;
  final double reading2;
  final double reading3;

  const CropResultScreen({
    super.key,
    required this.cropName,
    required this.fieldId,
    required this.reading1,
    required this.reading2,
    required this.reading3,
  });

  @override
  Widget build(BuildContext context) {
    double total = reading1 + reading2 + reading3;
    double average = total / 3;
    double percentage = (average / 100) * 100;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      appBar: AppBar(
        backgroundColor: Colors.green.shade700,
        title: const Text(
          "Crop Result Screen",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard(
              icon: Icons.local_florist,
              title: "Crop",
              subtitle: "Name: $cropName\nField ID: $fieldId",
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              icon: Icons.sensors,
              title: "Sensor Readings",
              subtitle: "Soil Moisture: $reading1%\nTemperature: $reading2°C\nHumidity: $reading3%",
            ),
            const SizedBox(height: 15),
            _buildInfoCard(
              icon: Icons.analytics,
              title: "Results",
              subtitle:
                  "Total Score: ${total.toStringAsFixed(2)}\nAverage: ${average.toStringAsFixed(2)}\nEfficiency: ${percentage.toStringAsFixed(2)}%",
              color: Colors.green.shade50,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    Color? color,
  }) {
    return Card(
      color: color ?? Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, size: 35, color: Colors.green.shade700),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
      ),
    );
  }
}
