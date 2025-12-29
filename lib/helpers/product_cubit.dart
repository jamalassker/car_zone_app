import 'package:car_zone/helpers/product_states.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

import '../constants/constants.dart';
import '../models/brand.dart';
import '../models/product.dart';

class ProductCubit extends Cubit<ProductStates> {
  ProductCubit() : super(InitializeState());
  final box = GetStorage();
  late List<Brand> brands = [];
  late String engine_cylinders;
  XFile? main_image;
  late String title, description, car_status, fuel_type, model;
  late int user_id;
  List<XFile?>? subImages;
  String? latitude, longitude;
  late int price, province_id;
  int? brand_id;
  List<XFile?> image = [];
  List<Product> products = [];
  Product? product;
  late String brandName;
  String resultMessage = "";
  int? update;
  List<Product> userProducts = [];

  Future<void> getAllProducts() async {
    emit(InitializeState());

    final response = await dio.get(Constants.PRODUCTPATH);

    products = (response.data['data'] as List)
        .map((e) => Product.fromJson(e))
        .toList();

    emit(FetchedState(products: products));
  }

  int? product_id;
  Dio dio = Dio();

  getUserProducts() async {
    int userID = box.read('user_id');
    userProducts = [];
    await getAllProducts();
    if (products.length != 0 || products.isNotEmpty)
      products.forEach((product) {
        if (product.user_id == userID) userProducts.add(product);
      });
    if (userProducts.length != 0 || userProducts.isNotEmpty)
      emit(FetchedUserProductsState(products: userProducts));
  }

  void sortProducts(SORTBYOPTIONS option) {
    List<Product> sorted = [];
    sorted = List<Product>.from(products);

    switch (option) {
      case SORTBYOPTIONS.highToLow:
        sorted.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SORTBYOPTIONS.lowToHigh:
        sorted.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SORTBYOPTIONS.atoz:
        sorted.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
        break;
      case SORTBYOPTIONS.ztoa:
        sorted.sort(
          (a, b) => b.title.toLowerCase().compareTo(a.title.toLowerCase()),
        );
        break;
    }

    products = sorted;
    emit(FetchedState(products: products));
  }

  getSpecificProduct({required int productID}) async {
    await findProduct(productID: productID);
  }

  findProduct({required int productID}) async {
    // emit(InitializeState());
    product = products.where((product) => product.id == productID).first;
    if (product != null) return;
  }

  FormData formData = FormData();
  Future<dynamic> addProduct({
    required String title,
    required String description,
    required double price,
    required String car_status,
    required int model_car,
    required int engine_number,
    required String fuel_type,
    double? latitude,
    double? longitude,
    required int brand_id,
    required int province_id,
    required int user_id,
    XFile? main_image,
    List<XFile?>? subImages,
  }) async {
    formData = FormData.fromMap({
      "title": title,
      "description": description,
      "price": price,
      "brand_id": brand_id,
      "car_status": car_status,
      "engine_number": engine_number,
      "fuel_type": fuel_type,
      "province_id": province_id,
      "subImages": subImages,
      'main_image': main_image,
      "user_id": box.read('user_id'),
      "model_car": model_car,
    });

    if (subImages != null && subImages.isNotEmpty) {
      for (var image in subImages) {
        if (image != null) {
          formData.files.add(
            MapEntry(
              "sub_images[]", // IMPORTANT: backend array name
              await MultipartFile.fromFile(
                image.path,
                filename: image.path.split('/').last,
              ),
            ),
          );
        }
      }
    }

    // MAIN IMAGE (must be a File)
    if (main_image != null) {
      formData.files.add(
        MapEntry(
          "main_image",
          await MultipartFile.fromFile(
            main_image.path,
            filename: main_image.path.split('/').last,
          ),
        ),
      );
    }
    try {
      Response response = await dio.post(
        Constants.PRODUCTPATH,
        data: formData,
        options: Options(
          headers: {
            "Authorization":
                "Bearer 151|8aAuPLyoL7NTttU58h1ONUSd8Tfi9RqHUFrbwKMYc36929b4",
            "Accept": "application/json",
          },
        ),
      );
      if (response.statusMessage == 'OK' && response.data != null) {
        final result = response.data!;
        await getAllProducts();

        return resultMessage = "تم اضافة المنتج بنجاح";
      }
    } on DioException catch (e) {
      resultMessage = e.toString();
      if (e.response?.statusCode == 422) {
        final msg = map422Error(e.response!.data);
        throw Exception(msg);
      }
    } catch (e) {
      resultMessage = "Failed to create product: ${e.toString()}";
    }
    return resultMessage = "تم اضافة المنتج بنجاح";
  }

