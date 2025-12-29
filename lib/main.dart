import 'package:car_zone/helpers/auth_cubit.dart';
import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:car_zone/helpers/favorite_cubit.dart';
import 'package:car_zone/helpers/firebase_messaging_helper.dart';
import 'package:car_zone/helpers/product_cubit.dart';
import 'package:car_zone/helpers/search_cubit.dart';
import 'package:car_zone/ui/screens/add_car_screen.dart';
import 'package:car_zone/ui/screens/auth_screen.dart';
import 'package:car_zone/ui/screens/brand_screen.dart';
import 'package:car_zone/ui/screens/car_details_screen.dart';
import 'package:car_zone/ui/screens/client_products_screen.dart';
import 'package:car_zone/ui/screens/favorite_screen.dart';
import 'package:car_zone/ui/screens/home_screen.dart';
import 'package:car_zone/ui/screens/main_screen.dart';
import 'package:car_zone/ui/screens/profile_screen.dart';
import 'package:car_zone/ui/screens/splash_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';

import 'firebase_options.dart';

Future<void> handleMessages(RemoteMessage message) async {}
void main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  ); // only here

  //////////

  final messaging = FirebaseMessaging.instance;

  final settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  // It requests a registration token for sending messages to users from your App server or other trusted server environment.
  String? token = await messaging.getToken();

  print('Registration Token=$token');

  FirebaseMessaging.onBackgroundMessage(handleMessages);
  FirebaseMessagingHelper? helper = FirebaseMessagingHelper.getInstance;
  helper?.sendOnAppMessages();
  helper?.localNotificatiosIntialization();

  //////////////////////////////
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('ar'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (ctx) => BrandsCubit()..getBrands()),
        BlocProvider(create: (ctx) => SearchCubit()),
        BlocProvider(create: (ctx) => AuthCubit()),
        BlocProvider(create: (ctx) => FavoriteCubit()),
        BlocProvider(create: (ctx) => ProductCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: context.locale,
        supportedLocales: context.supportedLocales,
        localizationsDelegates: context.localizationDelegates,
        themeMode: ThemeMode.system,
        routes: {
          'splash': (ctx) => SplashScreen(),
          'main': (ctx) => MainScreen(),
          'favorite': (ctx) => FavoiriteScreen(isFav: true),
          'profile': (ctx) => ProfileScreen(),
          'auth': (ctx) => AuthScreen(authType: 0),
          'register': (ctx) => AuthScreen(authType: 1),
          'client': (ctx) => ClientProductsScreen(),
          'home': (ctx) => HomeScreen(type: true),
          'brand': (ctx) => BrandScreen(),
          'details': (ctx) => CarDetailsScreen(product: null),
          'add': (ctx) =>
              AddCarScreen(dropdownMenuEntriesforYemeniProvinces: []),
        },
        initialRoute: 'auth',
        darkTheme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Almarai',

          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.blue,
            brightness: Brightness.dark,
          ),
        ),
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: "Almarai",
          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.blue,
            brightness: Brightness.light,
          ),
        ),
      ),
    );
  }
}
