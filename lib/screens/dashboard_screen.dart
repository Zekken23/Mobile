import 'package:flutter/material.dart';

// Model sederhana untuk merepresentasikan data sepatu
class Shoe {
  final String name;
  final String brand;
  final String price;
  final String imageUrl;

  const Shoe({
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
  });
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Data dummy untuk sepatu
  final List<Shoe> shoes = const [
    Shoe(name: 'Nike Air Jordan 1', brand: 'Nike', price: 'Rp 2.850.000', imageUrl: 'lib/images/sepatu1.png'),
    Shoe(name: 'Adidas Samba OG', brand: 'Adidas', price: 'Rp 2.100.000', imageUrl: 'lib/images/sepatu2.png'),
    Shoe(name: 'New Balance 550', brand: 'New Balance', price: 'Rp 2.300.000', imageUrl: 'lib/images/sepatu3.png'),
    Shoe(name: 'Vans Old Skool', brand: 'Vans', price: 'Rp 950.000', imageUrl: 'lib/images/sepatu4.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false, // Menghilangkan tombol back
        title: const Text(
          'SEPATU.CULTURE',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- Bagian Welcome & Search Bar ---
          const Text(
            'Hello, Sneakerhead!',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Let\'s find your perfect pair',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          _buildSearchBar(),
          
          const SizedBox(height: 24),

          // --- Bagian Koleksi Terbaru ---
          _buildSectionTitle('New Arrivals'),
          const SizedBox(height: 12),
          SizedBox(
            height: 220,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: shoes.length,
              itemBuilder: (context, index) {
                return _buildShoeCard(shoes[index]);
              },
            ),
          ),

          const SizedBox(height: 24),

          // --- Bagian Semua Produk ---
          _buildSectionTitle('All Shoes'),
          const SizedBox(height: 12),
          GridView.builder(
            itemCount: shoes.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // Agar GridView bisa di-scroll oleh parent (ListView)
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, // 2 kolom
              childAspectRatio: 0.8,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemBuilder: (context, index) {
              return _buildShoeCard(shoes[index], isVertical: true);
            },
          ),
        ],
      ),
    );
  }

  // Widget untuk judul setiap seksi
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  // Widget untuk search bar
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const TextField(
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: Colors.grey),
          hintText: 'Search for shoes...',
          border: InputBorder.none,
        ),
      ),
    );
  }

  // Widget untuk kartu produk sepatu
  Widget _buildShoeCard(Shoe shoe, {bool isVertical = false}) {
    return Container(
      width: isVertical ? null : 160,
      margin: EdgeInsets.only(right: isVertical ? 0 : 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Center(
                child: Image.asset(shoe.imageUrl, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              shoe.brand,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
            Text(
              shoe.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              shoe.price,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}