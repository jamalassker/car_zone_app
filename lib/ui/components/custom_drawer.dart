import 'dart:io';

import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:car_zone/ui/components/custom_alert.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<BrandsCubit>();
    final box = GetStorage();

    return box.read('user_id') != null
        ? Drawer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blueAccent),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            clipBehavior: Clip.antiAlias,
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(40),
                              border: BoxBorder.all(
                                color: Colors.grey.shade600,
                                width: 1,
                              ),
                            ),
                            child: Image.file(
                              File(
                                box.read("user_image") ??
                                    "assets/icons/avatar.webp",
                              ),
                              fit: BoxFit.fill,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            // box.read('name'),
                            box.read("user_name") ?? "Jamal Assker",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            box.read('user_email') ?? 'jamalassker@gmail.com',
                            style: TextStyle(fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    context.setLocale(const Locale('ar'));
                  },
                  child: const Text('العربية'),
                ),

                ElevatedButton(
                  onPressed: () {
                    context.setLocale(const Locale('en'));
                  },
                  child: const Text('English'),
                ),

                InkWell(
                  onTap: () async {
                    if (box.read("user_id") != null) {
                      customLogoutAlert(context: context);
                    }
                  },

                  child: ListTile(
                    leading: Icon(Icons.logout),
                    title: Text("Logout"),
                  ),
                ),
              ],
            ),
          )
        : Container();
  }
}
