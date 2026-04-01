import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(debugShowCheckedModeBanner: false, home: KatalogProduk()));
}

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String rating;
  final String city;
  final String sold;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.city,
    required this.sold,
  });
}

class KatalogProduk extends StatelessWidget {
  KatalogProduk({super.key});

  final List<Product> products = [
    Product(
      id: '1',
      name: 'Kamera Retro',
      description: 'Kamera analog vintage mulus',
      price: 1500000,
      imageUrl: 'https://picsum.photos/id/43/400/400',
      rating: '4.8',
      city: 'Jakarta Selatan',
      sold: '1.2rb',
    ),
    Product(
      id: '2',
      name: 'Sepatu Kasual',
      description: 'Sneakers putih nyaman dipakai',
      price: 250000,
      imageUrl: 'https://picsum.photos/id/21/400/400',
      rating: '4.5',
      city: 'Bandung',
      sold: '850',
    ),
    Product(
      id: '3',
      name: 'Kopi Arabika',
      description: 'Biji kopi pilihan kualitas ekspor',
      price: 135000,
      imageUrl: 'https://picsum.photos/id/42/400/400',
      rating: '4.9',
      city: 'Aceh Tengah',
      sold: '3.4rb',
    ),
    Product(
      id: '4',
      name: 'Mesin Tik',
      description: 'Mesin tik klasik masih berfungsi',
      price: 450000,
      imageUrl: 'https://picsum.photos/id/60/400/400',
      rating: '4.7',
      city: 'Yogyakarta',
      sold: '124',
    ),
    Product(
      id: '5',
      name: 'Kacamata Hitam',
      description: 'Polarized sunglasses anti UV',
      price: 150000,
      imageUrl: 'https://picsum.photos/id/64/400/400',
      rating: '4.6',
      city: 'Surabaya',
      sold: '2.1rb',
    ),
    Product(
      id: '6',
      name: 'Smartwatch',
      description: 'Jam tangan pintar tahan air',
      price: 650000,
      imageUrl: 'https://picsum.photos/id/175/400/400',
      rating: '4.8',
      city: 'Tangerang',
      sold: '900',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Katalog Produk',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 1.0,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFE2E2E2), Color(0xFFC9D6FF)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.53,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                return GlassProductCard(product: products[index]);
              },
            ),
          ),
        ),
      ),
    );
  }
}

class GlassProductCard extends StatelessWidget {
  final Product product;

  const GlassProductCard({super.key, required this.product});

  String formatHarga(double harga) {
    return harga
        .toStringAsFixed(0)
        .replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]}.',
        );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20.0, sigmaY: 20.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.45),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.8),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 4,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    product.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        color: Colors.white.withOpacity(0.5),
                        child: const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black26,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey.withOpacity(0.2),
                        child: const Icon(
                          Icons.broken_image,
                          color: Colors.black45,
                        ),
                      );
                    },
                  ),
                ),
              ),

              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Text(
                        product.description,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                          height: 1.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      Text(
                        'Rp ${formatHarga(product.price)}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Colors.black87,
                        ),
                      ),

                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: Colors.black54,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              product.city,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Colors.black54,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          const Icon(
                            Icons.star_rounded,
                            size: 15,
                            color: Colors.orangeAccent,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            product.rating,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            '•',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black26,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '${product.sold} terjual',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Colors.black54,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
