import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

class ReserveDetailDialog extends StatelessWidget {
  FieldResponse fieldResponse;
  BuildContext context;

  ReserveDetailDialog(this.fieldResponse);

  @override
  Widget build(BuildContext context) {
    this.context = context;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context),
    );
  }

  _buildChild(BuildContext context) => Container(
        decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(Radius.circular(10))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Stack(
              alignment: Alignment.centerRight,
              children: [
                Container(
                  alignment: Alignment.center,
                  child: Padding(
                      padding: EdgeInsets.all(18.0),
                      child: Text(
                        Strings.moreInfo,
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      )),
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10))),
                ),
                Padding(
                  padding: EdgeInsets.only(right: 18),
                  child: GestureDetector(
                    child: Image.asset(Resources.close, width: 15, height: 15),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                )
              ],
            ),
            Container(
                margin: EdgeInsets.all(20),
                child: Column(
                  children: <Widget>[
                    Container(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                Strings.address + ": ",
                                style: TextStyle(
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                fieldResponse.location.address,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Text(
                                Strings.material + ": ",
                                style: TextStyle(
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                fieldResponse.material.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            child: ListView.builder(
                                shrinkWrap: true,
                                itemCount: fieldResponse.extras.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(children: [
                                    Row(
                                      children: [
                                        Text(
                                          fieldResponse.extras[index].name +
                                              ": ",
                                          style: TextStyle(
                                            fontSize: 15,
                                          ),
                                        ),
                                        Text(
                                          fieldResponse.extras[index].value ==
                                                  "0"
                                              ? "N/A"
                                              : fieldResponse
                                                  .extras[index].value,
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15,
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: index + 1 ==
                                              fieldResponse.extras.length
                                          ? 0
                                          : 10,
                                    )
                                  ]);
                                }),
                          )
                        ],
                      ),
                    )
                  ],
                ))
          ],
        ),
      );
}
