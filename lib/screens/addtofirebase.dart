import 'package:flutter/material.dart';
import 'package:flutter_application_7/function/addbasicitemstofirebase.dart';
import 'package:flutter_application_7/modalclass/Basicitems.dart';

class Addtofirebase extends StatefulWidget {
  const Addtofirebase({super.key});

  @override
  State<Addtofirebase> createState() => _AddtofirebaseState();
}

class _AddtofirebaseState extends State<Addtofirebase> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  bool isLoading = false;
  String? message;

  void submitItem() async {
    if (_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
      message = null;
    });
    try {
      final newitem = BasicItems(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        price: _priceController.text.trim(),
      );
      await addbasicitemstofirebase(newitem);
      _nameController.clear();
      _priceController.clear();
      message='Item "${newitem.name}" saved successfully!';
       setState(() {
      isLoading = false;
    });
    } catch (e) {
      message = 'Failed to save item: ${e.toString()}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add E-Learning Item'),
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Enter New Item Details (Modal Data)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),

              // Name Input
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Item Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a name.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Price Input
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                validator: (value) {
                  if (int.tryParse(value ?? '') == null) {
                    return 'Please enter a valid number.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Submission Button
              ElevatedButton.icon(
                onPressed: isLoading ? null : submitItem,
                icon: isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.cloud_upload),
                label: Text(
                  isLoading ? 'SAVING DATA...' : 'ADD ITEM TO FIREBASE',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Status Message
              if (message != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: message!.startsWith('SUCCESS')
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: message!.startsWith('SUCCESS')
                          ? Colors.green.shade400
                          : Colors.red.shade400,
                    ),
                  ),
                  child: Text(
                    message!,
                    style: TextStyle(
                      color: message!.startsWith('SUCCESS')
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
