import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:turfupp_admin/features/LOGIN/login_screen.dart';
import 'package:turfupp_admin/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://esmktidzdqntkadtcopb.supabase.co',
    publishableKey: 'sb_publishable_a_ynUw7lvB7RWfAFRtvWig_Ckf0Q8fL',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: LoginScreen(),
    );
  }
}
