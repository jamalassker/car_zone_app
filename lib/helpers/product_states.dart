import '../models/product.dart';

class ProductStates {}

class InitializeState extends ProductStates {}

class LoadingState extends ProductStates {}

class FetchedState extends ProductStates {
  List<Product> products = [];
  FetchedState({required this.products});
}

class FetchedUserProductsState extends ProductStates {
  List<Product> products = [];
  FetchedUserProductsState({required this.products});
}

class ErrorState extends ProductStates {}
