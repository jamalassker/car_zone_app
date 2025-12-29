import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_storage/get_storage.dart';

import '../../models/product.dart';
import '../components/custom_alert.dart';
import '../components/custom_features.dart';

class CarDetailsScreen extends StatefulWidget {
  late Product? product;
  CarDetailsScreen({super.key, required this.product});
  @override
  State<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends State<CarDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Product product = ModalRoute.settingsOf(context)?.arguments as Product;
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey,

                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Image.asset(
                  width: double.infinity,
                  "assets/images/download.jpg",
                  fit: BoxFit.fill,
                ),
              ),
            ),
            SizedBox(height: 30),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(product.title, style: TextStyle(fontSize: 24)),

                Text(
                  "\$${product.price}",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                ),
              ],
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                custom_features(
                  text1: 'Engine',
                  text2: product.engine_number == null
                      ? "4"
                      : product.engine_number.toString(),
                  icon: FontAwesomeIcons.sliders,
                ),
                custom_features(
                  text1: 'Fuel',
                  text2: product.fuel_type,
                  icon: FontAwesomeIcons.gasPump,
                ),
                custom_features(
                  text1: 'Status',
                  text2: product.car_status,
                  icon: FontAwesomeIcons.calendar,
                ),
              ],
            ),
            SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                custom_features(
                  text1: 'Model',
                  text2: product.model_car == null
                      ? "2025"
                      : product.model_car.toString(),
                  icon: FontAwesomeIcons.markdown,
                ),
                custom_features(
                  text1: 'Max Speed',
                  text2: '200 KM/H',
                  icon: FontAwesomeIcons.gaugeHigh,
                ),
                custom_features(
                  text1: 'Transmission',
                  text2: 'Automatic',
                  icon: FontAwesomeIcons.meteor,
                ),
              ],
            ),
            SizedBox(height: 30),

            Text(
              "Car Details",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing \n elit."
              "Sed do eiusmod tempor incididunt ut labore et \n dolore  ."
              "Ut enim ad minim veniam, quis nostrud \n exercitation ullamco laboris.",
              maxLines: 4,
              textAlign: TextAlign.start,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 6,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: Color(0xff2f4f9f),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        "Buy Now",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 5),
                Expanded(
                  flex: 4,
                  child: InkWell(
                    onTap: () async {
                      final box = GetStorage();
                      if (box.read("user_id") == null)
                        customLoginAlert(context: context);
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Color(0xffdae0e7),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          "Message Seller",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
