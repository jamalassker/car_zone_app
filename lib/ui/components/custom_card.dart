import 'dart:io';

import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:car_zone/helpers/favorite_states.dart';
import 'package:car_zone/helpers/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_storage/get_storage.dart';

import '../../helpers/favorite_cubit.dart';
import '../../models/product.dart';
import 'custom_features.dart';

class CustomCard extends StatefulWidget {
  final Product product;
  String? search = "search";
  bool? favorite = false;
  CustomCard({super.key, required this.product, this.search, this.favorite});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  List<Product> favProducts = [];
  late bool isActive = false;

  @override
  Widget build(BuildContext context) {
    ProductCubit productCubit = context.watch<ProductCubit>();
    BrandsCubit brandsCubit = context.watch<BrandsCubit>();
    FavoriteCubit favoriteCubit = context.watch<FavoriteCubit>();
    final box = GetStorage();

    Color iconColor = Colors.yellow;
    IconData icon = Icons.favorite_border;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    void changeFavIconColor({required int ID}) {
      final stored = box.read("favorites");

      if (stored == null || stored is! List) return;

      // Convert all values to int safely
      List<int> favoriteIds = stored
          .map((e) => int.tryParse(e.toString()) ?? -1)
          .toList();

      // If product is favorited → show red heart
      if (favoriteIds.contains(ID)) {
        icon = Icons.favorite;
        iconColor = Colors.red;
      } else {
        icon = Icons.favorite_border;
        iconColor = Colors.grey;
      }

      setState(() {}); // <-- REQUIRED
    }

    return Card(
      color: isDark ? Colors.blueGrey.shade50 : Colors.white,
      margin: EdgeInsets.only(bottom: 16, left: 8, right: 8),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // -------------------------
            // MAIN IMAGE
            // -------------------------
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                clipBehavior: Clip.antiAlias,
                height: 120,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade500, width: 1),
                ),
                child: widget.product.main_image == null
                    ? Image.network(
                        "https://images.pexels.com/photos/858115/pexels-photo-858115.jpeg?cs=srgb&dl=cold-snow-landscape-858115.jpg&fm=jpg",
                        fit: BoxFit.cover,
                      )
                    : Image.file(
                        File(widget.product.main_image.toString()),
                        fit: BoxFit.cover,
                      ),
              ),
            ),

            const SizedBox(height: 8),

            // -------------------------
            // PRICE / ADDRESS / CURRENCY
            // -------------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  custom_features(
                    text1: 'Engine',
                    text2: widget.product.engine_number == null
                        ? "4"
                        : widget.product.engine_number.toString(),
                    icon: FontAwesomeIcons.sliders,
                  ),
                  custom_features(
                    text1: 'Fuel',
                    text2: widget.product.fuel_type,
                    icon: FontAwesomeIcons.gasPump,
                  ),
                  custom_features(
                    text1: 'Status',
                    text2: widget.product.car_status,
                    icon: FontAwesomeIcons.calendar,
                  ),
                ],
              ),
            ),

            // -------------------------
            // FUEL TYPE
            // -------------------------
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(width: 8),
                Container(
                  width: 200,
                  child: Expanded(
                    child: ElevatedButton(
                      style: ButtonStyle(
                        foregroundColor: WidgetStateProperty.all(Colors.white),
                        backgroundColor: WidgetStateProperty.all(
                          Color(0xff2f4f9f),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          'details',
                          arguments: widget.product,
                        );
                      },
                      child: Text("التفاصيل"),
                    ),
                  ),
                ),

                Spacer(),
                BlocBuilder<FavoriteCubit, FavoritesStates>(
                  builder: (ctx, state) {
                    isActive = favoriteCubit.isFavorite(
                      widget.product.id!.toInt(),
                    );

                    return widget.favorite == true
                        ? Container()
                        : InkWell(
                            onTap: () {
                              favoriteCubit.addFavorite(
                                ID: widget.product.id!.toInt(),
                              );
                              setState(() {});
                            },
                            child: isActive == false
                                ? FaIcon(
                                    FontAwesomeIcons.heart,
                                    color: isActive ? Colors.red : Colors.grey,
                                  )
                                : Icon(
                                    Icons.favorite,
                                    color: isActive ? Colors.red : Colors.black,
                                  ),
                          );
                  },
                ),
                SizedBox(width: 8),
              ],
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
