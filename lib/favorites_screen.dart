import 'package:flutter/material.dart';
import 'product_model.dart'; // تأكد من اسم ملف الموديل لديك

class FavoritesScreen extends StatelessWidget {
  final List<Product> favoriteProducts; // قائمة المنتجات المفلترة

  const FavoritesScreen({super.key, required this.favoriteProducts});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('قائمة مفضلاتي'),
      ),
      body: favoriteProducts.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border_rounded, size: 72, color: theme.colorScheme.primary.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              'لا توجد منتجات في المفضلات بعد',
              style: theme.textTheme.headlineMedium?.copyWith(color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: favoriteProducts.length,
        itemBuilder: (context, index) {
          final product = favoriteProducts[index];
          return Card(
            child: ListTile(
              leading: Image.network(
                product.image, // أو product.imageUrl حسب المتغير لديك
                width: 50,
                height: 50,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.image),
              ),
              title: Text(
                product.title, // أو product.name
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge,
              ),
              subtitle: Text(
                '\$${product.price}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.favorite_rounded, color: Colors.red),
            ),
          );
        },
      ),
    );
  }
}