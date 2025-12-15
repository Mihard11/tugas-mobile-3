import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'BMI Calculator', home: BMICalculator());
  }
}

class BMICalculator extends StatefulWidget {
  @override
  _BMICalculatorState createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  String result = '';
  String gender = 'Laki-laki'; // default

  void calculateBMI() {
    double height = double.tryParse(heightController.text) ?? 0;
    double weight = double.tryParse(weightController.text) ?? 0;

    if (height > 0 && weight > 0) {
      double bmi = weight / ((height / 100) * (height / 100));
      setState(() {
        result = 'BMI: ${bmi.toStringAsFixed(2)}';
        if (gender == 'Laki-laki') {
          result += '\nKategori: ' + categorizeMale(bmi);
        } else {
          result += '\nKategori: ' + categorizeFemale(bmi);
        }
      });
    } else {
      setState(() {
        result = 'Masukkan tinggi dan berat dengan benar!';
      });
    }
  }

  void resetFields() {
    heightController.clear();
    weightController.clear();
    setState(() {
      result = '';
    });
  }

  String categorizeMale(double bmi) {
    if (bmi < 18.5) return 'Kurus';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Gemuk';
    return 'Obesitas';
  }

  String categorizeFemale(double bmi) {
    if (bmi < 18) return 'Kurus';
    if (bmi < 24) return 'Normal';
    if (bmi < 29) return 'Gemuk';
    return 'Obesitas';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('BMI Calculator')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Tinggi (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Berat (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            DropdownButton<String>(
              value: gender,
              items: <String>['Laki-laki', 'Perempuan']
                  .map(
                    (String value) =>
                        DropdownMenuItem(child: Text(value), value: value),
                  )
                  .toList(),
              onChanged: (String? value) {
                setState(() {
                  gender = value!;
                });
              },
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: calculateBMI, child: Text('Hitung')),
                ElevatedButton(
                  onPressed: resetFields,
                  child: Text('Reset'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              result,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
