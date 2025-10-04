import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Demo PageView",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController myPageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: myPageController,
            scrollDirection: Axis.vertical,
            children: [
              buildPage("Page 1", Colors.green),
              buildPage("Page 2", Colors.red),
              buildPage("Page3", Colors.blue),
            ],
          ),
          Container(
            alignment: Alignment.bottomCenter,
            margin: EdgeInsets.only(bottom: 50),
            child: SmoothPageIndicator(controller: myPageController, count: 3),
          ),
        ],
      ),
    );
  }

  Widget buildPage(String title, Color color) {
    return Container(
      margin: EdgeInsets.zero,
      color: color,
      child: Center(
        child: Text(title, style: TextStyle(fontSize: 50, color: Colors.white)),
      ),
    );
  }
}
