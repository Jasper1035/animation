import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  late Animation<double> _radiusAnimation;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    //animation controller
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..forward();

    //rotation animation
    _rotationAnimation = Tween(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    //radius animation => from circle to square

    _radiusAnimation = Tween(
      begin: 450.0,
      end: 10.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _controller.addListener(() {
      setState(() {});
    });

    //make the animation go back and forth
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orangeAccent,

      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            //biggest object
            Transform.rotate(
              angle: _rotationAnimation.value,
              child: Container(
                height: 225,
                width: 225,
                decoration: BoxDecoration(
                  color: Colors.deepOrange[700],
                  borderRadius: BorderRadius.circular(_radiusAnimation.value),
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 5,
                      color: const Color.fromARGB(255, 85, 201, 255),
                      offset: Offset(-0.6, -0.6),
                    ),
                    BoxShadow(
                      color: const Color.fromARGB(255, 1, 117, 211),
                      offset: Offset(0.6, 0.6),
                    ),
                  ],
                ),
              ),
            ),

            //2nd big object
            Transform.rotate(
              angle: _rotationAnimation.value + 0.2,
              child: Container(
                height: 175,
                width: 175,
                decoration: BoxDecoration(
                  color: Colors.deepOrange[600],
                  borderRadius: BorderRadius.circular(_radiusAnimation.value),
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 5,
                      color: const Color.fromARGB(255, 85, 201, 255),
                      offset: Offset(-0.6, -0.6),
                    ),
                    BoxShadow(
                      color: const Color.fromARGB(255, 1, 117, 211),
                      offset: Offset(0.6, 0.6),
                    ),
                  ],
                ),
              ),
            ),

            //3rd big object
            Transform.rotate(
              angle: _rotationAnimation.value + 0.4,
              child: Container(
                height: 125,
                width: 125,
                decoration: BoxDecoration(
                  color: Colors.deepOrange[500],
                  borderRadius: BorderRadius.circular(_radiusAnimation.value),
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 5,
                      color: const Color.fromARGB(255, 85, 201, 255),
                      offset: Offset(-0.6, -0.6),
                    ),
                    BoxShadow(
                      color: const Color.fromARGB(255, 1, 117, 211),
                      offset: Offset(0.6, 0.6),
                    ),
                  ],
                ),
              ),
            ),

            Transform.rotate(
              angle: _rotationAnimation.value + 0.6,
              child: Container(
                height: 75,
                width: 75,
                decoration: BoxDecoration(
                  color: Colors.deepOrange[400],
                  borderRadius: BorderRadius.circular(_radiusAnimation.value),
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 5,
                      color: const Color.fromARGB(255, 85, 201, 255),
                      offset: Offset(-0.6, -0.6),
                    ),
                    BoxShadow(
                      color: const Color.fromARGB(255, 1, 117, 211),
                      offset: Offset(0.6, 0.6),
                    ),
                  ],
                ),
              ),
            ),

            Transform.rotate(
              angle: _rotationAnimation.value + 0.8,
              child: Container(
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  color: Colors.deepOrange[300],
                  borderRadius: BorderRadius.circular(_radiusAnimation.value),
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 5,
                      color: const Color.fromARGB(255, 85, 201, 255),
                      offset: Offset(-0.6, -0.6),
                    ),
                    BoxShadow(
                      color: const Color.fromARGB(255, 1, 117, 211),
                      offset: Offset(0.6, 0.6),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
