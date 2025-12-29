import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/brands_cubit.dart';
import '../../helpers/brands_states.dart';
import '../../helpers/product_cubit.dart';
import 'custom_card.dart';

class CustomMainScreen extends StatelessWidget {
  CustomMainScreen({super.key, required this.brandCubit, this.list});

  final BrandsCubit brandCubit;
  late List<dynamic>? list;

  @override
  Widget build(BuildContext context) {
    ProductCubit productCubit = context.watch<ProductCubit>();

    return BlocBuilder<BrandsCubit, BrandsStates>(
      builder: (ctx, state) {
        if (state is InitializeState) {
          if (productCubit.products.length != 0)
            return SizedBox(
              height: 200,
              child: Container(
                child: Column(
                  children: [
                    CircularProgressIndicator(color: Colors.yellow),
                    SizedBox(height: 20),
                    Center(child: Text("جاري تحميل البيانات")),
                  ],
                ),
              ),
            );
          return Center(
            child: SizedBox(
              child: Column(
                children: [SizedBox(height: 150), Text("لاتوجد منتجات للعرض")],
              ),
            ),
          );
        } else
          return GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              mainAxisExtent: 500,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2 / 4,
            ),
            itemBuilder: (ctx, index) {
              return CustomCard(
                product: list?.length != 0
                    ? list![index]
                    : productCubit.products[index],
              );
            },
            itemCount: list?.length != 0
                ? list!.length
                : productCubit.products.length,
          );
      },
    );
  }
}
