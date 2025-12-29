import 'dart:io';

import 'package:image_picker/image_picker.dart';

class Product {
  String title;
  String description;
  double price;
  String car_status;
  int? model_car;
  int? engine_number;
  String fuel_type;
  double? latitude;
  double? longitude;
  int brand_id;
  int province_id;
  int user_id;
  File? main_image;
  DateTime? createdAt;
  List<XFile?>? subImages;
  int? id;
  Product({
    required this.model_car,
    required this.engine_number,
    required this.title,
    required this.description,
    required this.price,
    required this.brand_id,
    required this.car_status,
    required this.fuel_type,
    this.latitude,
    this.longitude,
    this.main_image,
    required this.province_id,
    this.subImages,
    required this.user_id,
    this.id,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    price: double.parse(json['price']),
    brand_id: json['brand_id'],
    car_status: json['condition'],
    engine_number: json['engine_number'],
    fuel_type: json['fuel_type'],
    model_car: json['model_car'],
    main_image: json['main_image'],
    user_id: json['user_id'],
    province_id: json['province_id'],
  );

  toJson() => {
    'id': this.id,
    'title': this.title,
    'description': description,
    'price': price,
    "model_car": model_car,
    'brand_id': brand_id,
    'car_status': car_status,
    'fuel_type': fuel_type,
    'latitude': latitude,
    'longitude': longitude,
    'main_image': main_image,
    'user_id': user_id,
    'subImages': "",
  };
}

class SubImage {
  List<File>? subImage;
  SubImage({required this.subImage});
  factory SubImage.fromJson(Map<String, dynamic> json) =>
      SubImage(subImage: json['subImage']);
  toJson() => {
    "subImage": this.subImage!.map((sub) {
      return sub;
    }).toList(),
  };
}
