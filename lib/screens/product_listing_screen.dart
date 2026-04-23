import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class ProductListingScreen extends StatelessWidget {
  final String categoryName;
  
  const ProductListingScreen({Key? key, required this.categoryName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dummy products just for demonstration
    final List<Product> dummyProducts = [
      Product(
        id: '1',
        name: 'Elegant Summer Dress',
        description: 'A beautiful flowy summer dress perfect for warm days.',
        price: 49.99,
        imageUrl: 'assets/images/casual_jacket.png',
        category: 'Dresses',
      ),
      Product(
        id: '2',
        name: 'Classic White Shirt',
        description: 'Essential white shirt for any wardrobe.',
        price: 34.50,
        imageUrl: 'assets/images/men_shirt.png',
        category: 'Tops',
      ),
      Product(
        id: '3',
        name: 'Denim Jacket',
        description: 'Vintage style denim jacket.',
        price: 89.00,
        imageUrl: 'assets/images/product.png',
        category: 'Tops',
      ),
      Product(
        id: '4',
        name: 'Linen Trousers',
        description: 'Comfortable linen trousers for everyday wear.',
        price: 55.00,
        imageUrl: 'assets/images/nike_airmax.png',
        category: 'Pants',
      ),
      Product(
        id: '5',
        name: 'Silk Scarf',
        description: 'Elegant silk accessory.',
        price: 25.00,
        imageUrl: 'assets/images/silk_scarf.png',
        category: 'Accessories',
      ),
      Product(
        id: '6',
        name: 'Leather Handbag',
        description: 'Premium quality leather bag.',
        price: 120.00,
        imageUrl: 'assets/images/summer_shirt.png',
        category: 'Accessories',
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: dummyProducts.length,
        itemBuilder: (context, index) {
          return ProductCard(product: dummyProducts[index]);
        },
      ),
    );
  }
}
