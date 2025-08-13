import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_application_2/cart_page.dart' hide Product;
import 'package:flutter_application_2/chat_detail_page.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_application_2/models/product.dart';
import 'package:flutter_application_2/product_detail_page.dart';
//import 'package:flutter_application_6/cart_page.dart';
import 'package:flutter_application_2/profile_page.dart';

//import 'package:flutter_application_2/chat_list_page.dart';
//import 'package:flutter_application_2/widgets/category_card.dart';
//import 'package:flutter_application_2/widgets/product_card.dart';

// Halaman Utama Aplikasi Toko Online
class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _halamanAktif = 0;

  // Daftar produk (data contoh)
  final List<Map<String, String>> _produkList = [
    {
      'id': '1',
      'nama': 'Kaos Keren',
      'harga': 'Rp 50.000',
      'gambar': 'asset/image/tshirt.jpg',
      'deskripsi': 'Kaos dengan desain modern dan bahan nyaman.',
    },
    {
      'id': '2',
      'nama': 'Celana Jeans',
      'harga': 'Rp 150.000',
      'gambar': 'asset/image/jeans.jpg',
      'deskripsi': 'Celana jeans berkualitas tinggi dari denim premium.',
    },
    {
      'id': '3',
      'nama': 'Sepatu Sport',
      'harga': 'Rp 200.000',
      'gambar': 'asset/image/shoes.jpg',
      'deskripsi': 'Sepatu olahraga ringan dan nyaman.',
    },
    {
      'id': '4',
      'nama': 'Tas Sekolah',
      'harga': 'Rp 75.000',
      'gambar': 'asset/image/bag.jpeg',
      'deskripsi': 'Tas multifungsi dengan banyak kompartemen.',
    },
    {
      'id': '5',
      'nama': 'Jaket Hoodie',
      'harga': 'Rp 125.000',
      'gambar': 'asset/image/hoodie.jpeg',
      'deskripsi': 'Jaket hoodie hangat dan stylish.',
    },
    {
      'id': '6',
      'nama': 'Topi Baseball',
      'harga': 'Rp 35.000',
      'gambar': 'asset/image/cap.jpeg',
      'deskripsi': 'Topi klasik dengan desain minimalis.',
    },
  ];

  final List<Map<String, dynamic>> _kategoriList = [
    {'icon': Icons.flash_on, 'nama': 'Terlaris'},
    {'icon': Icons.new_releases, 'nama': 'Baru'},
    {'icon': Icons.local_offer, 'nama': 'Diskon'},
    {'icon': Icons.category, 'nama': 'Semua'},
  ];

  void _showCustomSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Toko Online Ku',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0288D1),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              _showCustomSnackBar('Fitur pencarian akan segera hadir!');
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartPage()),
              );
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian Kategori
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: const Text(
                'Kategori',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
            ),
            SizedBox(
              height: 100, // Tinggi untuk ListView kategori
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _kategoriList.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: const Color(0xFFE3F2FD),
                          child: Icon(
                            _kategoriList[index]['icon'] as IconData,
                            color: const Color(0xFF0277BD),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _kategoriList[index]['nama'],
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bagian Produk Terpopuler
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: const Text(
                'Produk Terpopuler',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF0D47A1),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(), // Menonaktifkan scroll GridView
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.7,
                ),
                itemCount: _produkList.length,
                itemBuilder: (context, index) {
                  final produk = _produkList[index];
                  return Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        final selectedProduct = Product(
                          name: produk['nama']!,
                          price: double.parse(
                            produk['harga']!.replaceAll(RegExp(r'[^0-9]'), ''),
                          ), // hapus Rp dan titik, ubah ke double
                          image: produk['gambar']!,
                          description: produk['deskripsi']!,
                          rating: 4.5,
                          id: produk['id']!, // bisa diubah sesuai data
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailPage(product: selectedProduct),
                          ),
                        );
                      },

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Image.asset(
                              produk['gambar']!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey.shade200,
                                  child: const Icon(
                                    Icons.image_not_supported,
                                    size: 50,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  produk['nama']!,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF0D47A1),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  produk['harga']!,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.green[700],
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            'Product added to cart',
                                          ),
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF0277BD),
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8,
                                      ),
                                    ),
                                    child: const Text(
                                      'Tambah ke Keranjang',
                                      style: TextStyle(fontSize: 12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _halamanAktif,
        selectedItemColor: const Color(0xFF0277BD),
        unselectedItemColor: Colors.grey[600],
        showUnselectedLabels: true,
        onTap: (index) {  
          setState(() {
            _halamanAktif = index;
          });

          String pesan = '';
          if (index == 0) {
            pesan = 'Anda di Halaman Beranda';
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ChatDetailPage()),
            );
            return;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
        ],
      ),
    );
  }

  void _showProductDetailDialog(
    BuildContext context,
    Map<String, String> produk,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          produk['nama']!,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF0D47A1),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    produk['gambar']!,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.shade200,
                        child: const Icon(
                          Icons.image_not_supported,
                          size: 80,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Harga: ${produk['harga']!}',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[700],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                produk['deskripsi']!,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Product added to cart')),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0277BD),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text('Beli Sekarang'),
          ),
        ],
      ),
    );
  }
}
