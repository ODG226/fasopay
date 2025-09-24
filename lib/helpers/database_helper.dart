import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/product.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  factory DatabaseHelper() => instance;
  static Database? _database;
  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('products.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products(
        id TEXT PRIMARY KEY,
        title TEXT,
        description TEXT,
        price INTEGER,
        imageUrl TEXT
      )
    ''');
  }

  Future<void> insertProduct(Product product) async {
  try {
    final db = await database;
    await db.insert('products', product.toMap());
    print("✅ Produit inséré : ${product.toMap()}");
  } catch (e) {
    print("❌ ERREUR insertProduct : $e");
    rethrow; // pour propager l'erreur vers l'appelant
  }
}

  Future<List<Product>> searchProducts(String query) async {
    final db = await database;
    final result = await db.query(
      'products',
      where: 'title LIKE ? OR description LIKE ?',
      whereArgs: ['%$query%', '%$query%'],
    );
    return result.map((e) => Product.fromMap(e)).toList();
  }
}
