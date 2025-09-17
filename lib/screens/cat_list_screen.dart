// file: lib/screens/cat_list_screen.dart

import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../cat_model.dart';
import 'add_cat_screen.dart';

class CatListScreen extends StatefulWidget {
  @override
  _CatListScreenState createState() => _CatListScreenState();
}

class _CatListScreenState extends State<CatListScreen> {
  late Future<List<Cat>> _catList;
  final dbHelper = DatabaseHelper();

  @override
  void initState() {
    super.initState();
    _refreshCatList();
  }

  void _refreshCatList() {
    setState(() {
      _catList = dbHelper.getCats();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cat Store 🐱'),
        backgroundColor: Colors.brown,
      ),
      body: FutureBuilder<List<Cat>>(
        future: _catList,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('ไม่มีข้อมูลแมวในตอนนี้'));
          }

          final cats = snapshot.data!;
          return ListView.builder(
            itemCount: cats.length,
            itemBuilder: (context, index) {
              final cat = cats[index];
              return Card(
                margin: EdgeInsets.all(8.0),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.brown[200],
                    child: Icon(Icons.pets, color: Colors.white),
                  ),
                  title: Text(cat.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${cat.breed}, อายุ ${cat.age} ปี'),
                  trailing: Text(
                    '฿${cat.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Colors.green[700],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onLongPress: () {
                    // ตัวอย่างการลบข้อมูล
                    dbHelper.deleteCat(cat.id!).then((_) => _refreshCatList());
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${cat.name} ถูกลบแล้ว')),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddCatScreen()),
          );
          _refreshCatList(); // รีเฟรชหน้าจอหลังกลับมาจากหน้าเพิ่ม
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.brown,
      ),
    );
  }
}