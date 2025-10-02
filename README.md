# Product CRUD App

## หลักการทำ CRUD สำหรับ Firebase

### CREATE (สร้างข้อมูล)
การเพิ่มข้อมูลใหม่เข้าสู่ Firestore:
```dart
// เพิ่มข้อมูลสินค้าใหม่
Future<void> addProduct(Product product) async {
  await FirebaseFirestore.instance
      .collection('products') 
      .add(product.toMap());
}
```

วิธีการทำงานคิือ
- ใช้ `collection()` เพื่อเลือก collection ที่ต้องการ
- ใช้ `add()` เพื่อเพิ่มข้อมูลใหม่
- Firestore จะสร้าง document ID อัตโนมัติ

--- 

### READ (อ่านข้อมูล)
การดึงข้อมูลจาก Firestore แบบ Real-time:
```dart
// อ่านข้อมูลทั้งหมดแบบ Stream
Stream<List<Product>> getProducts() {
  return FirebaseFirestore.instance
      .collection('products')
      .snapshots()
      .map((snapshot) => snapshot.docs
          .map((doc) => Product.fromFirestore(doc))
          .toList());
}
```

วิธีการทำงานคือ
- ใช้ `snapshots()` เพื่อรับข้อมูลแบบ Real-time
- ใช้ `StreamBuilder` ในหน้า UI เพื่ออัปเดตอัตโนมัติ
- แปลงข้อมูลจาก DocumentSnapshot เป็น Object

---

### UPDATE (แก้ไขข้อมูล)
การแก้ไขข้อมูลที่มีอยู่ใน Firestore:
```dart
// แก้ไขข้อมูลสินค้า
Future<void> updateProduct(String id, Product product) async {
  await FirebaseFirestore.instance
      .collection('products')
      .doc(id)
      .update(product.toMap());
}
```

วิธีการทำงานคือ
- ต้องมี document ID ของข้อมูลที่ต้องการแก้ไข
- ใช้ `doc(id)` เพื่อเลือกเอกสารเฉพาะ
- ใช้ `update()` เพื่อแก้ไขเฉพาะฟิลด์ที่เปลี่ยนแปลง

---

### DELETE (ลบข้อมูล)
การลบข้อมูลออกจาก Firestore:
```dart
// ลบข้อมูลสินค้า
Future<void> deleteProduct(String id) async {
  await FirebaseFirestore.instance
      .collection('products')
      .doc(id)
      .delete();
}
```

วิธีการทำงานคือ
- ต้องมี document ID ของข้อมูลที่ต้องการลบ
- ใช้ `doc(id)` เพื่อเลือกเอกสารเฉพาะ
- ใช้ `delete()` เพื่อลบข้อมูลทั้งหมด

--- 

**Author** Tiradon Permpoonma 661103008