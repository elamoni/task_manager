//import 'package:flutter/cupertino.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/app.dart';
import 'package:task_manager/providers/auth_provider.dart';

void main (){

  runApp(
      MultiProvider(providers: [
        ChangeNotifierProvider(create: (_)=> AuthProvider())
      ],
      child: TaskManagerApp(),
      //TaskManagerApp()

      )
      );

}