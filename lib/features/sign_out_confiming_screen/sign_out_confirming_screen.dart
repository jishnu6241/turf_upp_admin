import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:turfupp_admin/custom_wigets/custom_alert_dialog.dart';
import 'package:turfupp_admin/features/LOGIN/login_screen.dart';

class SignOutConfirmingScreen extends StatelessWidget {
  const SignOutConfirmingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomAlertDialog(
      title: 'Sign Out',
      description: 'Are you sure you want to sign out?',
      primaryButton: 'Sign Out',
      secondaryButton: 'Cancel',
      onPrimaryPressed: () async {
        await Supabase.instance.client.auth.signOut();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      },
      onSecondaryPressed: () {
        // Perform sign out logic here
        Navigator.pop(context);
      },
    );
  }
}
