// ignore: depend_on_referenced_packages
import 'package:bandar_motor/shared/cubits/fetch_cubit/address_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/balance_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/bank_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_count_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/order_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/seller_order_cubit.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';
import 'dart:io';
import 'package:bandar_motor/app/cart/cubits/cart_cubit.dart';
import 'package:bandar_motor/app/splash_screen/splash_screen_page.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/auth_cubit.dart';
import 'package:bandar_motor/shared/cubits/auth_cubit/profile_cubit.dart';
import 'package:bandar_motor/shared/cubits/fetch_cubit/fetch_cubit.dart';
import 'package:bandar_motor/shared/cubits/theme_cubit/theme_cubit.dart';
import 'package:bandar_motor/shared/cubits/theme_cubit/theme_state.dart';
import 'package:bandar_motor/shared/languages/app_localization_delegate.dart';
import 'package:bandar_motor/shared/languages/language_provider.dart';
import 'package:bandar_motor/shared/styles/theme_style.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:provider/provider.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void configLoading() {
  EasyLoading.instance
    ..displayDuration = const Duration(milliseconds: 2000)
    ..indicatorType = EasyLoadingIndicatorType.fadingCircle
    ..loadingStyle = EasyLoadingStyle.dark
    ..backgroundColor = Colors.black54
    ..indicatorSize = 45.0
    ..radius = 10.0
    ..progressColor = Colors.black87
    ..backgroundColor = Colors.black87
    ..indicatorColor = Colors.white
    ..textColor = Colors.white
    ..maskColor = Colors.black.withOpacity(0.5)
    ..userInteractions = false
    ..dismissOnTap = false;
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  HttpOverrides.global = MyHttpOverrides();

  if (Platform.isAndroid) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: 'AIzaSyCTtqeaxy1Q2rxLjHVaNU-Nyvr1MbjT3KU',
          appId: '1:749900378762:android:a53334c6fb091d3cef3373',
          messagingSenderId: '749900378762',
          projectId: 'testingbandor'),
      name: 'Bandar Motor',
      // options: DefaultFirebaseOptions.android,
    );
  }

  OneSignal.initialize('4434a307-21ee-4a3e-9fe4-93648e6b5e23');
  OneSignal.Notifications.requestPermission(true);

  runApp(MultiBlocProvider(providers: [
    BlocProvider<AuthCubit>(
      create: (context) => AuthCubit(),
    ),
    BlocProvider<AddressCubit>(
      create: (context) => AddressCubit(),
    ),
    BlocProvider<BankCubit>(
      create: (context) => BankCubit(),
    ),
    BlocProvider<ProfileCubit>(
      create: (context) => ProfileCubit(),
    ),
    BlocProvider<FetchCubit>(
      create: (context) => FetchCubit(),
    ),
    BlocProvider<ThemeCubit>(
      create: (context) => ThemeCubit(),
    ),
    BlocProvider<CartCubit>(
      create: (context) => CartCubit(),
    ),
    BlocProvider<OrderCubit>(
      create: (context) => OrderCubit(),
    ),
    BlocProvider<BalanceCubit>(
      create: (context) => BalanceCubit(),
    ),
    BlocProvider<OrderCountCubit>(
      create: (context) => OrderCountCubit(),
    ),
    BlocProvider<SellerOrderCubit>(
      create: (context) => SellerOrderCubit(),
    ),
  ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  LanguageProvider languageProvider = LanguageProvider();

  @override
  void initState() {
    configLoading();
    getCurrentLanguage();
    BlocProvider.of<ThemeCubit>(context).onLoadDataTheme(context);
    super.initState();
  }

  void getCurrentLanguage() async {
    languageProvider.language =
        await languageProvider.languagePreferences.getLanguage();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeState>(
        bloc: BlocProvider.of<ThemeCubit>(context),
        builder: (context, stateTheme) {
          return ChangeNotifierProvider(create: (_) {
            return languageProvider;
          }, child:
              Consumer<LanguageProvider>(builder: (context, value, child) {
            return MaterialApp(
              title: 'Bandar Motor',
              locale: Locale(languageProvider.language, ''),
              supportedLocales: const [Locale('id', ''), Locale('en', '')],
              localizationsDelegates: const [
                AppLocalizationsDelegate(),
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              localeResolutionCallback: (locale, supportedLocales) {
                for (var supportedLocale in supportedLocales) {
                  if (supportedLocale.languageCode == locale?.languageCode &&
                      supportedLocale.countryCode == locale?.countryCode) {
                    return supportedLocale;
                  }
                }
                return supportedLocales.first;
              },
              theme: lightTheme,
              darkTheme: darkTheme,
              themeMode: stateTheme is DarkThemeState
                  ? ThemeMode.dark
                  : ThemeMode.light,
              home: const SplashScreenPage(),
              builder: EasyLoading.init(),
            );
          }));
        });
  }
}
