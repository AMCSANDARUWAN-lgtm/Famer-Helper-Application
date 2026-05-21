import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class FertilizerFormPage extends StatefulWidget {
  const FertilizerFormPage({super.key});

  @override
  State<FertilizerFormPage> createState() => _FertilizerFormPageState();
}

class _FertilizerFormPageState extends State<FertilizerFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _idController = TextEditingController();

  String? _selectedFertilizer;

  final List<String> fertilizers = ['ERP', 'TSP', 'Urea', 'Compost'];

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final String name = _nameController.text.trim();
      final String idNumber = _idController.text.trim();
      final double area = double.tryParse(_areaController.text.trim()) ?? 0.0;
      final String fertilizer = _selectedFertilizer!;
      final double fertilizerAmount = area * 50; // 50kg per hectare
      final Timestamp now = Timestamp.now();

      try {
        await FirebaseFirestore.instance
            .collection('fertilizer_applications')
            .add({
              'name': name,
              'area_hectares': area,
              'fertilizer': fertilizer,
              'id_number': idNumber,
              'fertilizer_amount_kg': fertilizerAmount,
              'applied_at': now,
            });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Form submitted and saved to Firebase!'),
          ),
        );

        _formKey.currentState!.reset();
        _nameController.clear();
        _areaController.clear();
        _idController.clear();
        setState(() {
          _selectedFertilizer = null;
        });
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to submit: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset('assets/formbg.jpg', fit: BoxFit.cover),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: const Text('Fertilizer Form'),
            backgroundColor: Colors.green.withOpacity(0.8),
            elevation: 0,
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        'Apply for Fertilizer Subsidy',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 3, 43, 4),
                        ),
                      ),
                      const SizedBox(height: 20),

                      _buildTextField(
                        controller: _nameController,
                        label: 'Farmer Name',
                        validatorMsg: 'Enter your name',
                      ),
                      const SizedBox(height: 16),

                      _buildTextField(
                        controller: _areaController,
                        label: 'Area (in hectares)',
                        keyboardType: TextInputType.number,
                        validatorMsg: 'Enter the area',
                      ),
                      const SizedBox(height: 16),

                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: 'Select Fertilizer',
                          border: OutlineInputBorder(),
                          filled: true,
                          fillColor: Colors.grey[200],
                        ),
                        value: _selectedFertilizer,
                        items: fertilizers
                            .map(
                              (fertilizer) => DropdownMenuItem(
                                value: fertilizer,
                                child: Text(fertilizer),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedFertilizer = value;
                          });
                        },
                        validator: (value) =>
                            value == null ? 'Select a fertilizer' : null,
                      ),
                      const SizedBox(height: 16),

                      _buildTextField(
                        controller: _idController,
                        label: 'ID Number',
                        validatorMsg: 'Enter your ID number',
                      ),
                      const SizedBox(height: 24),

                      ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Submit'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String validatorMsg,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        filled: true,
        fillColor: Colors.grey[200],
      ),
      validator: (value) => value!.isEmpty ? validatorMsg : null,
    );
  }
}
