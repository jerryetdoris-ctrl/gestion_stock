import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/product.dart';

class DBHelper {
  static Database? _database;

  // Getter pour la base de données (Singleton)
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // Initialisation de la base de données
  static Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'inventory_final_v5.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE products(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, quantity INTEGER, category TEXT)',
        );
      },
    );
  }

  // --- OPÉRATIONS CRUD ---

  // Ajouter un produit
  static Future<int> insertProduct(Product p) async {
    final db = await database;
    return await db.insert('products', p.toMap());
  }

  // Récupérer les produits d'une catégorie spécifique
  static Future<List<Product>> getProductsByCategory(String category) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'products',
      where: 'category = ?',
      whereArgs: [category],
    );
    return maps.map((e) => Product.fromMap(e)).toList();
  }

  // Modifier un produit existant
  static Future<int> updateProduct(Product p) async {
    final db = await database;
    return await db.update(
      'products',
      p.toMap(),
      where: 'id = ?',
      whereArgs: [p.id],
    );
  }

  // Supprimer un produit
  static Future<int> deleteProduct(int id) async {
    final db = await database;
    return await db.delete('products', where: 'id = ?', whereArgs: [id]);
  }

  // --- STATISTIQUES ---

  // Compter le stock total de TOUTE l'application
  static Future<int> getTotalQuantity() async {
    final db = await database;
    final result = await db.rawQuery('SELECT SUM(quantity) as total FROM products');
    if (result.first['total'] != null) {
      return int.parse(result.first['total'].toString());
    }
    return 0;
  }

  // Compter le stock pour une RUBRIQUE PRÉCISE 
  static Future<int> getCategoryCount(String category) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(quantity) as total FROM products WHERE category = ?',
      [category],
    );
    if (result.first['total'] != null) {
      return int.parse(result.first['total'].toString());
    }
    return 0;
  }
}
