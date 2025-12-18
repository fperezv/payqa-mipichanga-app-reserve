import 'package:mi_pichanga/app/ui/view/base/default.view.dart';
import 'package:mi_pichanga/data/rr/response/comment.response.dart';

abstract class FieldInformationDetailView extends DefaultView {
  onCommentList(List<CommentResponse> commentList, int total);
}