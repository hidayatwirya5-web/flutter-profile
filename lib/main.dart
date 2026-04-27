import 'package:flutter/material.dart';
import 'package:linkedin_4_5/page/beranda_page.dart';
import 'package:linkedin_4_5/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;

  // Variabel baru untuk menampung data input
  String globalSummary = "Belum ada summary";
  String globalExperience = "Belum ada pengalaman";

  @override
  Widget build(BuildContext context) {
    // List halaman tetap ada, tapi kita kirim data ke dalamnya
    final List<Widget> _page = [
      BerandaPage(
        currentSummary: globalSummary,
        currentExperience: globalExperience,
        onUpdate: (newSummary, newExp) {
          setState(() {
            globalSummary = newSummary;
            globalExperience = newExp;
          });
        },
      ),
      ProfilePage(
        summary: globalSummary,
        experience: globalExperience,
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _page[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}