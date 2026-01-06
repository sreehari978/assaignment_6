import 'package:assaignment_6/hive.dart';
import 'package:assaignment_6/models/cart_item.dart';
import 'package:assaignment_6/screens/login_screen.dart';
import 'package:assaignment_6/screens/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(VendorAdapter());
  await Hive.openBox<Vendor>("vendorBox");

  final prefs = await SharedPreferences.getInstance();
  final loggedIn = prefs.getBool("isLoggedIn") ?? false;

  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: VendorApp(loggedIn),
    ),
  );
}

class VendorApp extends StatelessWidget {
  final bool loggedIn;
  const VendorApp(this.loggedIn, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: !loggedIn ? const RegisterScreen() : const LoginScreen(),
    );
  }
}
