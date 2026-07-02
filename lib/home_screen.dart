import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'product_model.dart';
import 'favorites_screen.dart'; // ✅ تم إضافة الاستدعاء لصفحة المفضلات

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // متغير لتخزين المنتجات المحملة محلياً لكي نتمكن من تصفيتها عند الانتقال لصفحة المفضلات
  List<Product> _cachedProducts = [];

  // دالة جلب البيانات من الـ API (طلب GET)
  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('https://fakestoreapi.com/products'));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<Product> products = data.map((item) => Product.fromJson(item)).toList();
      _cachedProducts = products; // حفظ النسخة محلياً للاستخدام في الفلترة
      return products;
    } else {
      throw Exception('فشل في تحميل المنتجات');
    }
  }

  // قائمة تخزين معرّفات المنتجات المفضلة محلياً
  final List<int> _favoritedIds = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المنتجات المتاحة'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_rounded, color: Colors.red),
            onPressed: () {
              // ✅ الفلترة الصحيحة: نأخذ فقط المنتجات المجلوبة التي يوجَد معرّفها في قائمة المفضلات
              final favList = _cachedProducts.where((p) => _favoritedIds.contains(p.id)).toList();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(favoriteProducts: favList),
                ),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Product>>(
        future: fetchProducts(),
        builder: (context, snapshot) {
          // 1. حالة الانتظار وتحميل البيانات
          if (snapshot.connectionState == ConnectionState.waiting && _cachedProducts.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. حالة حدوث خطأ
          else if (snapshot.hasError && _cachedProducts.isEmpty) {
            return Center(child: Text('حدث خطأ: ${snapshot.error}'));
          }

          // 3. عند توفر البيانات (سواء من الـ snapshot أو الكاش المحلي)
          final products = snapshot.hasData ? snapshot.data! : _cachedProducts;

          if (products.isNotEmpty) {
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                final isFavorite = _favoritedIds.contains(product.id);

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Image.network(
                      product.image,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('\$${product.price}'),
                    trailing: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : null,
                      ),
                      onPressed: () {
                        // تغيير حالة القلب وتحديث الواجهة باستخدام setState
                        setState(() {
                          if (isFavorite) {
                            _favoritedIds.remove(product.id);
                          } else {
                            _favoritedIds.add(product.id);
                          }
                        });
                      },
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('لا توجد بيانات'));
        },
      ),
    );
  }
}