  String map422Error(dynamic data) {
    if (data is Map && data.containsKey("errors")) {
      final errors = data["errors"] as Map<String, dynamic>;
      return errors.values.first[0];
    }
    return "بيانات غير صحيحة";
  }

  Future<dynamic> updateProduct({
    required String title,
    required int product_id,
    required String description,
    required double price,
    required int brand_id,
    required String car_status,
    required String fuel_type,
    int? latitude,
    int? longitude,
    required int province_id,
    XFile? main_image,
    required int model_car,
    required int user_id,
    required List<XFile?>? subImages,
    required int engine_number,
  }) async {
    formData = FormData.fromMap({
      "title": title,
      "description": description,
      "price": price,
      "brand_id": brand_id,
      "car_status": car_status,
      "engine_number": engine_number,
      "fuel_type": fuel_type,
      "province_id": province_id,
      "subImages": subImages,
      "user_id": user_id,
      "model_car": model_car,
    });
    if (subImages != null && subImages.isNotEmpty) {
      for (var image in subImages) {
        if (image != null) {
          formData.files.add(
            MapEntry(
              "sub_images[]", // IMPORTANT: backend array name
              await MultipartFile.fromFile(
                image.path,
                filename: image.path.split('/').last,
              ),
            ),
          );
        }
      }
    }

    getSpecificProduct(productID: product_id);
    if (product != null) {
      try {
        Response response = await dio.post(
          Constants.PRODUCTPATH + "/${product!.id}",
          data: formData,
          options: Options(
            headers: {
              "Authorization":
                  "Bearer 151|8aAuPLyoL7NTttU58h1ONUSd8Tfi9RqHUFrbwKMYc36929b4",
              "Accept": "application/json",
            },
          ),
        );
        final result = response.data;
        if (result != null) {
          await getAllProducts();
          resultMessage = (result!['message'] + result!['success'].toString());

          // products = await getAllProducts();
        }
      } on DioException catch (e) {
        resultMessage = e.toString();
        return;
      } catch (e) {
        resultMessage = "Failed to create product: ${e.toString()}";
        return;
      }
    }
  }

  //Delete product function

  Future<dynamic> deleteProduct({required int product_id}) async {
    getSpecificProduct(productID: product_id);
    print(product_id);
    print(product);
    if (product != null) {
      try {
        Response response = await dio.delete(
          Constants.PRODUCTPATH + "/${product!.id}",
          options: Options(
            headers: {
              "Authorization":
                  "Bearer 151|8aAuPLyoL7NTttU58h1ONUSd8Tfi9RqHUFrbwKMYc36929b4",
              "Accept": "application/json",
            },
          ),
        );
        var result = response.data;
        if (result != null) {
          await getAllProducts();
          resultMessage = result!['message'];
        }
      } on DioException catch (e) {
        resultMessage = e.toString();
      } catch (e) {
        resultMessage = "Failed to delete the product: ${e.toString()}";
      }
      return resultMessage;
    }
  }

  //End delete product function

  /// Returns a Map with keys 'governate' and 'province' from a province ID.
  /// provinceId is the index of the province in its governate list.
  Map<String, String>? getProvinceAndGovernate(
    int provinceId,
    Map<String, List<String>> provincesMap,
  ) {
    for (var entry in provincesMap.entries) {
      String governate = entry.key;
      List<String> provinceList = entry.value;

      if (provinceId >= 0 && provinceId < provinceList.length) {
        // provinceId matches this list
        return {'governate': governate, 'province': provinceList[provinceId]};
      }
    }

    return null; // Not found
  }
}
