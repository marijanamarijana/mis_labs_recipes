import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mis_labs_2_api/screens/favorites_screen.dart';
import 'package:mis_labs_2_api/screens/home_category_screen.dart';
import 'package:mis_labs_2_api/screens/meals_screen.dart';
import 'package:mis_labs_2_api/screens/random_recipe_screen.dart';
import 'package:mis_labs_2_api/screens/recipe_screen.dart';
import 'package:mis_labs_2_api/services/notification_service.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService.requestPermission();
  await NotificationService.init();
  await NotificationService.setupPushNotifications();

  String? token = await FirebaseMessaging.instance.getToken();
  print("FCM token: $token");

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
      return MaterialApp(
        title: 'Recipes App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        ),
        initialRoute: "/",
        routes: {
          "/": (context) => const HomePage(title: 'Choose'),
          "/meals": (context) => const MealsPage(),
          "/recipe": (context) => const RecipeDetailsPage(),
          "/random": (context) => const RandomRecipeDetailsPage(),
          "/favorites": (context) => const FavoritesPage(),
        },
      );
    }
  }
