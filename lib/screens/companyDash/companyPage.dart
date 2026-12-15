import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/trackRequest.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/trackingPage.dart';

class CompanyDashboard extends StatefulWidget {
  const CompanyDashboard({super.key});

  @override
  State<CompanyDashboard> createState() => _CompanyDashboardState();
}

class _CompanyDashboardState extends State<CompanyDashboard> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(index == 0 ? 'Orders' : 'Store Management',
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: IndexedStack(index: index, children: const [OrdersTab(), ProductsTab()]),
      bottomNavigationBar: ListenableBuilder(
        listenable: requestsStore,
        builder: (context, _) {
          // عدد الطلبات الجديدة اللي لسا ما انقبلت
          final newOrders =
              requestsStore.requests.where((r) => r.isStore && r.step == 1).length;
          return NavigationBar(
            selectedIndex: index,
            onDestinationSelected: (i) => setState(() => index = i),
            destinations: [
              NavigationDestination(
                icon: Badge(
                    isLabelVisible: newOrders > 0,
                    label: Text('$newOrders'),
                    child: const Icon(Icons.receipt_long_outlined)),
                label: 'Orders',
              ),
              const NavigationDestination(
                  icon: Icon(Icons.inventory_2_outlined), label: 'Store'),
            ],
          );
        },
      ),
    );
  }
}

// ---------------- المنتجات ----------------
class ProductsTab extends StatelessWidget {
  const ProductsTab({super.key});

  void addDialog(BuildContext context) {
    final name = TextEditingController();
    final price = TextEditingController();
    final stock = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add item'),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
          TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price (JOD)')),
          TextField(controller: stock, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity')),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (name.text.trim().isEmpty) return;
              storeData.add(Product(
                id: 'p${DateTime.now().millisecondsSinceEpoch}',
                name: name.text.trim(),
                category: 'General',
                price: double.tryParse(price.text) ?? 0,
                icon: Icons.inventory_2_outlined,
                stock: int.tryParse(stock.text) ?? 0,
              ));
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: storeData,
      builder: (context, _) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ElevatedButton.icon(
            onPressed: () => addDialog(context),
            icon: const Icon(Icons.add),
            label: const Text('Add item'),
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary, foregroundColor: Colors.white),
          ),
          const SizedBox(height: 12),
          for (final p in storeData.items)
            Card(
              color: Colors.white,
              child: ListTile(
                leading: Icon(p.icon, color: AppColors.primary),
                title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(
                  '${p.price.toStringAsFixed(2)} $kCurrency · ${p.stock == 0 ? 'Out of stock' : 'In stock: ${p.stock}'}',
                  style: TextStyle(color: p.stock <= 3 ? AppColors.red : AppColors.textSecondary),
                ),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () => storeData.changeStock(p, -1)),
                  IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => storeData.changeStock(p, 1)),
                  IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.red), onPressed: () => storeData.remove(p)),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------- الطلبات ----------------
class OrdersTab extends StatelessWidget {
  const OrdersTab({super.key});

  static const actions = ['', '', 'Accept order', 'Out for delivery', 'Mark delivered'];

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: requestsStore,
      builder: (context, _) {
        final orders = requestsStore.requests.where((r) => r.isStore).toList();
        if (orders.isEmpty) return const Center(child: Text('No orders yet.'));
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final o in orders)
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('#${o.id} · ${o.status}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(o.description),
                    Text('Total: ${o.amount}', style: const TextStyle(color: AppColors.textSecondary)),
                    Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                      OutlinedButton(
                        onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    TrackingPage(request: o, editable: true))),
                        child: const Text('Edit tracker'),
                      ),
                      if (o.step < 4) ...[
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            if (!requestsStore.advance(o)) {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                                  content: Text('Not enough stock for this order.')));
                            }
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.green, foregroundColor: Colors.white),
                          // step 1 -> accept, 2 -> out for delivery, 3 -> delivered
                          child: Text(actions[o.step + 1]),
                        ),
                      ],
                    ]),
                  ]),
                ),
              ),
          ],
        );
      },
    );
  }
}
