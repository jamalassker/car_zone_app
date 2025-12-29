import 'package:flutter/material.dart';
import '../../data/mock_car_repository.dart';
import '../../domain/car.dart';

class CarListPage extends StatefulWidget {
  const CarListPage({super.key});

  @override
  State<CarListPage> createState() => _CarListPageState();
}

class _CarListPageState extends State<CarListPage> {
  final repo = MockCarRepository();
  late Future<List<Car>> cars;

  @override
  void initState() {
    super.initState();
    cars = repo.fetchCars();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cars for Sale')),
      body: FutureBuilder<List<Car>>(
        future: cars,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading cars'));
          }
          final data = snapshot.data!;
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (_, i) {
              final car = data[i];
              return ListTile(
                title: Text('${car.brand} ${car.model}'),
                subtitle: Text('${car.year}'),
                trailing: Text('\$${car.price}'),
              );
            },
          );
        },
      ),
    );
  }
}