class Hours {
  Hours({this.startHour, this.endHour});

  int startHour;
  int endHour;

  @override
  Map<String, dynamic> toJson() {
    return {"startHour": startHour, "endHour": endHour};
  }
}
