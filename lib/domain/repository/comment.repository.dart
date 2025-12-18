import 'package:mi_pichanga/app/utils/api_constants.dart';
import 'package:mi_pichanga/data/restbase.dart';
import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/data/rr/request/register_comment.request.dart';
import 'package:mi_pichanga/data/rr/response/base/base.exception.dart';
import 'package:mi_pichanga/data/rr/response/comment.response.dart';
import 'package:mi_pichanga/data/rr/response/page_comment.response.dart';
import 'package:mi_pichanga/domain/usecase/comment.usecase.dart';

class CommentRepository implements CommentUseCase {

  @override
  paginate(PaginateRequest paginate, Function(PageCommentResponse) onSuccess, Function(BaseException) onError) {
    HttpResponse.post(
        paginate,
        ApiConstants.paginateComments,
            (baseResponse) =>
            onSuccess(PageCommentResponse.fromJson(baseResponse)),
            (baseException) => onError(baseException));
  }

  @override
  register(RegisterCommentRequest registerCommentRequest, Function(CommentResponse p1) onSuccess, Function(BaseException p1) onError) {
    HttpResponse.post(
        registerCommentRequest,
        ApiConstants.registerComment,
            (baseResponse) =>
            onSuccess(CommentResponse.fromJson(baseResponse)),
            (baseException) => onError(baseException));
  }

}