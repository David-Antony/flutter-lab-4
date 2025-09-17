import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _ageController = TextEditingController();

  String _selectedGender = 'Male';
  String _result = "";

  void _calculateBmi() {
    if (_formKey.currentState!.validate()) {
      final height = double.parse(_heightController.text) / 100;
      final weight = double.parse(_weightController.text);
      final age = int.parse(_ageController.text);
      final bmi = weight / (height * height);

      String status;
      if (bmi < 18.5) {
        status = "Underweight";
      } else if (bmi < 25) {
        status = "Normal weight";
      } else if (bmi < 30) {
        status = "Overweight";
      } else {
        status = "Obese";
      }

      setState(() {
        _result =
            "Age: $age\nGender: $_selectedGender\nBMI: ${bmi.toStringAsFixed(2)}\nStatus: $status";
      });
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Widget buildNumberField(
          TextEditingController controller, String label, bool isInt) =>
      TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
        validator: (value) {
          if (value == null || value.isEmpty) return 'Please enter $label';
          if (isInt) {
            if (int.tryParse(value) == null || int.parse(value) <= 0) return 'Enter a valid positive integer';
          } else {
            if (double.tryParse(value) == null || double.parse(value) <= 0) return 'Enter a valid positive number';
          }
          return null;
        },
      );

  Widget buildGenderRadio(String gender) => ListTile(
        title: Text(gender),
        leading: Radio<String>(
          value: gender,
          groupValue: _selectedGender,
          onChanged: (value) => setState(() => _selectedGender = value!),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      // Replace the old centered counter UI with the BMI calculator form and result display
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              buildNumberField(_heightController, 'Height (cm)', false),
              const SizedBox(height: 15),
              buildNumberField(_weightController, 'Weight (kg)', false),
              const SizedBox(height: 15),
              buildNumberField(_ageController, 'Age', true),
              const SizedBox(height: 15),
              Row(
                children: [
                  const Text('Gender: '),
                  Expanded(child: buildGenderRadio('Male')),
                  Expanded(child: buildGenderRadio('Female')),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _calculateBmi,
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 172, 155, 202)),
                child: const Text('Calculate BMI'),
              ),
              const SizedBox(height: 20),
              Text(_result, style: const TextStyle(fontSize: 18)),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // if you want to keep original increment counter functionality add here,
          // or leave empty or remove as needed
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
