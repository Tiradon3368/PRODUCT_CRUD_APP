import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  String? id;
  String name; //? เเละ ! เเละ ??
  double price;
  String imageUrl;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  factory Product.fromFirestore(DocumentSnapshot doc) { // ดึงค่ามาเป็นจาก Firestore ที่เป็น Array เเล้วแปลงเป็น Object
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Product(
      id: doc.id,
      name: data['name'] ?? 'ไม่ระบุชื่อ', 
      price: data['price']?.toDouble() ?? 0.0, 
      imageUrl: data['imageUrl'] ?? 'nopic.png'
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
    };
  }
}