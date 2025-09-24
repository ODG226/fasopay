import 'package:flutter/material.dart';
import '../models/product.dart';
import '../helpers/database_helper.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _results = [];

  void _search() async {
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      final results = await DatabaseHelper.instance.searchProducts(query);
      setState(() {
        _results = results;
      });
    }
  }

  Widget _buildImage(String url) {
    return Image.network(
      url,
      width: 100,
      height: 100,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              labelText: 'Rechercher un produit',
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: _search,
              ),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: _results.isEmpty
              ? const Center(child: Text('Aucun résultat'))
              : ListView.builder(
                  itemCount: _results.length,
                  itemBuilder: (_, index) {
                    final p = _results[index];
                    return ListTile(
                      leading: _buildImage(p.imageUrl),
                      title: Text(p.title),
                      subtitle: Text(p.description),
                      trailing: Text('${p.price} FCFA'),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
