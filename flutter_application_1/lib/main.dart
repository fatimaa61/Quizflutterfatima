import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftar Produk (URL)',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ProdukGridURLPage(),
    );
  }
}

class ProdukGridURLPage extends StatelessWidget {
  const ProdukGridURLPage({super.key});

  // Local images from assets folder
  final List<Map<String, dynamic>> produkList = const [
    {
      "nama": "Tas Wanita",
      "harga": 150000,
      "gambar": "assets/images/tas wanita.jpg",
      "isLocal": true
    },
    {
      "nama": "Sepatu Sneakers",
      "harga": 250000,
      "gambar": "assets/images/sepatu sneakers.jpg",
      "isLocal": true
    },
    {
      "nama": "Tas Ransel Biru",
      "harga": 200000,
      "gambar": "assets/images/tas ransel biru.jpg",
      "isLocal": true
    },
    {
      "nama": "Tas Ransel",
      "harga": 175000,
      "gambar": "assets/images/tas ransel.png",
      "isLocal": true
    },
  ];

  String _formatIdr(int value) => NumberFormat.currency(locale: 'id_ID', symbol: 'Rp', decimalDigits: 0).format(value);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Produk')),
      backgroundColor: Colors.grey[50],
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: LayoutBuilder(builder: (context, constraints) {
          final columns = constraints.maxWidth > 900 ? 4 : (constraints.maxWidth > 600 ? 3 : 2);
          return GridView.builder(
            itemCount: produkList.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final item = produkList[index];
              return _buildProductCard(context, item);
            },
          );
        }),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Map<String, dynamic> item) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Klik: ${item['nama']}'))),
        child: Ink(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withAlpha(20), blurRadius: 8, offset: const Offset(0, 6))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                child: Container(
                  height: 140,
                  width: double.infinity,
                  color: Colors.grey[100],
                  child: _buildImageWidget(item['gambar'], item['isLocal'] ?? false),
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(item['nama'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700), maxLines: 2, overflow: TextOverflow.ellipsis),
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Text(_formatIdr(item['harga'] as int), style: TextStyle(fontSize: 14, color: Colors.deepOrange[700], fontWeight: FontWeight.bold)),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Beli: ${item['nama']}'))),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    child: const Text('Beli', style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageWidget(String imagePath, bool isLocal) {
    if (!isLocal) {
      return Image.network(
        imagePath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stack) => const Icon(Icons.broken_image, size: 48, color: Colors.grey),
      );
    }

    if (imagePath.endsWith('.svg')) {
      return SvgPicture.asset(
        imagePath,
        fit: BoxFit.cover,
      );
    }

    return Image.asset(
      imagePath,
      fit: BoxFit.cover,
    );
  }
}
