import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Volume UMS',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const VolumeCalculatorPage(),
    );
  }
}

class VolumeCalculatorPage extends StatefulWidget {
  const VolumeCalculatorPage({super.key});

  @override
  State<VolumeCalculatorPage> createState() => _VolumeCalculatorPageState();
}

class _VolumeCalculatorPageState extends State<VolumeCalculatorPage> {
  // Informasi Mahasiswa
  final String nama = "Zunaizah Zulfikar"; //
  final String nim = "L200239281"; //

  // Controller untuk input
  final TextEditingController _input1Controller = TextEditingController();
  final TextEditingController _input2Controller = TextEditingController();

  String _selectedShape = 'Kubus';
  double _result = 0;

  void _calculateVolume() {
    double val1 = double.tryParse(_input1Controller.text) ?? 0;
    double val2 = double.tryParse(_input2Controller.text) ?? 0;

    setState(() {
      if (_selectedShape == 'Kubus') {
        // Rumus: s^3
        _result = pow(val1, 3).toDouble();
      } else if (_selectedShape == 'Tabung') {
        // Rumus: pi * r^2 * t
        _result = pi * pow(val1, 2) * val2;
      } else if (_selectedShape == 'Bola') {
        // Rumus: 4/3 * pi * r^3
        _result = (4 / 3) * pi * pow(val1, 3);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalkulator Volume Bangun Ruang'),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Informasi Mahasiswa

            const SizedBox(height: 20),

            // Dropdown Pilih Bangun Ruang
            const Text("Pilih Bangun Ruang:", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            DropdownButton<String>(
              value: _selectedShape,
              isExpanded: true,
              items: <String>['Kubus', 'Tabung', 'Bola'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedShape = newValue!;
                  _result = 0;
                  _input1Controller.clear();
                  _input2Controller.clear();
                });
              },
            ),
            const SizedBox(height: 20),

            // Input Fields
            TextField(
              controller: _input1Controller,
              decoration: InputDecoration(
                labelText: _selectedShape == 'Kubus' ? 'Masukkan Sisi' : 'Masukkan Jari-jari (r)',
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            if (_selectedShape == 'Tabung') ...[
              const SizedBox(height: 15),
              TextField(
                controller: _input2Controller,
                decoration: const InputDecoration(
                  labelText: 'Masukkan Tinggi (t)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
            const SizedBox(height: 20),

            // Tombol Hitung
            ElevatedButton(
              onPressed: _calculateVolume,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
              ),
              child: const Text('HITUNG VOLUME', style: TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 30),

            // Tampilan Hasil
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                children: [
                  const Text("Hasil Perhitungan:", style: TextStyle(fontSize: 16)),
                  Text(
                    _result.toStringAsFixed(2),
                    style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.blue),
                  ),
                  Text("Volume $_selectedShape", style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}