import 'package:flutter/material.dart';

/// ProfilePage - Halaman profil pelanggan coffee shop dengan desain modern
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Profil Saya', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
            child: const Icon(Icons.arrow_back, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildStats(),
            const SizedBox(height: 20),
            _buildInfo(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // Header dengan gradient, foto profil, nama, dan badge member
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 100, 24, 32),
      decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.brown[800]!, Colors.brown[600]!])),
      child: Column(
        children: [
          // Avatar dengan gradient border dan shadow
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.brown[300]!, Colors.brown[100]!]),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
            ),
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
              child: CircleAvatar(radius: 55, backgroundColor: Colors.brown[100], child: Icon(Icons.person, size: 65, color: Colors.brown[700])),
            ),
          ),
          const SizedBox(height: 20),
          const Text('M. Rifqi Munadi', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 0.5)),
          const SizedBox(height: 8),
          // Badge Gold Member
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.workspace_premium, color: Colors.amber[300], size: 18), const SizedBox(width: 8), const Text('Gold Member', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500))]),
          ),
        ],
      ),
    );
  }

  // Statistik: Pesanan, Poin, Favorit
  Widget _buildStats() {
    final stats = [
      {'label': 'Pesanan', 'value': '47', 'icon': Icons.shopping_bag, 'color': Colors.blue},
      {'label': 'Poin', 'value': '1,250', 'icon': Icons.stars, 'color': Colors.amber},
      {'label': 'Favorit', 'value': '8', 'icon': Icons.favorite, 'color': Colors.red},
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: stats.map((s) => Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 6),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]),
            child: Column(children: [Icon(s['icon'] as IconData, color: s['color'] as Color, size: 28), const SizedBox(height: 8), Text(s['value'] as String, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text(s['label'] as String, style: TextStyle(fontSize: 12, color: Colors.grey[600]))]),
          ),
        )).toList(),
      ),
    );
  }

  // Informasi akun: telepon, email, alamat, member sejak
  Widget _buildInfo() {
    final infos = [
      {'icon': Icons.phone_outlined, 'label': 'Nomor Telepon', 'value': '+62 812-3456-7890', 'color': Colors.green},
      {'icon': Icons.email_outlined, 'label': 'Email', 'value': 'rifqi.munadi@email.com', 'color': Colors.red},
      {'icon': Icons.location_on_outlined, 'label': 'Alamat', 'value': 'Jl. Soemantri Brojonegoro No.1, Bandar Lampung', 'color': Colors.blue},
      {'icon': Icons.calendar_today_outlined, 'label': 'Member Sejak', 'value': 'Januari 2023', 'color': Colors.purple},
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Informasi Akun', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[800])),
          const SizedBox(height: 16),
          ...infos.map((i) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey[200]!), boxShadow: [BoxShadow(color: (i['color'] as Color).withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 4))]),
              child: Row(
                children: [
                  Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(gradient: LinearGradient(colors: [(i['color'] as Color).withOpacity(0.2), (i['color'] as Color).withOpacity(0.1)]), borderRadius: BorderRadius.circular(12)), child: Icon(i['icon'] as IconData, color: i['color'] as Color, size: 24)),
                  const SizedBox(width: 16),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(i['label'] as String, style: TextStyle(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)), const SizedBox(height: 4), Text(i['value'] as String, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold))])),
                  Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }


}