import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/data/rr/request/register_comment.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/comment.response.dart';
import 'package:mi_pichanga/data/rr/response/page_comment.response.dart';

abstract class CommentUseCase {

  paginate(PaginateRequest paginate, Function(PageCommentResponse) onSuccess, Function(BaseException) onError);

  register(RegisterCommentRequest registerCommentRequest, Function(CommentResponse) onSuccess, Function(BaseException) onError);

}