import 'package:flutter/material.dart';
import 'package:app/widgets/animated.dart';
import 'package:app/widgets/animated_cross.dart';
import 'package:app/widgets/animated_opacity.dart';
// import 'package:app/widgets/animated_baloon.dart';
//import 'package:app/pages/about.dart';
import 'package:app/pages/gridview.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: <Widget>[
                  const OrientationLayoutIconsWidget(),
                  Divider(),
                  const OrientationLayoutWidget(),
                  Divider(),
                  const GridViewWidget(),
                  Divider(),
                  const OrientationBuilderWidget(),
                  Divider(),
                  const AnimatedContainerWidget(),
                  Divider(),
                  const AnimateCrossFadeWidget(),
                  Divider(),
                  const AnimatedOpacityWidget(),
                  Divider(),
                  // const AnimatedBalloonWidget(),
                  const GridViewBuildWidget(),
                  Divider(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OrientationLayoutIconsWidget extends StatelessWidget {
  const OrientationLayoutIconsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    return orientation == Orientation.portrait
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[Icon(Icons.school, size: 50)],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(Icons.school, size: 50),
              SizedBox(width: 20),
              Icon(Icons.brush, size: 50),
            ],
          );
  }
}

class OrientationLayoutWidget extends StatelessWidget {
  const OrientationLayoutWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    return orientation == Orientation.portrait
        ? Container(
            alignment: Alignment.center,
            color: Colors.blue,
            height: 100.0,
            width: 100.0,
          )
        : Container(
            alignment: Alignment.center,
            color: Colors.green,
            height: 100.0,
            width: 200.0,
          );
  }
}

class GridViewWidget extends StatelessWidget {
  const GridViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Orientation orientation = MediaQuery.of(context).orientation;
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: orientation == Orientation.portrait ? 2 : 4,
      childAspectRatio: 5.0,
      children: List.generate(10, (int index) {
        return Text('Grid $index', textAlign: TextAlign.center);
      }),
    );
  }
}

class OrientationBuilderWidget extends StatelessWidget {
  const OrientationBuilderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (BuildContext context, Orientation orientation) {
        return orientation == Orientation.portrait
            ? Container(
                alignment: Alignment.center,
                color: Colors.blue,
                height: 100.0,
                width: 100.0,
                child: Text('Portrait'),
              )
            : Container(
                alignment: Alignment.center,
                color: Colors.green,
                height: 100.0,
                width: 200.0,
                child: Text('Landscape'),
              );
      },
    );
  }
}
