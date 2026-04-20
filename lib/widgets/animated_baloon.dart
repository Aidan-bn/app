import 'package:flutter/material.dart';

class AnimatedBalloonWidget extends StatefulWidget {
  const AnimatedBalloonWidget({super.key});

  @override
  State<AnimatedBalloonWidget> createState() => _AnimatedBalloonWidgetState();
}

class _AnimatedBalloonWidgetState extends State<AnimatedBalloonWidget>
    with TickerProviderStateMixin {
  late AnimationController _controllerFloatUp;
  late AnimationController _controllerGrowSize;
  late Animation<double> _animationFloatUp;
  late Animation<double> _animationGrowSize;

  bool _animationsInitialized = false;

  @override
  void initState() {
    super.initState();
    _controllerFloatUp = AnimationController(
      duration: Duration(seconds: 4),
      vsync: this,
    );
    _controllerGrowSize = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _controllerFloatUp.forward();
    _controllerGrowSize.forward();
  }

  @override
  void dispose() {
    _controllerFloatUp.dispose();
    _controllerGrowSize.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double balloonHeight = MediaQuery.of(context).size.height / 2;
    double balloonWidth = MediaQuery.of(context).size.height / 3;
    double balloonBottomLocation =
        MediaQuery.of(context).size.height - balloonHeight;

    if (!_animationsInitialized) {
      _animationFloatUp = Tween(begin: balloonBottomLocation, end: 0.0).animate(
        CurvedAnimation(
          parent: _controllerFloatUp,
          curve: Curves.fastOutSlowIn,
        ),
      );
      _animationGrowSize = Tween(begin: 50.0, end: balloonWidth).animate(
        CurvedAnimation(
          parent: _controllerGrowSize,
          curve: Curves.elasticInOut,
        ),
      );
      _animationsInitialized = true;
    }

    return Stack(
      children: [
        AnimatedBuilder(
          animation: Listenable.merge([
            _controllerFloatUp,
            _controllerGrowSize,
          ]),
          builder: (context, child) {
            return Positioned(
              bottom: _animationFloatUp.value,
              left:
                  (MediaQuery.of(context).size.width -
                      _animationGrowSize.value) /
                  2,
              child: SizedBox(
                width: _animationGrowSize.value,
                height:
                    _animationGrowSize.value * (balloonHeight / balloonWidth),
                child: child,
              ),
            );
          },
          child: GestureDetector(
            onTap: () {
              if (_controllerFloatUp.isCompleted) {
                _controllerFloatUp.reverse();
              } else {
                _controllerFloatUp.forward();
              }
              if (_controllerGrowSize.isCompleted) {
                _controllerGrowSize.reverse();
              } else {
                _controllerGrowSize.forward();
              }
            },
            child: Image(image: AssetImage('assets/images/baloon.png')),
          ),
        ),
      ],
    );
  }
}
