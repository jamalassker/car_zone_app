import 'package:car_zone/helpers/firebase_messaging_helper.dart';
import 'package:car_zone/helpers/product_states.dart';
import 'package:car_zone/ui/components/custom_card.dart';
import 'package:car_zone/ui/components/custom_clipper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/product_cubit.dart';
import '../../helpers/search_cubit.dart';
import '../../helpers/search_states.dart';
import '../../models/product.dart';
import '../components/custom_header.dart';

class HomeScreen extends StatefulWidget {
  bool type = true;

  HomeScreen({super.key, required this.type});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> results = [];
  @override
  void initState() {
    super.initState();
    SearchCubit searchCubit = context.read<SearchCubit>();
    ProductCubit productCubit = context.read<ProductCubit>();
    results = searchCubit.results;
    if (results.length != 0 || results.isNotEmpty) results = [];
    productCubit.getAllProducts();
    // ✅ NOT in build
  }

  List<Product> list = [];
  FirebaseMessagingHelper? helper = FirebaseMessagingHelper.getInstance;

  @override
  Widget build(BuildContext context) {
    ProductCubit productCubit = context.read<ProductCubit>();
    setState(() {
      productCubit.getAllProducts();
    });
    return results.length != 0 || results.isNotEmpty && widget.type
        ?
    CustomScrollView(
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
              BlocBuilder<ProductCubit, ProductStates>(
                builder: (context, state) {
                  if (state is InitializeState) {
                    return const SliverToBoxAdapter(
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  final products = productCubit.products;

                  if (products.isEmpty) {
                    return const SliverToBoxAdapter(
                      child: Center(child: Text("لا توجد منتجات")),
                    );
                  }

                  if (state is FetchedState) {
                    return SliverList(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        return CustomCard(product: products[index]);
                      }, childCount: products.length),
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
