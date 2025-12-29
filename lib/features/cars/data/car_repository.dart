import '../domain/car.dart';

abstract class CarRepository {
  Future<List<Car>> fetchCars();
}