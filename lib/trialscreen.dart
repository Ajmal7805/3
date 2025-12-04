// --- UI IMPLEMENTATION ---

import 'package:flutter/material.dart';
import 'package:flutter_application_7/function/addbasicitemstofirebase.dart';
import 'package:flutter_application_7/modalclass/Basicitems.dart';

class ItemSubmissionForm extends StatefulWidget {
  const ItemSubmissionForm({super.key});

  @override
  State<ItemSubmissionForm> createState() => _ItemSubmissionFormState();
}

class _ItemSubmissionFormState extends State<ItemSubmissionForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();

  bool _isLoading = false;
  String? _message;

  Future<void> _submitItem() async {
    // 1. Validate the form inputs
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _message = null;
    });

    try {
      // 2. Create the Dart Modal Object
      final newItem = BasicItems(
        // For ID, we use a simple timestamp, but you might use UUID in production
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        // Convert price text to double
        price:_priceController.text.trim(), 
      );

      // 3. Call the Firebase interaction function
      await addbasicitemstofirebase(newItem);

      // 4. Handle success
      _nameController.clear();
      _priceController.clear();
      _message = 'Item "${newItem.name}" saved successfully!';

    } catch (e) {
      // 5. Handle error
      _message = 'Failed to save item: ${e.toString()}';
      print(e);
      
    } finally {
      // 6. Update UI state to stop loading
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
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
                onPressed: _isLoading ? null : _submitItem,
                icon: _isLoading 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.cloud_upload),
                label: Text(_isLoading ? 'SAVING DATA...' : 'ADD ITEM TO FIREBASE'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),

              // Status Message
              if (_message != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _message!.startsWith('SUCCESS') ? Colors.green.shade100 : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: _message!.startsWith('SUCCESS') ? Colors.green.shade400 : Colors.red.shade400),
                  ),
                  child: Text(
                    _message!,
                    style: TextStyle(
                      color: _message!.startsWith('SUCCESS') ? Colors.green.shade800 : Colors.red.shade800,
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