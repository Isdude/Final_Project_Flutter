import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';

// Import semua halaman
import 'pages/get_started_page.dart';
import 'pages/login.dart';
import 'pages/signup.dart';
import 'pages/home.dart';
import 'pages/news_detail_page.dart';
import 'pages/profile_page.dart';
import 'models/news_article.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // daftar route
      routes: {
        "/get-started": (context) => const GetStarted(),
        "/login": (context) => LoginPage(),
        "/signup": (context) => const SignUpPage(),
        "/home": (context) => const HomePage(
              username: "Muhamad Isa Daud",
              userEmail: "isdude@gmail.com",
            ),
        // Route news detail -> dummy (buat jaga² kalau dipanggil lewat route)
        "/news": (context) => NewsDetailPage(
              article: NewsArticle(
                title: "Default News Title",
                description: "Default news description goes here.",
                url: "",
                urlToImage: "https://example.com/default_news_image.png",
                publishedAt: "2025-08-29",
                sourceName: "Default Source",
                content: "Default news content goes here.",
              ), username: 'Muhamad Isa Daud', email: 'isdude@gmail.com',
            ),
        "/profile": (context) => const ProfilePage(
              username: "Muhamad Isa Daud",
              email: "isdude@gmail.com",
            ),
      },

      // splash screen jadi home awal
      home: AnimatedSplashScreen(
        splash: 'assets/image/logo.png',
        splashIconSize: 2100,
        backgroundColor: Colors.white,
        duration: 8100,
        nextScreen: const GetStarted(), // ke halaman get started
      ),
    );
  }
}
