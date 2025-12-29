import 'package:car_zone/models/product.dart';

abstract class BrandsStates {}

class InitializeState extends BrandsStates {}

class FetchedState extends BrandsStates {
  List<Product> products = [];
  FetchedState({required this.products});
}
