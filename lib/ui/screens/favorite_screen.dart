import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:car_zone/helpers/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../../helpers/favorite_states.dart';
import '../../helpers/product_cubit.dart';
import '../../helpers/search_cubit.dart';
import '../../helpers/search_states.dart';
import '../../models/product.dart';
import '../components/custom_card.dart';
import '../components/custom_clipper.dart';
import '../components/custom_header.dart';

class FavoiriteScreen extends StatefulWidget {
  late bool isFav;

  FavoiriteScreen({super.key, required this.isFav});

  @override
  State<FavoiriteScreen> createState() => _FavoiriteScreenState();
}

class _FavoiriteScreenState extends State<FavoiriteScreen> {
  List<Product> results = [];
  @override
  void initState() {
    super.initState();
    BrandsCubit brandsCubit = context.read<BrandsCubit>();
    ProductCubit productCubit = context.read<ProductCubit>();
    WidgetsBinding.instance.addPostFrameCallback((callback) {
      final searchCubit = context.read<SearchCubit>();
      results = searchCubit.results;
      if (results.length != 0 || results.isNotEmpty) results = [];
      productCubit.getAllProducts();
      productCubit.getAllProducts();
      final products = productCubit.products;
      context.read<FavoriteCubit>().filterAllFavoriteProducts(
        products: products,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    FavoriteCubit favoriteCubit = context.watch<FavoriteCubit>();
    final brandCubit = context.read<BrandsCubit>();

    final box = GetStorage();

    return results.length != 0 || results.isNotEmpty && widget.isFav
        ? CustomScrollView(
            slivers: [
              // ---------------- HEADER ----------------
              SliverToBoxAdapter(
                child: ClipPath(
                  clipper: CustomClip(),
                  child: Container(
                    height: 150,
                    color: Colors.indigo,
                    child: CustomHeader(value: ''),
                  ),
                ),
              ),

              // ---------------- PRODUCT LIST ----------------
              BlocBuilder<SearchCubit, SearchStates>(
                builder: (context, state) {
                  if (state is LoadingSearchState) {
                    return const SliverToBoxAdapter(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (results.isEmpty ||
                      state is InitializeSearchState ||
                      results.length == 0) {
                    return const SliverToBoxAdapter(
                      child: Center(child: Text("لا توجد منتجات")),
                    );
                  }

                  if (state is FoundSearchState) {
                    results = state.results;
                    return SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return CustomCard(product: results[index]);
                      }, childCount: results.length),
                    );
                  } else {
                    return SliverToBoxAdapter();
                  }
                },
              ),
            ],
          )
        : CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: ClipPath(
                  clipper: CustomClip(),
                  child: Container(
                    height: 150,
                    color: Colors.indigo,
                    child: CustomHeader(value: ''),
                  ),
                ),
              ),

              BlocBuilder<FavoriteCubit, FavoritesStates>(
                builder: (ctx, state) {
                  if (state is InitializeState) {
                    if (favoriteCubit.favProducts.length == 0) {
                      return SliverToBoxAdapter(
                        child: Center(
                          child: Text(
                            "لا توجد منتجات في المفضلة",
                            style: TextStyle(
                              color: isDark ? Colors.black54 : Colors.white,
                            ),
                          ),
                        ),
                      );
                    }
                  }
                  if (state is FavoritesUpdatedState) {
                    List<Product> favorites = favoriteCubit.favProducts;
                    return SliverGrid.builder(
                      // physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                        mainAxisExtent: 340,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2 / 4,
                      ),
                      itemBuilder: (ctx, index) {
                        return CustomCard(
                          product: favorites[index],
                          favorite: true,
                        );
                      },
                      itemCount: favorites.length,
                    );
                  } else {
                    return SliverToBoxAdapter();
                  }
                },
              ),
            ],
          );
  }
}
