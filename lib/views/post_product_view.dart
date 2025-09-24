import 'dart:io';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../models/product.dart';
import '../helpers/database_helper.dart';
import '../helpers/file_helper.dart'; 
class PostProductView extends StatefulWidget {
  const PostProductView({super.key});

  @override
  State<PostProductView> createState() => _PostProductViewState();
}

class _PostProductViewState extends State<PostProductView> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _pickedImage = File(pickedFile.path);
      });
    }
  }

  Future<void> _publishProduct() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    final price = int.tryParse(_priceController.text.trim()) ?? 0;

    if (title.isEmpty || description.isEmpty || price <= 0 || _pickedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs correctement.')),
      );
      return;
    }

   
    final savedImagePath = await saveImageToLocalDirectory(_pickedImage!);

    final newProduct = Product(
      id: const Uuid().v4(),
      title: title,
      description: description,
      price: price,
      imageUrl: savedImagePath, 
    );

    await DatabaseHelper.instance.insertProduct(newProduct);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produit publié avec succès.')),
    );

    _titleController.clear();
    _descriptionController.clear();
    _priceController.clear();
    setState(() {
      _pickedImage = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(labelText: 'Titre du produit'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _descriptionController,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _priceController,
            decoration: const InputDecoration(labelText: 'Prix'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _pickImage,
            icon: const Icon(Icons.image),
            label: const Text("Choisir une image"),
          ),
          if (_pickedImage != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Image.file(_pickedImage!, height: 200, fit: BoxFit.cover),
            ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _publishProduct,
            child: const Text('Publier'),
          ),
        ],
      ),
    );
  }
}
