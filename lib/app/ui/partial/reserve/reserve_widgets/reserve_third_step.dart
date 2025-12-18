import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import '../reserve.controller.dart';

class ReserveThirdStep extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<ReserveController>(
        id: 'thirdStep',
        builder: (_) => Visibility(
            visible: _.activeThirdStep,
            child: Container(
              margin: EdgeInsets.only(left: 40, right: 40),
              child: Column(
                children: <Widget>[
                  Container(
                      margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                      height: 50,
                      child: FlatButton(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0)),
                        textColor: _.selectedPlayers != null
                            ? Colors.black
                            : Colors.grey,
                        color: Colors.white,
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(Resources.players,
                                  width: 22, height: 22),
                              Text(
                                _.selectedPlayers != null
                                    ? _.selectedPlayers
                                    : Strings.selectPlayers,
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.bold),
                              ),
                              Image.asset(Resources.back_reverse_purple,
                                  width: 10, height: 20)
                            ]),
                        onPressed: () {
                          if (_.players != null)
                            DialogHelper.players(
                                context,
                                _.players,
                                (selectedPlayers) => {
                                      if (selectedPlayers.isNotEmpty)
                                        _.selectedPlayers = selectedPlayers
                                            .toString()
                                            .replaceAll("[", "")
                                            .replaceAll("]", ""),
                                      _.filterByPlayers(selectedPlayers)
                                    });
                        },
                      )),
                  Container(
                    margin: EdgeInsets.fromLTRB(0, 10, 0, 0),
                    width: double.infinity,
                    height: 50,
                    child: FlatButton(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      textColor: Colors.white,
                      color: ColorsApp.purple,
                      child: Text(
                        Strings.previous,
                        style: TextStyle(
                            fontSize: 14.0, fontWeight: FontWeight.bold),
                      ),
                      onPressed: () {
                        _.toSecondStep();
                      },
                    ),
                  )
                ],
              ),
            )));
  }
}
