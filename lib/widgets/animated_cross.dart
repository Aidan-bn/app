import 'package:flutter/material.dart';

class AnimateCrossFadeWidget extends StatefulWidget {
  const AnimateCrossFadeWidget({super.key});

  @override
  State<AnimateCrossFadeWidget> createState() => _AnimateCrossFadeWidgetState();
}

class _AnimateCrossFadeWidgetState extends State<AnimateCrossFadeWidget> {
  bool _crossFadeStateShowFirst = true;

  void _crossFade() {
    setState(() {
      _crossFadeStateShowFirst = _crossFadeStateShowFirst ? false : true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Stack(
          alignment: Alignment.center,
          children: <Widget>[
            AnimatedCrossFade(
              duration: Duration(milliseconds: 500),
              sizeCurve: Curves.bounceOut,
              crossFadeState: _crossFadeStateShowFirst
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              firstChild: Container(
                color: Colors.amber,
                height: 100,
                width: 100,
              ),
              secondChild: Container(
                color: Colors.blue,
                height: 200,
                width: 200,
              ),
            ),
            Positioned.fill(
              child: ElevatedButton(
                onPressed: () {
                  _crossFade();
                },
                child: Text('Tap Me'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
