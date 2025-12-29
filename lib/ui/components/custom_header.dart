import 'package:easy_localization/easy_localization.dart' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../../constants/constants.dart';
import '../../helpers/brands_cubit.dart';
import '../../helpers/product_cubit.dart';
import '../../helpers/search_cubit.dart';

class CustomHeader extends StatefulWidget {
  late String value;
  CustomHeader({super.key, required this.value});

  @override
  State<CustomHeader> createState() => _CustomHeaderState();
}

class _CustomHeaderState extends State<CustomHeader> {
  bool isDropdownOpen = false;
  String selectedValue = "";

  @override
  Widget build(BuildContext context) {
    final AR = context.locale;
    final searchCubit = context.read<SearchCubit>();
    final brandCubit = context.read<BrandsCubit>();
    ProductCubit productCubit = context.watch<ProductCubit>();

    final box = GetStorage();
    return Column(
      children: [
        SizedBox(height: 46),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.menu, color: Colors.white),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),

            const SizedBox(width: 8),
            Expanded(
              child: Container(
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TextField(
                  style: const TextStyle(fontSize: 14, color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Search",
                    hintStyle: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 14,
                    ),

                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.grey.shade400,
                      size: 22,
                    ),

                    prefixIconConstraints: const BoxConstraints(
                      minWidth: 40,
                      minHeight: 40,
                    ),

                    isDense: true,
                    filled: true,
                    fillColor: Colors.white,

                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 0,
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(width: 10),
            Container(
              width: 42,
              height: 42,
              child: DropdownButtonFormField<SORTBYOPTIONS>(
                isExpanded: true,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 8),
                ),
                icon: const Icon(
                  textDirection: TextDirection.ltr,
                  Icons.sort,
                  color: Colors.white,
                  size: 22,
                ), // dropdownColor: Colors.white,
                items: const [
                  DropdownMenuItem(
                    value: SORTBYOPTIONS.atoz,
                    child: Text("الترتيب حسب أ-ي"),
                  ),
                  DropdownMenuItem(
                    value: SORTBYOPTIONS.ztoa,
                    child: Text("الترتيب حسب ي-أ"),
                  ),
                  DropdownMenuItem(
                    value: SORTBYOPTIONS.lowToHigh,
                    child: Text("السعر من الاصغر للاكبر"),
                  ),
                  DropdownMenuItem(
                    value: SORTBYOPTIONS.highToLow,
                    child: Text("السعر من الاكبر للاصغر"),
                  ),
                ],
                onTap: () {
                  setState(() => isDropdownOpen = true);
                },
                onChanged: (value) {
                  setState(() {
                    searchCubit.results = [];
                    isDropdownOpen = false;
                  });

                  if (value != null) {
                    productCubit.sortProducts(value);
                  }
                },
                onSaved: (_) {
                  setState(() => isDropdownOpen = false);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
