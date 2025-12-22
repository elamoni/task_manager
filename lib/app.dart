import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/splash_screen.dart';




class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});
  static GlobalKey <NavigatorState> navigator = GlobalKey<NavigatorState>();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        textTheme:TextTheme (
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),


        inputDecorationTheme: InputDecorationTheme(
          fillColor: Colors.white,
          filled: true,
          //hintText:'Email',
          hintStyle: TextStyle(color: Colors.grey),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          //errorBorder:

        ),

        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: Colors.green,
            fixedSize: Size.fromWidth(double.maxFinite),
          padding: EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          )


          ),
        )

      ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
