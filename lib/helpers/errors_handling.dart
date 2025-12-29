import 'package:dio/dio.dart';

class ErrorsManager {
  Dio dio = Dio();
  errorManager({required Future<dynamic> Function() onDoFunction}) async {
    try {
      await onDoFunction();
    } on DioException catch (e) {
      switch (e) {
        case DioException.connectionTimeout:
          return "Fetching data failed because of:  ${e.message}...";
        case DioException.badResponse:
          return "The following error occured: ${e.error}";
      }
    }
    // if (e.type == DioExceptionType.connectionTimeout) {
    //   return "Fetching data ${e.message}...";
    // }
    //
    //
    // if (e.error != null) {
    //   return "The following error occured: ${e.error}";
    // }    }
    catch (e) {
      return "Unknown Error";
    }
  }
}
