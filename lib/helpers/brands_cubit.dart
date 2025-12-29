import 'package:car_zone/constants/constants.dart';
import 'package:car_zone/helpers/brands_states.dart';
import 'package:car_zone/models/product.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import '../models/brand.dart';
import '../models/user.dart';

class BrandsCubit extends Cubit<BrandsStates> {
  BrandsCubit() : super(InitializeState());
  Dio dio = Dio();

  final box = GetStorage();

  int? update;
  String? user_name;
  String? user_image;
  String? user_email;
  int? user_id;
  int? id;
  String brandName = "";
  String resultMessage = "";
  dynamic statusCode;
  dynamic foundItemValue;
  List<int> favorites = [];
  List<Product> sorted = [];
  List<Brand> brands = [];

  // User Auth //
  // Start Vars //

  Map<String, dynamic>? result;
  mapLooper({required Map map, final item}) {
    for (var entry in map.entries) {
      if (entry.value is Map) {
        Map subMap = entry.value as Map;
        for (var subEntry in subMap.entries) {
          if (subEntry.key == item) {
            foundItemValue = subEntry.value;
          }
        }
      }
    }
    return foundItemValue;
  }

  //  End Vars
  Future<dynamic> registerUser({
    required String name,
    required String email,
    required String password,
    String? google_id,
    String? image,
    String? phone,
  }) async {
    try {
      Response<Map<String, dynamic>?> response = await dio.post(
        Constants.REGISTERPATH,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
        data: User(name: name, email: email, password: password, image: image),
      );
      result = response.data!;
      if (result != null && result?['status'] == true) {
        user_id = mapLooper(map: result!, item: 'id');
        user_name = mapLooper(map: result!, item: 'name');
        user_image = mapLooper(map: result!, item: 'user_image');
        user_email = mapLooper(map: result!, item: 'email');
        if (user_email != null ||
            user_image != null ||
            user_name != null ||
            user_id != null) {
          box.write('user_id', user_id);
          box.write('user_name', user_name);
          box.write('user_email', user_email);
        }

        print(
          "${(box.read('user_id'), box.read('user_name'), box.read('user_email'))}",
        );
        return true;
      }
      print("Success: ${response.data}");
    } on DioException catch (e) {
      print("Status: ${e.response?.statusCode}");
      statusCode = e.response?.statusCode;
      print("Error: ${e.response?.data}");
      return false;
    } catch (e) {
      resultMessage = "Failed to register user: ${e.toString()}";
      return false;
    }
  }

  Future<dynamic> loginUser({
    required String email,
    required String password,
  }) async {
    Dio dio = Dio();
    resultMessage = "";
    Map<String, dynamic>? result;

    try {
      Response<Map<String, dynamic>?> response = await dio.post(
        Constants.LOGINPATH,
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
        data: User(email: email, password: password, name: ''),
      );

      result = response.data!;
      if (result != null ||
          result.length != 0 ||
          result.isNotEmpty ||
          result.entries.isNotEmpty) {
        user_id = mapLooper(map: result, item: "id");

        user_email = mapLooper(map: result, item: "email");
        user_name = mapLooper(map: result, item: "name");

        if (user_id != null) {}
      }
      // finalResult = User.fromJson(result);

      print("Success: ${response.data}");
    } on DioException catch (e) {
      print("Status: ${e.response?.statusCode}");
      print("Error: ${e.response?.data}");
    } catch (e) {
      resultMessage = "Failed to sign In the client: ${e.toString()}";
    }
    return resultMessage;
  }

  // End User Auth //

  getGovernateBasedOnProvinceID(int provinceID) {}
  getBrandNameFromID({int? brand_id, int? update}) async {
    if (update == 1) {
      findBrandName(brandID: int.parse(brand_id.toString()));
    }
  }

  Future<List<Brand>>? getAllBrands() async {
    List<dynamic>? result;

    Response<List<dynamic>> allBrands = await dio.get(
      Constants.BRANDPATH,
      options: Options(
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );
    result = allBrands.data;
    brands = result!.map((brand) {
      return Brand.fromJson(brand);
    }).toList();

    return brands;
  }

  findBrandName({required int brandID}) async {
    await getAllBrands()!;

    brandName = brands.where((brand) => brand.id == brandID).first.name;
  }

  getBrands() async {
    brands = await getAllBrands()!;
    // if (brands.length != 0) emit(FetchedState(brands: brands));
  }
}
