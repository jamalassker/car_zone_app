import 'package:car_zone/constants/constants.dart';
import 'package:car_zone/helpers/product_cubit.dart';
import 'package:car_zone/helpers/product_states.dart';
import 'package:car_zone/ui/components/custom_card.dart';
import 'package:car_zone/ui/components/custom_clipper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../../models/product.dart';

class ClientProductsScreen extends StatefulWidget {
  const ClientProductsScreen({super.key});

  @override
  State<ClientProductsScreen> createState() => _ClientProductsScreenState();
}

class _ClientProductsScreenState extends State<ClientProductsScreen> {
  @override
  void initState() {
    super.initState();

    context.read<ProductCubit>().getUserProducts();
  }

  List<Product> products = [];

  @override
  Widget build(BuildContext context) {
    setState(() {
      List<Product> products = context.read<ProductCubit>().userProducts;
    });
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    final box = GetStorage();
    return Scaffold(
      body: BlocBuilder<ProductCubit, ProductStates>(
        builder: (ctx, state) {
          if (state is InitializeState)
            return Center(
              child: CircularProgressIndicator(color: Colors.yellow),
            );
          else if (state is FetchedUserProductsState) {
            print('(${state.products},${state})');

            return Container(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: ClipPath(
                      clipper: CustomClip(),
                      child: Container(
                        height: 150,
                        color: Constants.SECONDCOLOR,
                        child: Center(
                          child: Text(
                            "منتجاتي",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate((ctx, index) {
                      return CustomCard(product: state.products[index]);
                    }, childCount: state.products.length),
                  ),
                ],
              ),
            );
          } else
            return Center(child: Text("ليس هناك منتجات للعرض"));
        },
      ),
    );
  }
}
