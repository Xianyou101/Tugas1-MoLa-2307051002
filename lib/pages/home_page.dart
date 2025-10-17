import 'package:flutter/material.dart';

/// HomePage - Halaman utama dengan grid menu kopi 2 kolom
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Data menu kopi
  List<Map<String, String>> get coffees => const [
        {'name': 'Espresso', 'price': 'Rp 18.000', 'image': 'assets/coffees/espresso.jpg'},
        {'name': 'Cappuccino', 'price': 'Rp 22.000', 'image': 'assets/coffees/cappuccino.jpg'},
        {'name': 'Latte', 'price': 'Rp 25.000', 'image': 'assets/coffees/latte.jpg'},
        {'name': 'Americano', 'price': 'Rp 20.000', 'image': 'assets/coffees/americano.jpg'},
        {'name': 'Mochaccino', 'price': 'Rp 24.000', 'image': 'assets/coffees/mochaccino.jpg'},
        {'name': 'Macchiato', 'price': 'Rp 23.000', 'image': 'assets/coffees/macchiato.jpg'},
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      // AppBar dengan logo dan action buttons
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.brown[800],
        title: Row(
          children: [
            Icon(Icons.coffee, color: Colors.brown[100], size: 24),
            const SizedBox(width: 8),
            const Text('Coffee Time', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          ],
        ),
        actions: [
          // Tombol Profil
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(color: Colors.brown[600], borderRadius: BorderRadius.circular(8)),
            child: IconButton(icon: const Icon(Icons.person_rounded), onPressed: () => Navigator.pushNamed(context, '/profile')),
          ),
          // Tombol Logout
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(color: Colors.red[700], borderRadius: BorderRadius.circular(8)),
            child: IconButton(icon: const Icon(Icons.logout_rounded), onPressed: () => _showLogoutDialog(context)),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          _buildMenuLabel(),
          _buildCoffeeGrid(),
        ],
      ),
    );
  }

  // Header dengan greeting dan judul
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: Colors.brown[800],
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.wb_sunny_outlined, color: Colors.amber[300], size: 20),
              const SizedBox(width: 8),
              Text('Selamat Datang Kembali', style: TextStyle(color: Colors.brown[100], fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 6),
          const Text('Pilih Kopi Favoritmu', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
        ],
      ),
    );
  }

  // Label Menu Kopi
  Widget _buildMenuLabel() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Text('Menu Kopi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey[800])),
    );
  }

  // Grid menu kopi 2 kolom
  Widget _buildCoffeeGrid() {
    return Expanded(
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.72,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        itemCount: coffees.length,
        itemBuilder: (context, index) => _buildCoffeeCard(coffees[index]),
      ),
    );
  }

  // Card kopi individual
  Widget _buildCoffeeCard(Map<String, String> coffee) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar kopi dengan icon favorit
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.asset(
                    coffee['image']!,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.brown[100],
                      child: Center(child: Icon(Icons.coffee, size: 60, color: Colors.brown[300])),
                    ),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 4)]),
                    child: Icon(Icons.favorite_border, size: 18, color: Colors.brown[700]),
                  ),
                ),
              ],
            ),
          ),
          // Nama, harga, dan tombol add
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(coffee['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(coffee['price']!, style: TextStyle(fontSize: 15, color: Colors.brown[800], fontWeight: FontWeight.bold)),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(color: Colors.brown[800], borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Dialog konfirmasi logout
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red[700]),
            child: const Text('Keluar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}