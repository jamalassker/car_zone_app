import "package:flutter/material.dart";
import "package:url_launcher/url_launcher.dart";

class Constants {
  static const String REGISTERPATH =
      "https://carzone.dev-options.com/api/register_by_email";
  static const String LOGINPATH = "https://carzone.dev-options.com/api/login";
  static const String BRANDPATH = "https://carzone.dev-options.com/api/brands";
  static const String PRODUCTPATH =
      "https://carzone.dev-options.com/api/products";
  static const Icon MAINIMAGEICON = Icon(Icons.person);
  Future<void> openWhatsApp({required String phone}) async {
    final String phoneNumber = phone; // Example: "967772850372"
    final String message = "مرحباً، أود التواصل معكم";
    final Uri whatsappUri = Uri.parse(
      "https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}",
    );

    if (!await launchUrl(whatsappUri, mode: LaunchMode.externalApplication)) {
      throw Exception("لم يتم فتح واتساب");
    }
  }

  static Color fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  //theme
  //
  //colors
  static const Color mainColor = Color(0xffdae0e7);
  static const Color appBarColor = Color(0xff2f4f9f);
  static const Color SECONDCOLOR = Color(0xff7491DF);
}

enum SORTBYOPTIONS { highToLow, atoz, ztoa, lowToHigh }
