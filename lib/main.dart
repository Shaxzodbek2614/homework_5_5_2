
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Heart Pulse Animations',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.red),
      home: const DemoHome(),
    );
  }
}

class DemoHome extends StatelessWidget {
  const DemoHome({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Heart Pulse – 4 usul'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Built‑in Implicit'),
              Tab(text: 'Custom Implicit'),
              Tab(text: 'Built‑in Explicit'),
              Tab(text: 'Custom Explicit'),
            ],
          ),
        ),
        body: const TabBarView(children: [Anim1(), Anim2(), Anim3(), Anim4()]),
      ),
    );
  }
}

class Anim1 extends StatefulWidget {
  const Anim1({super.key});

  @override
  State<Anim1> createState() => _Anim1State();
}

class _Anim1State extends State<Anim1> {
  double scale = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              scale = (scale == 1.5) ? 1 : 1.5;
            });
          },
          child: AnimatedScale(
            curve: Curves.bounceOut,
            scale: scale,
            duration: Duration(milliseconds: 700),
            child: Image.asset("assets/images/yurak.png", width: 100),
          ),
        ),
      ),
    );
  }
}

class Anim2 extends StatefulWidget {
  const Anim2({super.key});

  @override
  State<Anim2> createState() => _Anim2State();
}

class _Anim2State extends State<Anim2> {
  Size size1 = Size(100, 100);
  Size size2 = Size(150, 150);
  var scale = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              if (scale == false) {
                scale = true;
              } else {
                scale = false;
              }
            });
          },
          child: TweenAnimationBuilder(
            tween: SizeTween(
              begin: scale ? size2 : size1,
              end: scale ? size1 : size2,
            ),
            curve: Curves.bounceOut,
            duration: Duration(milliseconds: 700),
            builder: (context, value, child) {
              return SizedBox(height: value?.width, child: child);
            },
            child: Image.asset("assets/images/yurak.png"),
          ),
        ),
      ),
    );
  }
}

class Anim3 extends StatefulWidget {
  const Anim3({super.key});

  @override
  State<Anim3> createState() => _Anim3State();
}

class _Anim3State extends State<Anim3> with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late CurvedAnimation curvedAnimation;
  late Animation<double> animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    curvedAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.bounceOut,
    );
    animation = Tween<double>(begin: 1.0, end: 2.0).animate(curvedAnimation);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    animationController.dispose();
    curvedAnimation.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: (){
            animationController.reset();
            animationController.forward();
          },
          child: ScaleTransition(
            scale: animation,
            child: Image.asset("assets/images/yurak.png", width: 100),
          ),
        ),
      ),
    );
  }
}

class Anim4 extends StatefulWidget {
  const Anim4({super.key});

  @override
  State<Anim4> createState() => _Anim4State();
}

class _Anim4State extends State<Anim4> with SingleTickerProviderStateMixin{
  late AnimationController animationController;
  late CurvedAnimation curvedAnimation;
  late Animation<double> animation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    curvedAnimation = CurvedAnimation(
      parent: animationController,
      curve: Curves.bounceOut,
    );
    animation = Tween<double>(begin: 1.0, end: 2.0).animate(curvedAnimation);
  }
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    animationController.dispose();
    curvedAnimation.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: (){
            animationController.reset();
            animationController.forward();
          },
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              return Transform.scale(
                scale: animation.value,
                child: child,
              );
            },
            child: Image.asset("assets/images/yurak.png", width: 100),
          ),
        ),
      ),
    );
  }
}
