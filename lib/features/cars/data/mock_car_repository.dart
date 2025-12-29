import '../domain/car.dart';
import 'car_repository.dart';

class MockCarRepository implements CarRepository {
  @override
  Future<List<Car>> fetchCars() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return const [
      Car(id: '1', brand: 'Tesla', model: 'Model S', year: 2023, price: 89999),
      Car(id: '2', brand: 'BMW', model: 'X5', year: 2022, price: 75999),
    ];
  }
}