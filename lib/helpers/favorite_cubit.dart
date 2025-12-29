import 'package:car_zone/helpers/favorite_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../models/product.dart';

class FavoriteCubit extends Cubit<FavoritesStates> {
  FavoriteCubit() : super(InitializeState());
  List<Product> favProducts = [];
  final box = GetStorage();
  bool isFavorite(int id) {
    final stored = box.read("favorites") ?? [];
    return stored.contains(id);
  }

  void addFavorite({required int ID}) {
    List<dynamic> stored = box.read('favorites') ?? [];

    List<int> favorites = stored.map((e) => int.parse(e.toString())).toList();

    if (!favorites.contains(ID)) {
      favorites.add(ID);
    } else {
      favorites.remove(ID);
    }

    box.write('favorites', favorites);
  }

  filterAllFavoriteProducts({required List<Product> products}) {
    final stored = box.read("favorites");

    // Cast safely to List<int>
    favProducts = stored
        .map((favId) {
          final matches = products.where((p) => p.id?.toInt() == favId);
          return matches.isEmpty ? null : matches.first;
        })
        .where((p) => p != null)
        .cast<Product>()
        .toList();

    if (favProducts.length != 0) {
      emit(FavoritesUpdatedState());
    }
  }
}
