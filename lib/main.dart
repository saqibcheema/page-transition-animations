import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/*
    {_createTransition} in this function I define who make the transition in any page.
    I also set transition for forward and backward.
    Pass two parameter one is on which page we route and second one is bool parameter that its forward or backward only pass true if its backward
*/

PageRouteBuilder<dynamic> _createTransition(Widget page,bool backward){
  return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionDuration: Duration(seconds: 1),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final begin = backward ? const Offset(-1.0, 0.0) : const Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.ease;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      }
  );
}

    // Main Page Code

class MainPageTransition extends StatelessWidget {
  const MainPageTransition({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Main Screen'),centerTitle: true,backgroundColor: Color(0xFFFF9B00),automaticallyImplyLeading: false,),
      body: Stack(
        children: [
          Container(
            color: Colors.white,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: FlutterLogo(
                  size: 200,
                  style: FlutterLogoStyle.horizontal,
                  textColor: Color(0xFFFF9B00),
                ),
              )
            ]
          ),
          Positioned(
            bottom: 40,
              right: 30,
              child: FloatingActionButton(
                onPressed: (){
                  Navigator.push(context, _createTransition(Page2(),false));
                },
                tooltip: 'Increment',
                backgroundColor: Color(0xFFFF9B00),
                child: const Icon(Icons.arrow_forward),
              ),
          )
        ],
      ),
    );
  }
}

    //Second Page Code
class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Screen 2'),centerTitle: true,backgroundColor: Color(0xFFFF9B00),automaticallyImplyLeading: false,),
      body: Stack(
        children: [
          Container(
            color: Colors.white,
          ),
          Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: FlutterLogo(
                    size: 200,
                    style: FlutterLogoStyle.horizontal,
                    textColor: Color(0xFFFF9B00),
                  ),
                )
              ]
          ),
          Positioned(
            bottom: 40,
            right: 30,
            child: FloatingActionButton(
              onPressed: (){
                Navigator.push(context, _createTransition(MainPageTransition(),true));
              },
              backgroundColor: Color(0xFFFF9B00),
              child: const Icon(Icons.arrow_back),
            ),
          )
        ],
      ),
    );
  }
}



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainPageTransition(),
    );
  }
}


