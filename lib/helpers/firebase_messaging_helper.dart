import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class FirebaseMessagingHelper{
    FirebaseMessagingHelper._();
    FirebaseMessaging _fbMessaging=FirebaseMessaging.instance;
    static FirebaseMessagingHelper? instance;
    static FirebaseMessagingHelper? get getInstance{
        if(instance==null)
        instance=FirebaseMessagingHelper._();
        return instance!;
    }
    FlutterLocalNotificationsPlugin notificationPlugin=FlutterLocalNotificationsPlugin();
  Future<String?>  getToken()async{
  String? fcmToken= await _fbMessaging.getToken();
  return fcmToken;

    }
    Future<void> requestPermission()async{
  NotificationSettings settings=   await _fbMessaging.requestPermission(
    alert: true,
    sound: true,
    badge: true
  );
    }
  
 sendOnAppMessages(){
    FirebaseMessaging.onMessage.listen((x){
// showNotifications(x);   

 });
      FirebaseMessaging.onMessageOpenedApp.listen((x){
     print("On messageOpenedApp notification is : ${x.notification?.title}");
    });
    

  }

 Future<void> localNotificatiosIntialization() async{
    AndroidInitializationSettings androidLocalSetiings=AndroidInitializationSettings('ic_launcher');
    DarwinInitializationSettings iphoneLocalSettings=DarwinInitializationSettings(

    );

    final InitializationSettings settings=InitializationSettings(
     android: androidLocalSetiings,
     iOS: iphoneLocalSettings
    );
    await notificationPlugin.initialize(settings);
  }
  Future<void> showNotifications() async{
    AndroidNotificationDetails details=AndroidNotificationDetails("channelId", "channelName",priority: Priority.max,
    enableVibration: true,enableLights: true
    );
    NotificationDetails platformDetails=NotificationDetails(
      android: details
    );
    await notificationPlugin.show(0, "message?.notification?.title", "Testing on Local", platformDetails);
  }
}