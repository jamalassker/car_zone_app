import 'package:car_zone/helpers/product_cubit.dart';
import 'package:car_zone/helpers/search_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/product.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit() : super(InitializeSearchState());
  List<Product> results = [];

  onChangeFunction({required String value, required ProductCubit cubit}) async {
    if (results.length == 0 && value.isEmpty) {
      results = [];
      emit(InitializeSearchState());
    }
    ;
    if (cubit.products.length != 0 || value.isNotEmpty) {
      results = [];
      emit(LoadingSearchState());

      results = await cubit.products
          .where((product) => product.title.contains(value.toString()))
          .toList();
      if (results.length == 0) emit(InitializeSearchState());

      if (results.length != 0) emit(FoundSearchState(results: results));
    }
  }
}
