import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:car_zone/helpers/brands_states.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/product_cubit.dart';

class CustomDropdown extends StatelessWidget {
  CustomDropdown({
    super.key,
    required this.controller,
    required this.hintText,
    required this.label,
    required this.dropdownMenuEntries,
    required this.onSelected,
    this.validator,
  });
  String? Function(String?)? validator;
  String hintText;
  String label;
  TextEditingController controller;
  List<String> dropdownMenuEntries;
  final Function(String) onSelected;
  Dio dio = Dio();

  @override
  Widget build(BuildContext context) {
    final brandsCubit = context.read<BrandsCubit>();
    ProductCubit productCubit = context.watch<ProductCubit>();

    if (hintText == "Brand") {
      return BlocBuilder<BrandsCubit, BrandsStates>(
        builder: (ctx, state) {
          final dropItems = brandsCubit.brands.map<DropdownMenuEntry<String>>((
            brand,
          ) {
            final id = brand.id;
            final name = brand.name;
            return DropdownMenuEntry(value: id.toString(), label: name);
          }).toList();
          return DropdownMenu(
            onSelected: (val) => onSelected(val.toString()),
            inputDecorationTheme: InputDecorationTheme(
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey.shade500),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            hintText: hintText,
            label: Text(label),
            width: MediaQuery.sizeOf(context).width,
            dropdownMenuEntries: dropItems,
          );
          ;
        },
      );
      // Convert items to dropdown entries
    }

    // Normal dropdown entries
    return DropdownMenu(
      controller: controller,
      onSelected: (val) => onSelected(val.toString()),
      inputDecorationTheme: InputDecorationTheme(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade500),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      hintText: hintText,
      label: Text(label),
      width: MediaQuery.sizeOf(context).width,
      dropdownMenuEntries: dropdownMenuEntries
          .map(
            (value) => DropdownMenuEntry(
              // value: dropdownMenuEntries.indexOf(value),
              value: value,
              label: value,
            ),
          )
          .toList(),
    );
  }
}
