import 'package:flutter/material.dart';

/// العملة المستخدمة بكل التطبيق
const String kCurrency = 'JOD';

class Product {
  final String id;
  // قابلة للتعديل من لوحة الشركة (Edit product)
  String name, category;
  double price;
  IconData icon;
  int stock; // الكمية المتوفرة

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
    this.stock = 10,
  });
}

/// بضاعة المتجر — مشتركة بين المتجر (اليوزر) ولوحة الشركة.
class StoreData extends ChangeNotifier {
  final List<Product> items = [
    Product(id: 'p1', name: 'Car Battery 70Ah', category: 'Auto', price: 89, icon: Icons.directions_car_outlined, stock: 12),
    Product(id: 'p2', name: 'Faucer Washer Kit', category: 'Auto', price: 6, icon: Icons.build_outlined, stock: 40),
    Product(id: 'p3', name: 'LED Bulb Pack x4', category: 'Auto', price: 12, icon: Icons.build_outlined, stock: 25),
    Product(id: 'p4', name: 'Tire Repair Kit', category: 'Auto', price: 24, icon: Icons.directions_car_outlined, stock: 8),
  ];

  void add(Product p) {
    items.add(p);
    notifyListeners();
  }

  void remove(Product p) {
    items.remove(p);
    notifyListeners();
  }

  /// هل المخزون يكفي للطلب؟
  bool canFill(Map<String, int> order) =>
      items.every((p) => p.stock >= (order[p.id] ?? 0));

  /// إنقاص المخزون بعد تأكيد طلب (id -> الكمية)
  void take(Map<String, int> order) {
    for (final p in items) {
      p.stock = (p.stock - (order[p.id] ?? 0)).clamp(0, 9999);
    }
    notifyListeners();
  }

  /// بعد ما الشركة تعدّل حقول منتج، بنخبّر كل الصفحات.
  void refresh() => notifyListeners();

  void changeStock(Product p, int diff) {
    p.stock = (p.stock + diff).clamp(0, 9999);
    notifyListeners();
  }
}

final StoreData storeData = StoreData();
List<Product> get storeProducts => storeData.items;
