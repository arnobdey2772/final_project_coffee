import 'package:final_project_coffee/home.dart';
import 'package:final_project_coffee/signup.dart';
import 'package:final_project_coffee/auth/auth_gate.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
void main() async{
  await Supabase.initialize(
    anonKey: "sb_publishable_Ph7qvTdWmo35yZd5PmjBlw_sTNFkAhl",
    url: "https://rdeglmpgioowniqzdsxf.supabase.co",
  );
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthGate(),
    );

  }
}

