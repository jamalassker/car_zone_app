import 'package:image_picker/image_picker.dart';

class AddCarValidators {
  static String? requiredText(String? v, {int min = 1}) {
    if (v == null || v.trim().isEmpty) return "هذا الحقل مطلوب";
    if (v.length < min) return "الحد الأدنى $min أحرف";
    return null;
  }

  static String? engineNumber(String? v) {
    if (v == null || v.isEmpty) return "رقم المحرك مطلوب";
    if (!RegExp(r'^\d+$').hasMatch(v)) return "يجب إدخال أرقام فقط";
    if (v.length > 4) return "رقم المحرك لا يتجاوز 4 أرقام";
    if (int.parse(v) <= 0) return "رقم المحرك غير صالح";
    return null;
  }

  static String? provinceId(String? v) {
    if (v == null || v.isEmpty) return "المحافظة مطلوبة";
    final id = int.tryParse(v);
    if (id == null) return "قيمة غير صالحة";
    if (id < 0 || id > 4) return "المحافظة غير صالحة";
    return null;
  }

  static String? price(String? v) {
    final p = double.tryParse(v ?? "");
    if (p == null || p <= 0) return "السعر غير صالح";
    return null;
  }

  static String? latitude(String? v) {
    final lat = double.tryParse(v ?? "");
    if (lat == null || lat < -90 || lat > 90) {
      return "خط العرض غير صحيح";
    }
    return null;
  }

  static String? longitude(String? v) {
    final lon = double.tryParse(v ?? "");
    if (lon == null || lon < -180 || lon > 180) {
      return "خط الطول غير صحيح";
    }
    return null;
  }

  static String? subImages(List<XFile?>? images) {
    if (images == null || images.length < 2) {
      return "يجب إضافة صورتين على الأقل";
    }
    return null;
  }
}
