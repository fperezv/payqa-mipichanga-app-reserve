import 'package:flutter/material.dart';
import 'package:mi_pichanga/app/ui/row/field.row.dart';
import 'package:mi_pichanga/app/utils/colors.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

class FieldListDialog extends StatefulWidget {
  String name = "";
  List<FieldResponse> fieldList;
  Function(FieldResponse field) onSelectedField;

  FieldListDialog({this.onSelectedField, this.fieldList, this.name});

  @override
  _FieldListDialogState createState() => _FieldListDialogState();
}

class _FieldListDialogState extends State<FieldListDialog> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
      elevation: 0,
      child: _buildChild(context),
    );
  }

  _buildChild(BuildContext context) => Container(
    margin: EdgeInsets.only(top: 50, bottom: 50),
      decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.all(Radius.circular(10))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Container(
        alignment: Alignment.center,
        child: Padding(
            padding: EdgeInsets.all(18.0),
            child: Column(
              children: [
                Text(
                  "Complejo: ${widget.name}",
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                SizedBox(
                  height: 5,
                ),
                Text(
                  "Selecciona una cancha",
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      color: Colors.white),
                )
              ],
            )),
        width: double.infinity,
        decoration: BoxDecoration(
            color: ColorsApp.purple,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10))),
      ),
      Flexible(
        child: ListView.builder(
          physics: ClampingScrollPhysics(),
          shrinkWrap: true,
          itemCount: widget.fieldList.length,
          itemBuilder: (BuildContext context, int index) {
            return GestureDetector(
                child: FieldRow(field: widget.fieldList[index]),
                onTap: () {
                  if (widget.onSelectedField != null) {
                    widget.onSelectedField(widget.fieldList[index]);
                  }
                });
          },
        )
      )
    ],
  ));
}
