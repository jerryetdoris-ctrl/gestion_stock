import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'inventory_screen.dart';
import '../services/database_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _totalStock = 0;
  Map<String, int> _counts = {};

  @override
  void initState() {
    super.initState();
    _loadAllStats();
  }

  void _loadAllStats() async {
    int total = await DBHelper.getTotalQuantity();
    int elec = await DBHelper.getCategoryCount("Électronique");
    int bur = await DBHelper.getCategoryCount("Bureautique");
    int mat = await DBHelper.getCategoryCount("Matériel");
    int cons = await DBHelper.getCategoryCount("Consommables");

    setState(() {
      _totalStock = total;
      _counts = {
        "Électronique": elec,
        "Bureautique": bur,
        "Matériel": mat,
        "Consommables": cons,
      };
    });
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sortir"),
        content: const Text("Voulez-vous vraiment quitter l'application ?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("NON")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => SystemNavigator.pop(),
            child: const Text("SORTIR", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("D-CLIC STOCK"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Header Stats
          Container(
            height: 160,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage('https://images.unsplash.com/photo-1586528116311-ad8dd3c8310d?q=80&w=1000&auto=format&fit=crop'),
                fit: BoxFit.cover),
            ),
            child: Container(
              color: Colors.black.withOpacity(0.6),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("STOCK TOTAL GLOBAL", style: TextStyle(color: Colors.white70)),
                  Text("$_totalStock", style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(15),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _buildMenuButton(context, "Électronique", Icons.laptop, Colors.blue),
                _buildMenuButton(context, "Bureautique", Icons.print, Colors.orange),
                _buildMenuButton(context, "Matériel", Icons.build, Colors.green),
                _buildMenuButton(context, "Consommables", Icons.kitchen, Colors.red),
              ],
            ),
          ),

          // Véritable bouton Sortir
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ElevatedButton.icon(
              onPressed: _showExitDialog,
              icon: const Icon(Icons.power_settings_new),
              label: const Text("SORTIR DE L'APPLICATION"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade100,
                foregroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
                side: BorderSide(color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(BuildContext context, String titre, IconData icon, Color color) {
    int count = _counts[titre] ?? 0;
    return InkWell(
      onTap: () async {
        await Navigator.push(context, MaterialPageRoute(builder: (context) => InventoryScreen(category: titre)));
        _loadAllStats();
      },
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: color.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 35, color: color),
            const SizedBox(height: 5),
            Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 5),
            // Compteur par rubrique
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)),
              child: Text("Stock: $count", style: const TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
