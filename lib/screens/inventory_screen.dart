import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/database_helper.dart';

class InventoryScreen extends StatefulWidget {
  final String category;
  const InventoryScreen({super.key, required this.category});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<Product> _products = [];

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() async {
    final data = await DBHelper.getProductsByCategory(widget.category);
    setState(() => _products = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category), // Nom de la rubrique
        centerTitle: true, // Titre centré
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
      ),
      body: _products.isEmpty
          ? Center(child: Text("Aucun article en ${widget.category}"))
          : ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: _products.length,
              itemBuilder: (ctx, i) {
                final p = _products[i];
                return Card(
                  elevation: 3,
                  child: ListTile(
                    leading: CircleAvatar(child: Text("${p.quantity}")),
                    title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showForm(p),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _confirmDelete(p.id!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(null),
        child: const Icon(Icons.add),
      ),
    );
  }

  //  fonctions _confirmDelete 
  void _confirmDelete(int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Supprimer ?"),
        content: const Text("Voulez-vous vraiment retirer cet article ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("NON")),
          ElevatedButton(onPressed: () async { await DBHelper.deleteProduct(id); Navigator.pop(ctx); _refresh(); }, child: const Text("OUI")),
        ],
      ),
    );
  }

  void _showForm(Product? product) {
    final n = TextEditingController(text: product?.name ?? "");
    final q = TextEditingController(text: product?.quantity.toString() ?? "");
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(product == null ? "Ajouter : ${widget.category}" : "Modifier"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: n, decoration: const InputDecoration(labelText: "Nom de l'objet")),
            TextField(controller: q, decoration: const InputDecoration(labelText: "Quantité"), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () async {
              if (product == null) {
                await DBHelper.insertProduct(Product(name: n.text, quantity: int.parse(q.text), category: widget.category));
              } else {
                product.name = n.text; product.quantity = int.parse(q.text);
                await DBHelper.updateProduct(product);
              }
              Navigator.pop(ctx); _refresh();
            },
            child: const Text("ENREGISTRER"),
          )
        ],
      ),
    );
  }
}
