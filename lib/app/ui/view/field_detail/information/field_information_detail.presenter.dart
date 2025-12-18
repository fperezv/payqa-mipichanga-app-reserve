import 'package:mi_pichanga/app/ui/view/field_detail/information/field_information_detail.view.dart';
import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/domain/repository/comment.repository.dart';

class FieldInformationDetailPresenter {
  CommentRepository commentRepository;
  FieldInformationDetailView view;
  int page = 0;
  int _pageSize = 10;

  FieldInformationDetailPresenter({this.commentRepository});

  listComments(int fieldId) async {
    view.showLoading();

    var paginateRequest = PaginateRequest(
        page: page, pageSize: _pageSize, params: {'fieldId': fieldId});

    commentRepository.paginate(
        paginateRequest,
            (pageCommentResponse) => {
          view.hideLoading(),
          view.onCommentList(pageCommentResponse.items, pageCommentResponse.total)
        },
            (baseException) =>
        {view.hideLoading(), view.onError(baseException.message)});
  }

  Future<Null> refreshListComments(int fieldId) async {
    page = 0;

    //refreshIndicatorKey.currentState.show();

    //await Future.delayed(Duration(seconds: 1));

    var paginateRequest = PaginateRequest(
        page: 0, pageSize: _pageSize, params: {'fieldId': fieldId});

    commentRepository.paginate(
        paginateRequest,
            (pageCommentResponse) => {
          view.hideLoading(),
          view.onCommentList(pageCommentResponse.items, pageCommentResponse.total)
        },
            (baseException) =>
        {view.hideLoading(), view.onError(baseException.message)});
  }
}