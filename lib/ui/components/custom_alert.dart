import 'package:flutter/cupertino.dart';
import 'package:get_storage/get_storage.dart';

import '../../helpers/alert_dialoge_helper.dart';

void customLogoutAlert({required BuildContext context}) async {
  AlertDialogHelper alert = AlertDialogHelper.getInstance!;
  final box = GetStorage();

  bool confirmed = await alert.showDeleteDialog(
    context,
    isDelete: true,
    alertTitle: "هل أنت متأكد؟",
    alertMessage: "سيتم تسجيل الخروج؟",
  );
  if (!confirmed) return;
  if (confirmed) {
    if (box.read('user_id') != null) {
      box.remove("user_id");
    }
    Navigator.pushNamed(context, 'auth');
  }
}

void customLoginAlert({required BuildContext context}) async {
  AlertDialogHelper alert = AlertDialogHelper.getInstance!;
  final box = GetStorage();

  bool confirmed = await alert.showDeleteDialog(
    context,
    isDelete: true,
    alertTitle: "تنبية!",
    alertMessage: "يجب تسجيل الدخول اولا",
  );
  if (!confirmed) return;
  if (confirmed) {
    if (box.read('user_id') != null) {
      box.remove("user_id");
    }
    Navigator.pushNamed(context, 'auth');
  }
}
