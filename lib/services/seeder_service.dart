import 'package:cloud_firestore/cloud_firestore.dart';

class SeederService {
  static final FirebaseFirestore _db = FirebaseFirestore.instance;

  static Future<void> seedProducts({bool force = false}) async {
    try {
      final productsCollection = _db.collection('products');
      final snapshot = await productsCollection.limit(1).get();

      // Agar data pehle se hai aur hum force nahi kar rahe, toh skip kar do
      if (snapshot.docs.isNotEmpty && !force) {
        print('✅ Database already has data. Skipping seeding.');
        return;
      }

      if (force) {
        print('🗑️ Clearing existing products for fresh seeding...');
        final allDocs = await productsCollection.get();
        for (var doc in allDocs.docs) {
          await doc.reference.delete();
        }
      }

      print('🚀 Seeding professional product data...');

      List<Map<String, dynamic>> products = [
        // SMARTPHONES
        {
          "name": "iPhone 15 Pro Max",
          "brand": "Apple",
          "category": "Smartphones",
          "price": 1199.0,
          "description": "Titanium design, A17 Pro chip, and the most powerful iPhone camera system ever.",
          "imageUrl": "https://images.unsplash.com/photo-1696446701796-da61225697cc?q=80&w=800",
          "rating": 4.9,
          "isFeatured": true
        },
        {
          "name": "Samsung Galaxy S24 Ultra",
          "brand": "Samsung",
          "category": "Smartphones",
          "price": 1299.0,
          "description": "AI-powered performance, 200MP camera, and built-in S Pen.",
          "imageUrl": "https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?q=80&w=800",
          "rating": 4.8,
          "isFeatured": true
        },
        {
          "name": "Google Pixel 8 Pro",
          "brand": "Google",
          "category": "Smartphones",
          "price": 999.0,
          "description": "The all-pro phone engineered by Google. It's sleek, sophisticated, and powerful.",
          "imageUrl": "https://images.unsplash.com/photo-1696603332150-f19b224e7724?q=80&w=800",
          "rating": 4.7,
          "isFeatured": false
        },
        // LAPTOPS
        {
          "name": "MacBook Pro M3 Max",
          "brand": "Apple",
          "category": "Laptops",
          "price": 3499.0,
          "description": "The world's best laptop for pro users, featuring the incredible M3 Max chip.",
          "imageUrl": "https://images.unsplash.com/photo-1517336714467-d13a23055324?q=80&w=800",
          "rating": 5.0,
          "isFeatured": true
        },
        {
          "name": "Dell XPS 15",
          "brand": "Dell",
          "category": "Laptops",
          "price": 1899.0,
          "description": "Stunning InfinityEdge display and high-performance internals for creators.",
          "imageUrl": "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?q=80&w=800",
          "rating": 4.7,
          "isFeatured": false
        },
        {
          "name": "ASUS ROG Zephyrus G14",
          "brand": "ASUS",
          "category": "Laptops",
          "price": 1599.0,
          "description": "Powerful gaming performance in a portable 14-inch chassis.",
          "imageUrl": "https://images.unsplash.com/photo-1588872657578-7efd3f1554d9?q=80&w=800",
          "rating": 4.8,
          "isFeatured": true
        },
        // AUDIO
        {
          "name": "Sony WH-1000XM5",
          "brand": "Sony",
          "category": "Audio",
          "price": 399.0,
          "description": "Leading noise cancellation and breathtaking sound quality.",
          "imageUrl": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?q=80&w=800",
          "rating": 4.8,
          "isFeatured": true
        },
        {
          "name": "Bose QuietComfort Ultra",
          "brand": "Bose",
          "category": "Audio",
          "price": 429.0,
          "description": "World-class noise cancellation, quieter than ever before. Breakthrough spatialized audio.",
          "imageUrl": "https://images.unsplash.com/photo-1546435770-a3e426ca472b?q=80&w=800",
          "rating": 4.9,
          "isFeatured": false
        },
        {
          "name": "AirPods Pro (2nd Gen)",
          "brand": "Apple",
          "category": "Audio",
          "price": 249.0,
          "description": "Active Noise Cancellation, Transparency mode, and personalized Spatial Audio.",
          "imageUrl": "https://images.unsplash.com/photo-1588423770574-010ce3f08556?q=80&w=800",
          "rating": 4.9,
          "isFeatured": true
        },
        // WATCHES
        {
          "name": "Apple Watch Ultra 2",
          "brand": "Apple",
          "category": "Watches",
          "price": 799.0,
          "description": "Rugged and capable. Crafted for the demands of endurance athletes and adventurers.",
          "imageUrl": "https://images.unsplash.com/photo-1544117518-30df578096a4?q=80&w=800",
          "rating": 4.8,
          "isFeatured": true
        },
        {
          "name": "Samsung Galaxy Watch 6",
          "brand": "Samsung",
          "category": "Watches",
          "price": 299.0,
          "description": "Advanced health tracking and a classic design with a slim rotating bezel.",
          "imageUrl": "https://images.unsplash.com/photo-1508685096489-77a5ad2ba674?q=80&w=800",
          "rating": 4.6,
          "isFeatured": false
        }
      ];

      for (var product in products) {
        await productsCollection.add(product);
      }
      print('✅ Seeding complete! ${products.length} products added.');
    } catch (e) {
      print('❌ Seeding error: $e');
    }
  }
}
