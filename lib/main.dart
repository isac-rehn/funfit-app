import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:funfit_app/app_localizations.dart';
import 'package:funfit_app/controllers/getxControllers/auth_controllers.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/leaderboard_controller.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/reel_controller.dart';
import 'package:funfit_app/controllers/getxControllers/maincontent/update_profile_controller.dart';
import 'package:funfit_app/controllers/getxControllers/theme_controller.dart';
import 'package:funfit_app/view/screens/splash_screen.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init(); // Initialize GetStorage

  final themeController = Get.put(ThemeController());
  final box = GetStorage();
  var themeMode = box.read('themeMode');

  if (themeMode != null) {
    themeController.selectedTheme.value =
        themeMode == 'dark' ? ThemeMode.dark : ThemeMode.light;
  } else {
    themeController.selectedTheme.value = ThemeMode.light;
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  final ThemeController themeController = Get.find();
  final AuthControllers authControllers = Get.put(AuthControllers());
  final LeaderBoardController leaderBoardController =
      Get.put(LeaderBoardController());

  @override
  Widget build(BuildContext context) {
    Size mediaQuerySize = MediaQuery.of(context).size;
    Get.put(UpdateProfileController());
    Get.put(ReelsController());

    return ScreenUtilInit(
      designSize: Size(mediaQuerySize.width, mediaQuerySize.height),
      child: Obx(() {
        return GetMaterialApp(
            theme: ThemeData.light(),
            darkTheme: ThemeData.dark(),
            themeMode: themeController.selectedTheme.value,
            debugShowCheckedModeBanner: false,
            supportedLocales: const [
              Locale('ur', ''), // Urdu
              Locale('en', ''), // English
            ],
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            localeResolutionCallback: (locale, supportedLocales) {
              for (var supportedLocale in supportedLocales) {
                if (supportedLocale.languageCode == locale?.languageCode) {
                  return supportedLocale;
                }
              }
              return supportedLocales.first;
            },
            home: const SplashScreen());
      }),
    );
  }
}
