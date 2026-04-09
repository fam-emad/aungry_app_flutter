 

 import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/core/netwok/api_error.dart';
import 'package:app_hungry2/features/auth/widgets/custom_btn.dart';
import 'package:app_hungry2/features/cart/data/cart_model.dart';
import 'package:app_hungry2/features/cart/data/cart_repo.dart';
import 'package:app_hungry2/features/home/data/models/topping_model.dart';
import 'package:app_hungry2/features/home/data/repo/product_repo.dart';
import 'package:app_hungry2/features/product/widgets/spicy_slider.dart';
import 'package:app_hungry2/features/product/widgets/topping_cart.dart';
import 'package:app_hungry2/shared/custom_btm.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({
    super.key,
    required this.productImage,
    required this.productId,
    required this.productPrice,
  });

  final String productImage;
  final String productPrice;
  final int productId;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double value = 0.4;
  List<int> selectedTopping = [];
  List<int> selectedOpptions = [];
  bool isLoading = false;

  List<ToppingModel>? toppings;
  List<ToppingModel>? options;

  ProductRepo productRepo = ProductRepo();
  CartRepo cartRepo = CartRepo();

  Future<void> getToppings() async {
    final res = await productRepo.getToppings();
    if (!mounted) return;
    setState(() {
      toppings = res;
    });
  }

  Future<void> getOptions() async {
    final res = await productRepo.getOptions();
    if (!mounted) return;
    setState(() {
      options = res;
    });
  }

  @override
  void initState() {
    getToppings();
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: widget.productImage.isEmpty,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primaryColor,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SpicySlider(
                  img: widget.productImage,
                  value: value,
                  onChanged: (v) {
                    setState(() {
                      value = v;
                    });
                  },
                ),
                const Gap(50),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Gap(25),
                      customText(text: 'Topping', size: 20),
                      const Gap(70),
                      SingleChildScrollView(
                        clipBehavior: Clip.none,
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(toppings?.length ?? 4, (index) {
                            final topping = toppings?[index];
                            final id = topping?.id;
                            if (topping == null) {
                              return const CupertinoActivityIndicator();
                            }
                            final isSelected = selectedTopping.contains(id);
                            return Padding(
                              padding: const EdgeInsets.only(right: 5),
                              child: ToppingCard(
                                isSelected: isSelected,
                                title: topping.name,
                                imageUrl: topping.image,
                                onAdd: () {
                                  setState(() {
                                    if (isSelected) {
                                      selectedTopping.remove(id);
                                    } else {
                                      selectedTopping.add(id!);
                                    }
                                  });
                                },
                              ),
                            );
                          }),
                        ),
                      ),
                      const Gap(20),
                      customText(text: 'Side Options', size: 18),
                      const Gap(70),
                      SingleChildScrollView(
                        clipBehavior: Clip.none,
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(options?.length ?? 4, (index) {
                            final option = options?[index];
                            final id = option?.id;
                            if (options == null) {
                              return const CupertinoActivityIndicator();
                            }
                            final isSelected = selectedOpptions.contains(id);
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ToppingCard(
                                isSelected: isSelected,
                                imageUrl: option!.image,
                                title: option.name,
                                onAdd: () {
                                  setState(() {
                                    if (isSelected) {
                                      selectedOpptions.remove(id);
                                    } else {
                                      selectedOpptions.add(id!);
                                    }
                                  });
                                },
                              ),
                            );
                          }),
                        ),
                      ),
                      const Gap(400),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomSheet: Container(
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade800,
                blurRadius: 15,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    customText(text: 'Total', size: 20),
                    customText(text: '\$${widget.productPrice}', size: 27),
                  ],
                ),
                CustomBtn(
                  widget: isLoading
                      ? const CupertinoActivityIndicator()
                      : const Icon(Icons.shopping_cart_outlined),
                  gap: 10,
                  text: 'Add To Cart',
                  onTap: () async {
                    try {
                      setState(() => isLoading = true);
                      final cartitem = CartModel(
                        productId: widget.productId,
                        qty: 1,
                        spicy: value,
                        toppings: selectedTopping,
                        options: selectedOpptions,
                      );

                      await cartRepo.addToCart(CartRequestModel(items: [cartitem]));

                      if (!mounted) return;
                      setState(() => isLoading = false);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('⭐ Added to cart successfully!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } catch (e) {
                      if (!mounted) return;
                      setState(() => isLoading = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(e.toString())),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}