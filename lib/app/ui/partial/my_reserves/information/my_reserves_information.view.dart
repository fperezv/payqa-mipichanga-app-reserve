import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/comment.response.dart';
import 'package:mi_pichanga/data/rr/response/field.response.dart';

abstract class MyReservesInformationView extends DefaultView {
  onCommentList(List<CommentResponse> commentList, int total);

  fieldInformation(FieldResponse fieldResponse);
}