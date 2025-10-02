import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:product_crud_app/classes/product.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product;

  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _priceController;
  late final TextEditingController _imageUrlController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _nameController = TextEditingController(text: widget.product?.name ?? '');
    _priceController = TextEditingController(text: widget.product?.price.toString() ?? '');
    _imageUrlController = TextEditingController(text: widget.product?.imageUrl ?? '');
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _nameController.dispose();
    _priceController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  void _saveProduct() async{
    if (_formKey.currentState!.validate()) {
      final newProduct = Product(
        name: _nameController.text,
        price: double.tryParse(_priceController.text) ?? 0.0, 
        imageUrl: _imageUrlController.text
      );
      // Add to Firebase
      final collection = FirebaseFirestore.instance.collection('products');
      if (widget.product == null) { //add product
        await collection.add(newProduct.toJson());
      }else {
        await collection.doc(widget.product!.id).update(newProduct.toJson());
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'เพิ่มสินค้า' : 'แก้ไขข้อมูลสินค้า'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: <Widget>[
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'ชื่อสินค้า'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาใส่ชื่อสินค้า';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'ราคาสินค้า'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาใส่ราคาสินค้า';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณาใส่ราคาที่ถูกต้อง';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(labelText: 'URL รูปภาพ'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาใส่รูปภาพสินค้า';
                  }
                  return null;
                }
              ),
              const SizedBox(height: 20.0,),
              ElevatedButton(
                onPressed: _saveProduct, 
                child: Text(widget.product == null ? 'เพิ่มสินค้า' : 'บันทึกการแก้ไข')
              ),
            ],
          ),
        ),
      ),
    );
  }
}