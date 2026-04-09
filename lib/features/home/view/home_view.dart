
import 'package:app_hungry2/core/constants/app_colors.dart';
import 'package:app_hungry2/core/netwok/api_error.dart';
import 'package:app_hungry2/features/auth/data/auth_repo.dart';
import 'package:app_hungry2/features/auth/data/user_model.dart';
import 'package:app_hungry2/features/home/data/models/product_model.dart';
import 'package:app_hungry2/features/home/data/repo/product_repo.dart';
import 'package:app_hungry2/features/home/widgets/card_item.dart';
import 'package:app_hungry2/features/home/widgets/food_catgroy.dart';
import 'package:app_hungry2/features/home/widgets/search_feild.dart';
import 'package:app_hungry2/features/home/widgets/user_header.dart';
import 'package:app_hungry2/features/product/views/product_details_view.dart';
import 'package:app_hungry2/shared/custom_snack.dart';
import 'package:app_hungry2/shared/custom_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final TextEditingController controller = TextEditingController();

  List<ProductModel>? products;
  List<ProductModel>? Allproducts;
  ProductRepo productRepo = ProductRepo();

  Future<void> getProducts() async {
    final res = await productRepo.getProducts();
    setState(() {
      Allproducts = res;
      products = res;
    });
  }

  AuthRepo authRepo = AuthRepo();
  UserModel? userModel;
  Future<void> getProfileData() async {
    try {
      final user = await authRepo.getProfileData();
      setState(() {
        userModel = user;
      });
    } catch (e) {
      String errorMsg = 'Error in Profile';
      if (e is ApiError) {
        errorMsg = e.message;
      }
      ScaffoldMessenger.of(context).showSnackBar(customSnack(errorMsg));
    }
  } 
  Future<void> _handleRefresh() async {
    await getProducts();
    await getProfileData();
  }

  @override
  void initState() {
    getProducts();
    getProfileData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Skeletonizer(
        enabled: products == null || userModel == null,
        child: Scaffold( 
          body: RefreshIndicator(
            onRefresh: _handleRefresh,
            child: CustomScrollView( 
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.white,
                  pinned: true,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  automaticallyImplyLeading: false,
                  toolbarHeight: 150,
                  flexibleSpace: Padding(
                    padding: EdgeInsetsGeometry.only(
                      top: 30,
                      right: 20,
                      left: 20,
                    ),
                    child: Column(
                      children: [
                        UserHeader(
                          image: userModel?.image ?? 'assets/Logo/Hungry_.svg',
                          text: userModel?.name ?? 'fam',
                        ),
                        Gap(17),
                        SearchFeild(
                          controller: controller,
                          onChanged: (value) {
                            final query = value.toLowerCase();
                            setState(() {
                              products = Allproducts?.where(
                                (p) => p.name.toLowerCase().contains(query),
                              ).toList();
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(children: [Gap(20), FoodCatgroy(), Gap(15)]),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 15),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      childCount: products?.length ?? 6,
                      (context, index) {
                        final product = products?[index];
                        if (product == null) {
                          return CupertinoActivityIndicator();
                        }
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) {
                                  return ProductDetailsView(
                                    productImage: product.image,
                                    productId: product.id,
                                    productPrice: product.price,
                                  );
                                },
                              ),
                            );
                          },
                          child: CardItem(
                            text: product.name,
                            image: product.image,
                            desc: product.desc,
                            rate: product.rate,
                            price: '\$${product.price}',
                          ),
                        );
                      },
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.63,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
