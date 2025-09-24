import 'dart:io';
import 'package:flutter/material.dart';
import '../models/product.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  static final List<Product> products = [
    Product(
      id: '1',
      title: 'Toyota Corolla 2020',
      description: 'Très bon état, faible kilométrage.',
      price: 5500000,
      imageUrl: 'https://th.bing.com/th/id/OIP.omD0emcbBAxZPP6n_MqDaQHaD4?cb=iwp2&rs=1&pid=ImgDetMain',
    ),
    Product(
      id: '2',
      title: 'Pneu 195/65 R15',
      description: 'Pneu neuf de qualité supérieure.',
    price: 30000,
    imageUrl: '../assets/mouton.jpg',
    ),
  ];

  Future<Widget> _loadImage(String imagePath) async {
    try {
      if (imagePath.startsWith('http')) {
        return Image.network(
          imagePath,
          width: double.infinity,
          height: 200,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
        );
      } else {
        final file = File(imagePath);
        final exists = await file.exists();
        
        if (exists) {
          return Image.file(
            file,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _buildErrorWidget(),
          );
        } else {
          return _buildErrorWidget();
        }
      }
    } catch (e) {
      return _buildErrorWidget();
    }
  }

  Widget _buildErrorWidget() {
    return Container(
      height: 200,
      color: Colors.grey[300],
      child: const Center(
        child: Icon(Icons.broken_image, size: 50, color: Colors.grey),
      ),
    );
  }

  void _showImageDialog(BuildContext context, String imagePath) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        child: FutureBuilder<Widget>(
          future: _loadImage(imagePath),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            return snapshot.data ?? _buildErrorWidget();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return GestureDetector(
          onTap: () => _showImageDialog(context, product.imageUrl),
          child: Card(
            margin: const EdgeInsets.all(10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  child: FutureBuilder<Widget>(
                    future: _loadImage(product.imageUrl),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Container(
                          height: 200,
                          color: Colors.grey[200],
                          child: const Center(child: CircularProgressIndicator()),
                        );
                      }
                      return snapshot.data ?? _buildErrorWidget();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      Text(product.description),
                      const SizedBox(height: 5),
                      Text('${product.price.toStringAsFixed(0)} FCFA',
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                      const SizedBox(height: 10),
                      ElevatedButton.icon(
                        onPressed: () => _showOrderForm(context, product),
                        icon: const Icon(Icons.shopping_cart),
                        label: const Text('Commander'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ignore: camel_case_types
class _showOrderForm {
  _showOrderForm(BuildContext context, Product product);
}
