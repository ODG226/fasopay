import 'package:flutter/material.dart';
import 'home_view.dart';
import 'login_view.dart';
import 'post_product_view.dart';
import 'register_view.dart';
import 'search_view.dart'; // <-- à ajouter

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<Widget> _views = const [
    HomeView(),
    PostProductView(),
    SearchView(),      // <-- ajouté ici
    LoginView(),
    RegisterView(),
  ];

  final List<String> _titles = [
    'FasoPay',
    'Poster une annonce',
    'Recherche',        // <-- ajouté ici
    'Connexion',
    'Créer un compte',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: false,
      ),
      body: _views[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        unselectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        selectedItemColor: const Color.fromARGB(255, 239, 97, 2),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.post_add), label: 'Poster'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Rechercher'), // <-- ajouté
          BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Connexion'),
        ],
      ),
    );
  }
}
