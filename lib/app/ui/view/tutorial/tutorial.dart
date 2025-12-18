import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:mi_pichanga/app/ui/indicator/dots_indicator.dart';
import 'package:mi_pichanga/app/ui/view/tutorial/tutorial.controller.dart';
import 'package:mi_pichanga/app/ui/view/tutorial/tutorial_close_button.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/data/rr/response/tutorial.response.dart';

class TutorialPage extends StatefulWidget {
  List<TutorialResponse> tutorialList;

  TutorialPage({this.tutorialList});

  static Route<dynamic> route(List<TutorialResponse> tutorialList) =>
      MaterialPageRoute(
          builder: (context) => TutorialPage(tutorialList: tutorialList));

  @override
  State<StatefulWidget> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  bool close_visible = false;
  TutorialController tutorial;

  final _controller = new PageController();
  static const _kDuration = const Duration(milliseconds: 300);
  static const _kCurve = Curves.ease;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    tutorial = TutorialController(context: context);

    return GetBuilder<TutorialController>(
        init: tutorial,
        builder: (_) => Scaffold(
              backgroundColor: ColorsApp.purple,
              body: Stack(children: <Widget>[
                PageView.builder(
                  onPageChanged: _pageChanged,
                  itemCount: widget.tutorialList.length,
                  controller: _controller,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      width: double.infinity,
                      height: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.fill,
                        child: Image.memory(Base64Codec()
                            .decode(widget.tutorialList[index].content.path)),
                      ),
                    );
                  },
                ),
                TutorialCloseButton(),
                Positioned(
                    bottom: 0.0,
                    left: 0.0,
                    right: 0.0,
                    child: new Container(
                      color: Colors.transparent,
                      padding: const EdgeInsets.all(20.0),
                      child: new Center(
                        child: DotsIndicator(
                          color: Colors.lightGreenAccent,
                          controller: _controller,
                          itemCount: widget.tutorialList.length,
                          onPageSelected: (int page) {
                            _controller.animateToPage(
                              page,
                              duration: _kDuration,
                              curve: _kCurve,
                            );
                          },
                        ),
                      ),
                    ))
              ]),
            ));
  }

  void _pageChanged(int index) {
    if (index == (widget.tutorialList.length - 1)) {
      tutorial.activeClose = true;
      tutorial.showButtonClose();
    } else {
      tutorial.activeClose = false;
      tutorial.showButtonClose();
    }
  }
}
