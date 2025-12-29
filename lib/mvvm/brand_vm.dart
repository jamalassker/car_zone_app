import 'package:car_zone/models/product.dart';
import 'package:dio/dio.dart';

class BrandVM {
  Dio dio = Dio();

  addProduct({
    required String id,
    required String title,
    required String description,
    required double price,
    required int brand_id,
    required String car_status,
    required String engine_cylinders,
    required String fuel_type,
    int? latitude,
    int? longitude,
    required int province_id,
    required String main_image,
    required String model,
    required String user_id,
    required List<SubImage> subImages,
  }) {}
}
