import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'Data/login_page.dart';
import 'Data/home_page.dart';
import 'Data/user_data.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Cek status login saat aplikasi dimulai
  final prefs = await SharedPreferences.getInstance();
  final String? savedEmail = prefs.getString('user_email');
  final bool isLoggedIn = savedEmail != null;
  
  String? fullName;
  if (isLoggedIn && userData.containsKey(savedEmail)) {
    fullName = userData[savedEmail]!['fullName'];
  }
  
  runApp(MyApp(isLoggedIn: isLoggedIn, fullName: fullName));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final String? fullName;
  
  const MyApp({super.key, this.isLoggedIn = false, this.fullName});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Login UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: isLoggedIn && fullName != null 
          ? HomePage(fullName: fullName!) 
          : const LoginPage(),
    );
  }
}