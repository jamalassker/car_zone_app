import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../helpers/search_cubit.dart';
import '../components/custom_card.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  @override
  Widget build(BuildContext context) {
    final searchCubit = context.read<SearchCubit>();
    if (searchCubit.results.length == 0)
      return Center(child: Text("لاتوجد نتائج للبحث"));
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisExtent: 600,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2 / 4,
      ),
      itemBuilder: (ctx, index) {
        return CustomCard(product: searchCubit.results[index]);
      },
      itemCount: searchCubit.results.length,
    );
  }
}
