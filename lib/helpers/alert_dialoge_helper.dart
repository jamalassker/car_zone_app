import 'package:flutter/material.dart';

class AlertDialogHelper {
  AlertDialogHelper._();
  static AlertDialogHelper? instance;
  static AlertDialogHelper? get getInstance {
    if (instance == null) instance = AlertDialogHelper._();
    return instance!;
  }

  Future<bool> showDeleteDialog(
    BuildContext context, {
    bool? isDelete = false,
    required String alertTitle,
    required String alertMessage,
  }) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              content: Text(
                alertMessage,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              actionsAlignment: MainAxisAlignment.spaceEvenly,
              actions: [
                // Cancel button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    TextButton(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey.shade300,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context, false);
                      },
                      child: Center(
                        child: Text(
                          isDelete == true ? "إلغاء" : "حسنا",
                          style: TextStyle(color: Colors.black87, fontSize: 16),
                        ),
                      ),
                    ),

                    // Confirm Delete button
                    isDelete == true
                        ? TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.red.shade600,
                              padding: EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pop(context, true);
                            },
                            child: Text(
                              isDelete == false ? "حذف" : "موافق",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          )
                        : Container(),
                  ],
                ),
              ],
            );
          },
        ) ??
        false;
  }
}
