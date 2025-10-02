import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:product_crud_app/classes/product.dart';
import 'package:product_crud_app/pages/product_form_page.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  Future<void> _showDeleteConfirmDialog(BuildContext context, String productId) async{
    return showDialog<void>(
      context: context, 
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('ยืนยันการลบข้อมูลสินค้า'),
          content: const Text('คุณต้องการลบสินค้านี้หรือไม่'),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              }, 
              child: const Text('ยกเลิก')
            ),
            TextButton(
              onPressed: () {
                // Delete Product
                FirebaseFirestore.instance.collection('products').doc(productId).delete();
                Navigator.of(context).pop();
              }, 
              child: Text('ลบข้อมูล')
            ),
          ],
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3.0,
      margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5.0),
      child: ListTile(
        leading: CircleAvatar(
          child: product.imageUrl.isNotEmpty 
          ? Image.network(
              product.imageUrl,
              fit: BoxFit.cover,
            )
          : const Icon(Icons.image, size: 40.0,),
        ),
        title: Text(product.name),
        subtitle: Text('ราคา: ฿${product.price.toStringAsFixed(2)} บาท'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ProductFormPage(product: product,)));
              }, 
              icon: Icon(Icons.edit, color: Colors.indigo,)
            ),
            IconButton(
              onPressed: () {
                _showDeleteConfirmDialog(context, product.id!);
              }, 
              icon: Icon(Icons.delete, color: Colors.red,)
            ),
          ],
        ),
      ),
    );
  }
}