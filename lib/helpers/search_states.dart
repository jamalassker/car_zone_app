import '../models/product.dart';

class SearchStates {}

class InitializeSearchState extends SearchStates {}

class LoadingSearchState extends SearchStates {}

class FoundSearchState extends SearchStates {
  late List<Product> results;
  FoundSearchState({required this.results});
}
