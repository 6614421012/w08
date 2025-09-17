// file: lib/screens/add_cat_screen.dart

import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../cat_model.dart';

class AddCatScreen extends StatefulWidget {
  @override
  _AddCatScreenState createState() => _AddCatScreenState();
}

class _AddCatScreenState extends State<AddCatScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _ageController = TextEditingController();
  final _priceController = TextEditingController();
  final dbHelper = DatabaseHelper();

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _ageController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _saveCat() async {
    if (_formKey.currentState!.validate()) {
      final newCat = Cat(
        name: _nameController.text,
        breed: _breedController.text,
        age: int.parse(_ageController.text),
        price: double.parse(_priceController.text),
      );

      await dbHelper.insertCat(newCat);
      Navigator.pop(context); // กลับไปหน้าก่อนหน้า
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('เพิ่มข้อมูลแมว'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'ชื่อแมว'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกชื่อแมว';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _breedController,
                decoration: InputDecoration(labelText: 'สายพันธุ์'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกสายพันธุ์';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _ageController,
                decoration: InputDecoration(labelText: 'อายุ (ปี)'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty || int.tryParse(value) == null) {
                    return 'กรุณากรอกอายุเป็นตัวเลข';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _priceController,
                decoration: InputDecoration(labelText: 'ราคา (บาท)'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty || double.tryParse(value) == null) {
                    return 'กรุณากรอกราคาเป็นตัวเลข';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveCat,
                child: Text('บันทึกข้อมูล'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
              ),
            ],
          ),
        ),
      ),
    );
  }
}