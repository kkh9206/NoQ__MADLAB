import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';
import '../../widgets/common_widgets.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  List<dynamic> _menuItems = [];
  Map<String, int> _cart = {}; // itemId -> qty
  bool _loading = true;
  bool _placing = false;

  @override
  void initState() {
    super.initState();
    _loadMenu();
  }

  Future<void> _loadMenu() async {
    try {
      final items = await ApiService.getMenu();
      setState(() { _menuItems = items; _loading = false; });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  void _addToCart(String id) =>
      setState(() => _cart[id] = (_cart[id] ?? 0) + 1);

  void _removeFromCart(String id) {
    setState(() {
      if ((_cart[id] ?? 0) > 0) _cart[id] = _cart[id]! - 1;
      if (_cart[id] == 0) _cart.remove(id);
    });
  }

  int get _cartTotal {
    int total = 0;
    for (final item in _menuItems) {
      final id = item['_id'] ?? item['id'];
      final qty = _cart[id] ?? 0;
      if (qty > 0) total += (qty * (item['price'] as num)).toInt();
    }
    return total;
  }

  Future<void> _placeOrder() async {
    if (_cart.isEmpty) return;
    setState(() => _placing = true);
    final items = _cart.entries
        .map((e) => {'itemId': e.key, 'quantity': e.value})
        .toList();
    try {
      final res = await ApiService.placeOrder(items);
      if (mounted) {
        final msg = res['message'] ?? 'Order placed!';
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(msg)));
        setState(() => _cart = {});
        Navigator.pushReplacementNamed(context, '/orders');
      }
    } catch (_) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Failed to place order')));
    }
    setState(() => _placing = false);
  }

  @override
  Widget build(BuildContext context) {
    return NoQScaffold(
      appBar: AppBar(
        backgroundColor: kBgGreen,
        elevation: 0,
        title: Text('Menu', style: kHandwritingMedium),
        actions: [
          if (_cart.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Stack(
                children: [
                  IconButton(
                    icon: const Icon(Icons.shopping_cart, color: kDarkPurple),
                    onPressed: _showCartSheet,
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: const BoxDecoration(
                          color: Colors.red, shape: BoxShape.circle),
                      child: Text(
                        '${_cart.values.fold(0, (a, b) => a + b)}',
                        style: const TextStyle(color: kWhite, fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: _loading
          ? const NoQLoader()
          : Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: _menuItems.length,
                    itemBuilder: (ctx, i) {
                      final item = _menuItems[i];
                      final id = item['_id'] ?? item['id'];
                      final qty = _cart[id] ?? 0;
                      return _MenuItemCard(
                        name: item['name'] ?? '',
                        price: (item['price'] as num).toDouble(),
                        qty: qty,
                        onAdd: () => _addToCart(id),
                        onRemove: () => _removeFromCart(id),
                      );
                    },
                  ),
                ),

                // ── Checkout Bar ──────────────────────────────────────────
                if (_cart.isNotEmpty)
                  Container(
                    color: kDarkPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total: ₹$_cartTotal',
                            style: kHandwritingSmall.copyWith(color: kWhite)),
                        _placing
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                    color: kWhite, strokeWidth: 2))
                            : ElevatedButton(
                                onPressed: _placeOrder,
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: kPink),
                                child: Text('Place Order',
                                    style: kHandwritingSmall.copyWith(
                                        color: kDarkPurple)),
                              ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }

  void _showCartSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: kLightPink,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) {
        final cartItems = _menuItems
            .where((item) => _cart.containsKey(item['_id'] ?? item['id']))
            .toList();
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Your Cart', style: kHandwritingMedium),
              const SizedBox(height: 12),
              ...cartItems.map((item) {
                final id = item['_id'] ?? item['id'];
                return ListTile(
                  title: Text(item['name'], style: kBodyText),
                  subtitle:
                      Text('₹${item['price']} x ${_cart[id]}', style: kBodyText),
                  trailing: Text('₹${item['price'] * _cart[id]!}',
                      style: kHandwritingSmall),
                );
              }),
              const Divider(),
              ListTile(
                title: Text('Total', style: kHandwritingSmall),
                trailing:
                    Text('₹$_cartTotal', style: kHandwritingMedium),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MenuItemCard extends StatelessWidget {
  final String name;
  final double price;
  final int qty;
  final VoidCallback onAdd, onRemove;
  const _MenuItemCard({
    required this.name,
    required this.price,
    required this.qty,
    required this.onAdd,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: kLightPink,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 70,
            decoration: BoxDecoration(
              color: kPink.withOpacity(0.4),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text('🍽️', style: TextStyle(fontSize: 32)),
            ),
          ),
          const SizedBox(height: 8),
          Text(name,
              style: kBodyText.copyWith(fontWeight: FontWeight.bold),
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
          Text('₹${price.toInt()}', style: kHandwritingSmall),
          const Spacer(),
          qty == 0
              ? SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: onAdd,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kDarkPurple,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    child: Text('Add',
                        style: kBodyText.copyWith(color: kWhite, fontSize: 12)),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                        onPressed: onRemove,
                        icon: const Icon(Icons.remove_circle_outline,
                            color: kDarkPurple),
                        iconSize: 20),
                    Text('$qty', style: kHandwritingSmall),
                    IconButton(
                        onPressed: onAdd,
                        icon: const Icon(Icons.add_circle_outline,
                            color: kDarkPurple),
                        iconSize: 20),
                  ],
                ),
        ],
      ),
    );
  }
}