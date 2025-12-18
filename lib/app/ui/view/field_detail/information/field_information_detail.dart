import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mi_pichanga/app/ui/dialog/dialog_helper.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/information/field_information_detail.presenter.dart';
import 'package:mi_pichanga/app/ui/view/field_detail/information/field_information_detail.view.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/app/utils/strings.dart';
import 'package:mi_pichanga/data/rr/response/comment.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';
import 'package:mi_pichanga/data/rr/response/schedule.response.dart';
import 'package:mi_pichanga/domain/repository/comment.repository.dart';

class FieldInformationDetailPage extends StatefulWidget {
  FieldResponse fieldResponse;

  FieldInformationDetailPage({this.fieldResponse});

  static Route<dynamic> route(FieldResponse fieldResponse) => MaterialPageRoute(
      builder: (context) =>
          FieldInformationDetailPage(fieldResponse: fieldResponse),
      settings: RouteSettings(name: "FieldInformationDetailPage"));

  @override
  _FieldInformationDetailPageState createState() =>
      _FieldInformationDetailPageState();
}

class _FieldInformationDetailPageState extends State<FieldInformationDetailPage>
    implements FieldInformationDetailView {
  Completer<GoogleMapController> _controller = Completer();
  List<Marker> markerField = [];
  List<String> hours = [];
  bool isLoading = false;
  int totalComments = 0;
  List<CommentResponse> _commentList;
  FieldInformationDetailPresenter fieldInformationDetailPresenter;

  @override
  void initState() {
    super.initState();

    markerField.add(Marker(
        markerId: MarkerId(widget.fieldResponse.location.latitude.toString() +
            widget.fieldResponse.location.longitude.toString()),
        position: LatLng(widget.fieldResponse.location.latitude,
            widget.fieldResponse.location.longitude)));

    hours = scheduleToString(widget.fieldResponse.schedule);

    _commentList = [];

    fieldInformationDetailPresenter =
        FieldInformationDetailPresenter(commentRepository: CommentRepository());
    fieldInformationDetailPresenter.view = this;
    fieldInformationDetailPresenter.listComments(widget.fieldResponse.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: fieldInformationBar(context),
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Scaffold(
              backgroundColor: ColorsApp.ultraLightPurple,
              body: NotificationListener<OverscrollIndicatorNotification>(
                  onNotification: (overscroll) {
                    overscroll.disallowGlow();
                    return null;
                  },
                  child: SingleChildScrollView(
                      child: Column(children: [
                    Container(
                      height: 220,
                      color: Colors.grey,
                      child: GoogleMap(
                        myLocationButtonEnabled: false,
                        mapType: MapType.normal,
                        initialCameraPosition: CameraPosition(
                          target: LatLng(widget.fieldResponse.location.latitude,
                              widget.fieldResponse.location.longitude),
                          zoom: 11,
                        ),
                        markers: Set.from(markerField),
                        onMapCreated: (GoogleMapController controller) {
                          _controller.complete(controller);
                        },
                      ),
                    ),
                    Container(
                        padding: EdgeInsets.only(top: 20, right: 20, left: 20),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child:
                                        Text(Strings.name + " del Complejo: ",
                                            style: TextStyle(
                                              fontSize: 15,
                                            ))),
                                Expanded(
                                    child: Text(
                                  widget.fieldResponse.location.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text(
                                        Strings.address + " del Complejo: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                  widget.fieldResponse.location.address,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child:
                                        Text(Strings.name + " de la cancha: ",
                                            style: TextStyle(
                                              fontSize: 15,
                                            ))),
                                Expanded(
                                    child: Text(
                                  widget.fieldResponse.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("División: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                  widget.fieldResponse.division.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("Cantidad de jugadores: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                  widget.fieldResponse.division.quantity
                                      .toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("Horarios: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: hours.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return Text(hours[index],
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                              ));
                                        }))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("Tarifas: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                  widget.fieldResponse.location.address,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ))
                              ],
                            )
                          ],
                        )),
                    Container(
                        //margin: EdgeInsets.only(top: 20),
                        padding: EdgeInsets.only(
                            left: 20, right: 20, top: 20, bottom: 0),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Container(
                              margin: EdgeInsets.only(bottom: 20),
                              width: double.infinity,
                              child: Text("Extras",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: widget.fieldResponse.extras.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            widget.fieldResponse.extras[index]
                                                    .name +
                                                ": ",
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            widget.fieldResponse.extras[index]
                                                        .value ==
                                                    "0"
                                                ? "N/A"
                                                : widget.fieldResponse
                                                    .extras[index].value,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: index + 1 ==
                                              widget.fieldResponse.extras.length
                                          ? 0
                                          : 20,
                                    )
                                  ]);
                                })
                          ],
                        )),
                    Container(
                      //margin: EdgeInsets.only(top: 20),
                      padding: EdgeInsets.all(20),
                      color: Colors.white,
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              child: Text("Calificación",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ),
                          Expanded(
                              child: RatingBar.builder(
                            initialRating: widget.fieldResponse.rating,
                            minRating: 0,
                            direction: Axis.horizontal,
                            allowHalfRating: true,
                            itemCount: 5,
                            itemPadding: EdgeInsets.all(0),
                            itemBuilder: (context, _) => Icon(
                              Icons.star,
                              color: Colors.lightGreenAccent,
                            ),
                            ignoreGestures: true,
                            itemSize: 25,
                            onRatingUpdate: (double value) {},
                          ))
                        ],
                      ),
                    ),
                    Container(
                        margin: EdgeInsets.only(top: 20),
                        padding: EdgeInsets.all(20),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              child: Text("Comentarios",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: _commentList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(children: [
                                    Container(
                                        width: double.infinity,
                                        padding: EdgeInsets.all(15),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          color: ColorsApp.ultraLightPurple,
                                        ),
                                        child: Column(
                                          children: [
                                            Text(
                                              _commentList[index].description,
                                              style: TextStyle(
                                                  color: Colors.grey,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 15),
                                              textAlign: TextAlign.center,
                                            )
                                          ],
                                        )),
                                    SizedBox(
                                      height: index + 1 == _commentList.length
                                          ? 0
                                          : 10,
                                    )
                                  ]);
                                }),
                            Visibility(
                              visible: _commentList.length < totalComments,
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  FlatButton(
                                    color: Colors.transparent,
                                    child: Text("Ver más comentarios"),
                                    onPressed: () {
                                      fieldInformationDetailPresenter
                                          .listComments(
                                              widget.fieldResponse.id);
                                    },
                                  )
                                ],
                              ),
                            )
                          ],
                        ))
                  ])))
              /*body: SingleChildScrollView(
              child: Column(
                  children: [
                    Container(
                      height: 220,
                      color: Colors.grey,
                      child: GoogleMap(
                        myLocationButtonEnabled: false,
                        mapType: MapType.normal,
                        initialCameraPosition: CameraPosition(
                          target: LatLng(widget.fieldResponse.location.latitude,
                              widget.fieldResponse.location.longitude),
                          zoom: 11,
                        ),
                        markers: Set.from(markerField),
                        onMapCreated: (GoogleMapController controller) {
                          _controller.complete(controller);
                        },
                      ),
                    ),
                    Container(
                        padding: EdgeInsets.only(top: 20, right: 20, left: 20),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text(Strings.name + " del Complejo: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                      widget.fieldResponse.location.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text(Strings.address + " del Complejo: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                      widget.fieldResponse.location.address,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text(Strings.name + " de la cancha: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                      widget.fieldResponse.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("División: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                      widget.fieldResponse.division.name,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("Cantidad de jugadores: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                      widget.fieldResponse.division.quantity.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("Horarios: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: hours.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return Text(hours[index],
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                              ));
                                        }))
                              ],
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                    child: Text("Tarifas: ",
                                        style: TextStyle(
                                          fontSize: 15,
                                        ))),
                                Expanded(
                                    child: Text(
                                      widget.fieldResponse.location.address,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ))
                              ],
                            )
                          ],
                        )),
                    Container(
                      //margin: EdgeInsets.only(top: 20),
                        padding: EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 0),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Container(
                              margin: EdgeInsets.only(bottom: 20),
                              width: double.infinity,
                              child: Text("Extras",
                                  style: TextStyle(
                                      fontSize: 20, fontWeight: FontWeight.bold)),
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: widget.fieldResponse.extras.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            widget.fieldResponse.extras[index].name +
                                                ": ",
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          child: Text(
                                            widget.fieldResponse.extras[index].value ==
                                                "0"
                                                ? "N/A"
                                                : widget
                                                .fieldResponse.extras[index].value,
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      height: index + 1 ==
                                          widget.fieldResponse.extras.length
                                          ? 0
                                          : 20,
                                    )
                                  ]);
                                })
                          ],
                        )),
                    Container(
                      //margin: EdgeInsets.only(top: 20),
                      padding: EdgeInsets.all(20),
                      color: Colors.white,
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              child: Text("Calificación",
                                  style: TextStyle(
                                      fontSize: 20, fontWeight: FontWeight.bold)),
                            ),),
                          Expanded(
                              child: RatingBar.builder(
                                initialRating: widget.fieldResponse.rating,
                                minRating: 0,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemPadding: EdgeInsets.all(0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.lightGreenAccent,
                                ),
                                ignoreGestures: true,
                                itemSize: 25,
                                onRatingUpdate: (double value) {},
                              ))
                        ],
                      ),
                    ),
                    Container(
                        margin: EdgeInsets.only(top: 20),
                        padding: EdgeInsets.all(20),
                        color: Colors.white,
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              child: Text("Comentarios",
                                  style: TextStyle(
                                      fontSize: 20, fontWeight: FontWeight.bold)),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            ListView.builder(
                                shrinkWrap: true,
                                itemCount: _commentList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(
                                      children: [
                                        Container(
                                            width: double.infinity,
                                            padding: EdgeInsets.all(15),
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(10),
                                              color: ColorsApp.ultraLightPurple,
                                            ),
                                            child: Column(
                                              children: [
                                                Text(
                                                  _commentList[index].description,
                                                  style: TextStyle(
                                                      color: Colors.grey,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 15
                                                  ),
                                                  textAlign: TextAlign.center,
                                                )
                                              ],
                                            )),
                                        SizedBox(
                                          height:
                                          index + 1 == _commentList.length ? 0 : 10,
                                        )
                                      ]);
                                }),
                            Visibility(
                              visible: _commentList.length < totalComments,
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 10,
                                  ),
                                  FlatButton(
                                    color: Colors.transparent,
                                    child: Text(
                                        "Ver más comentarios"
                                    ),
                                    onPressed: () {
                                      fieldInformationDetailPresenter.listComments(widget.fieldResponse.id);
                                    },
                                  )
                                ],
                              ),
                            )
                          ],
                        ))
                  ])
            ),*/
              ),
        ));
  }

  List<String> scheduleToString(List<ScheduleResponse> scheduleList) {
    List<int> startHours = scheduleList
        .map((schedule) => int.parse(schedule.startHour.substring(0, 2)))
        .toList();
    List<String> hours = [];

    var valueInitial = 0;

    startHours.asMap().forEach((i, value) {
      if (i != 0) {
        if (i == (startHours.length - 1)) {
          hours.add(
              '${valueInitial < 10 ? '0' : ''}$valueInitial:00 hrs a ${startHours.last == 23 ? "00" : startHours.last}:00 hrs');
          valueInitial = 0;
        } else {
          if ((startHours[i - 1] + 1) == value) {
            /*hours.add('${valueInitial < 10 ? '0' : ''}$valueInitial:00 hrs a ${value < 10 ? '0' : ''}$value:00 hrs');
          valueInitial = value;*/
          } else {
            hours.add(
                '${valueInitial < 10 ? '0' : ''}$valueInitial:00 hrs a ${startHours[i - 1] < 10 ? '0' : ''}${startHours[i - 1]}:00 hrs');
            valueInitial = value;
          }
        }
      } else {
        valueInitial = value;
      }
    });

    return hours;

    //return startHours.map((hour) => '${hour < 10 ? '0' : ''}${hour}:00 hrs - ${hour + 1 < 10 ? '0' : ''}${hour == 23 ? '00' : hour + 1}:00 hrs').toList();
  }

  @override
  hideLoading() {}

  @override
  onCommentList(List<CommentResponse> commentList, int total) {
    setState(() {
      totalComments = total;

      if (fieldInformationDetailPresenter.page == 0) {
        _commentList = commentList;
      } else {
        _commentList += commentList;
      }

      if (commentList.length > 0) {
        fieldInformationDetailPresenter.page += 1;
      }
    });
  }

  @override
  onError(String message) {
    DialogHelper.exit(context, "Detalle de cancha", message);
  }

  @override
  onNoContent() {}

  @override
  showLoading() {}
}

Widget fieldInformationBar(BuildContext context) {
  return AppBar(
      centerTitle: true,
      title: Text(Strings.fieldDetail,
          style: TextStyle(fontSize: 17.0, fontWeight: FontWeight.bold)),
      backgroundColor: Colors.black,
      leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          }));
}
