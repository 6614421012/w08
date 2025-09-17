// file: lib/cat_model.dart

class Cat {
  final int? id;
  final String name;
  final String breed;
  final int age;
  final double price;

  Cat({
    this.id,
    required this.name,
    required this.breed,
    required this.age,
    required this.price,
  });

  // ฟังก์ชันสำหรับแปลงข้อมูลจาก Cat object เป็น Map (เพื่อบันทึกลง DB)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'breed': breed,
      'age': age,
      'price': price,
    };
  }

  // ฟังก์ชันสำหรับแปลงข้อมูลจาก Map (ที่ดึงมาจาก DB) เป็น Cat object
  factory Cat.fromMap(Map<String, dynamic> map) {
    return Cat(
      id: map['id'],
      name: map['name'],
      breed: map['breed'],
      age: map['age'],
      price: map['price'],
    );
  }
}