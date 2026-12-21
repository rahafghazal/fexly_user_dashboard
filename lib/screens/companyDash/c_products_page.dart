import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

const List<String> kProductCategories = ['Auto', 'Home', 'General'];

IconData companyIconFor(String category) => switch (category) {
      'Auto' => Icons.directions_car_outlined,
      'Home' => Icons.home_repair_service_outlined,
      _ => Icons.inventory_2_outlined,
    };

/// تبويب Products: كل منتجات المتجر، مع Add / Edit / Delete.
class CompanyProductsTab extends StatefulWidget {
  const CompanyProductsTab({super.key});

  @override
  State<CompanyProductsTab> createState() => _CompanyProductsTabState();
}

class _CompanyProductsTabState extends State<CompanyProductsTab> {
  String _query = '';
  // null = كل المنتجات، 'in' = متوفر، 'out' = خلصان (كبسة ثانية بتلغي الفلتر)
  String? _stockFilter;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: storeData,
      builder: (context, _) {
        final items = storeData.items.where((p) {
          final matchesStock = _stockFilter == null ||
              (_stockFilter == 'in' ? p.stock > 0 : p.stock == 0);
          final matchesQuery =
              p.name.toLowerCase().contains(_query.trim().toLowerCase());
          return matchesStock && matchesQuery;
        }).toList();

        return Column(
          children: [
            const CompanyHeader(title: 'Products'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppThemeConstants.horizontalPadding,
                  16,
                  AppThemeConstants.horizontalPadding,
                  24,
                ),
                children: [
                  SizedBox(
                    height: 46,
                    child: ElevatedButton.icon(
                      onPressed: () => showProductForm(context),
                      icon: const Icon(Icons.add),
                      label: const Text('Add Product',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kCompanyBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search products',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final f in const [
                        ('in', 'In stock'),
                        ('out', 'Out of stock'),
                      ])
                        ChoiceChip(
                          label: Text(f.$2),
                          selected: _stockFilter == f.$1,
                          selectedColor: kCompanyBlue,
                          labelStyle: TextStyle(
                            color: _stockFilter == f.$1
                                ? Colors.white
                                : AppThemeConstants.navyBlue,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                          onSelected: (_) => setState(() =>
                              _stockFilter = _stockFilter == f.$1 ? null : f.$1),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (items.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Text('No products found.',
                            style: TextStyle(
                                color: AppThemeConstants.subtitleGrey)),
                      ),
                    ),
                  for (final p in items) _ProductCard(product: p),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    final p = product;
    final out = p.stock == 0;
    final low = p.stock > 0 && p.stock <= 3;
    final stockColor = out || low ? kCompanyRed : const Color(0xFF20A56B);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => showProductForm(context, product: p),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: companyCardDecoration(),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1FF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(p.icon, color: kCompanyBlue),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${p.category} · ${p.price.toStringAsFixed(2)} $kCurrency',
                      style: const TextStyle(
                          fontSize: 12, color: AppThemeConstants.subtitleGrey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      out ? 'Out of stock' : 'In stock: ${p.stock}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: stockColor,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    tooltip: 'Edit',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.edit_outlined, color: kCompanyBlue),
                    onPressed: () => showProductForm(context, product: p),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      InkWell(
                        onTap: () => storeData.changeStock(p, -1),
                        child: const Icon(Icons.remove_circle_outline, size: 22),
                      ),
                      const SizedBox(width: 6),
                      InkWell(
                        onTap: () => storeData.changeStock(p, 1),
                        child: const Icon(Icons.add_circle_outline, size: 22),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Add (product == null) أو Edit لمنتج موجود.
Future<void> showProductForm(BuildContext context, {Product? product}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _ProductFormSheet(product: product),
  );
}

class _ProductFormSheet extends StatefulWidget {
  final Product? product;
  const _ProductFormSheet({this.product});

  @override
  State<_ProductFormSheet> createState() => _ProductFormSheetState();
}

class _ProductFormSheetState extends State<_ProductFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.product?.name ?? '');
  late final _price = TextEditingController(
      text: widget.product == null ? '' : widget.product!.price.toString());
  late final _stock = TextEditingController(
      text: widget.product == null ? '' : widget.product!.stock.toString());
  // حالة المنتج بالفورم: متوفر أو خلصان (نفس فلتر الصفحة)
  late bool _inStock =
      widget.product == null ? true : widget.product!.stock > 0;

  bool get _isEdit => widget.product != null;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _stock.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final name = _name.text.trim();
    final price = double.parse(_price.text.trim());
    final stock = _inStock ? int.parse(_stock.text.trim()) : 0;
    final messenger = ScaffoldMessenger.of(context);

    if (_isEdit) {
      final p = widget.product!;
      p.name = name;
      p.price = price;
      p.stock = stock;
      storeData.refresh();
    } else {
      storeData.add(Product(
        id: 'p${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        category: 'General',
        price: price,
        icon: companyIconFor('General'),
        stock: stock,
      ));
    }
    Navigator.pop(context);
    messenger.showSnackBar(SnackBar(
      content: Text(_isEdit ? 'Product updated' : 'Product added'),
    ));
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete product'),
        content: Text('Delete "${widget.product!.name}" from the store?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: kCompanyRed, foregroundColor: Colors.white),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    storeData.remove(widget.product!);
    Navigator.pop(context);
    messenger.showSnackBar(const SnackBar(content: Text('Product deleted')));
  }

  InputDecoration _dec(String label, {String? suffix}) => InputDecoration(
        labelText: label,
        suffixText: suffix,
        filled: true,
        fillColor: kCompanyBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isEdit ? 'Edit Product' : 'Add Product',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppThemeConstants.navyBlue,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: _dec('Product name'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Enter a name' : null,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _price,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: _dec('Price', suffix: kCurrency),
                      validator: (v) {
                        final n = double.tryParse((v ?? '').trim());
                        return (n == null || n <= 0) ? 'Enter a price' : null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _stock,
                      enabled: _inStock,
                      keyboardType: TextInputType.number,
                      decoration: _dec('Quantity'),
                      validator: (v) {
                        if (!_inStock) return null;
                        final n = int.tryParse((v ?? '').trim());
                        return (n == null || n < 1) ? 'Enter quantity' : null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text('Availability',
                  style: TextStyle(
                      fontSize: 12, color: AppThemeConstants.subtitleGrey)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: [
                  for (final o in const [(true, 'In stock'), (false, 'Out of stock')])
                    ChoiceChip(
                      label: Text(o.$2),
                      selected: _inStock == o.$1,
                      selectedColor: kCompanyBlue,
                      labelStyle: TextStyle(
                        color: _inStock == o.$1
                            ? Colors.white
                            : AppThemeConstants.navyBlue,
                        fontWeight: FontWeight.w600,
                      ),
                      onSelected: (_) => setState(() {
                        _inStock = o.$1;
                        if (!_inStock) _stock.text = '0';
                        if (_inStock && _stock.text.trim() == '0') {
                          _stock.clear();
                        }
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  if (_isEdit) ...[
                    OutlinedButton.icon(
                      onPressed: _delete,
                      icon: const Icon(Icons.delete_outline, size: 18),
                      label: const Text('Delete'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kCompanyRed,
                        side: const BorderSide(color: kCompanyRed),
                        minimumSize: const Size(0, 46),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kCompanyBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: const Size(0, 46),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(_isEdit ? 'Save changes' : 'Add product',
                          style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}