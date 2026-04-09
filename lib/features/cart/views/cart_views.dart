  import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/features/cart/data/cart_model.dart';
import 'package:app_hungry2/features/cart/data/cart_repo.dart';
import 'package:app_hungry2/features/cart/widgets/cart_item.dart';
import 'package:app_hungry2/features/checkout/views/checkout_view.dart';
import 'package:app_hungry2/features/auth/widgets/custom_btn.dart';
import 'package:app_hungry2/shared/custom_snack.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CartViews extends StatefulWidget {
  const CartViews({super.key});

  @override
  State<CartViews> createState() => _CartViewsState();
}

class _CartViewsState extends State<CartViews> {
  bool isLoading = false;
  int? deletingItemId;
  GetCartResponse? cartResponse;
  final CartRepo cartRepo = CartRepo();
  List<int> quantities = [];

  @override
  void initState() {
    super.initState();
    getCartData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    getCartData(isSilent: true);
  }
 
  double calculateTotalPrice() {
    double total = 0.0;
    if (cartResponse != null) {
      final items = cartResponse!.cartData.items;
      for (int i = 0; i < items.length; i++) {
        double price = double.tryParse(items[i].price.toString()) ?? 0.0;
        total += price * quantities[i];
      }
    }
    return total;
  }

  Future<void> getCartData({bool isSilent = false}) async {
    if (!isSilent && cartResponse == null) {
      if (mounted) setState(() => isLoading = true);
    }

    try {
      final res = await cartRepo.getCartData();
      if (!mounted) return;

      final items = res?.cartData.items ?? [];

      setState(() {
        cartResponse = res;
        quantities = List.generate(items.length, (index) => items[index].quantity ?? 1);
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      debugPrint("Get Cart Error: ${e.toString()}");
    }
  }

  Future<void> removeCartitem(int id) async {
    if (cartResponse == null) return;

    final List<CartItemmodel> itemsBackup = List<CartItemmodel>.from(cartResponse!.cartData.items);
    final List<int> quantitiesBackup = List<int>.from(quantities);
    
    final int indexToRemove = cartResponse!.cartData.items.indexWhere((item) => item.itemId == id);

    if (indexToRemove == -1) return;
 
    setState(() {
      cartResponse!.cartData.items.removeAt(indexToRemove);
      quantities.removeAt(indexToRemove);
      deletingItemId = id;
    });

    try {
      await cartRepo.removeCartItem(id);
      await getCartData(isSilent: true);
      
      if (!mounted) return;
      setState(() => deletingItemId = null);
      customSnack("Item removed successfully");
      
    } catch (e) {
      if (!mounted) return;
      
      setState(() {
        cartResponse!.cartData.items.clear();
        cartResponse!.cartData.items.addAll(itemsBackup);
        quantities = quantitiesBackup;
        deletingItemId = null;
      });
      
      debugPrint("Error removing item: $e");
      customSnack("Failed to remove item: ${e.toString()}");
    }
  }

  void onAdd(int index) {
    setState(() => quantities[index]++);
  }

  void onMin(int index) {
    if (quantities[index] > 1) {
      setState(() => quantities[index]--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = cartResponse?.cartData.items ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        title: const Text("My Cart", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: isLoading
          ? const Center(child: CupertinoActivityIndicator())
          : RefreshIndicator(
              color: AppColors.primaryColor,
              onRefresh: () async => await getCartData(isSilent: true),
              child: items.isEmpty
                  ? const Center(
                      child: SingleChildScrollView(
                        physics: AlwaysScrollableScrollPhysics(),
                        child: Text('Your cart is empty'),
                      ),
                    )
                  : ListView.builder(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.only(left: 15, right: 15, top: 15, bottom: 140),
                      itemCount: items.length,
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return CartItem(
                          key: ValueKey(item.itemId),
                          isLoading: deletingItemId == item.itemId,
                          image: item.image,
                          text: item.name,
                          price: item.price,
                          desc: 'Spicy ${item.spicy.toStringAsFixed(1)}',
                          number: quantities[index],
                          onAdd: () => onAdd(index),
                          onMin: () => onMin(index),
                          onRemove: () => removeCartitem(item.itemId),
                        );
                      },
                    ),
            ),
      bottomSheet: _buildBottomSheet(context),
    );
  }

  Widget _buildBottomSheet(BuildContext context) {
    double currentTotal = calculateTotalPrice();

    return Container(
      height: 120,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(blurRadius: 20, color: Colors.black.withOpacity(0.1)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const customText(text: 'Total', size: 18, weight: FontWeight.bold),
              customText(text: '\$${currentTotal.toStringAsFixed(2)}', size: 24),
            ],
          ),
          CustomBtn(
            text: 'Checkout',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CheckoutView(
                    totalPrice: currentTotal.toStringAsFixed(2),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}