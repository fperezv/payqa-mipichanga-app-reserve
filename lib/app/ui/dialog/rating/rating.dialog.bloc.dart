import 'package:rxdart/rxdart.dart';

class RatingDialogBloc {
  double rating = 0.0;

  final _subjectRating = BehaviorSubject<double>();

  Stream<double> get ratingObservable =>
      Rx.combineLatest([_subjectRating.stream], (values) => rating);

  Sink<double> get ratingSink => _subjectRating.sink;

  /*Validate rating*/
  Stream<bool> get isRated => Rx.combineLatest([_subjectRating], (values) {
    return rating > 0;
  });

  RatingDialogBloc() {
    _subjectRating.stream.listen((event) {
      rating = event;
    });
  }

  void dispose() async {
    await _subjectRating.close();
  }
}
