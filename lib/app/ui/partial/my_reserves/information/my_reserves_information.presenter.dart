import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/partial/my_reserves/information/my_reserves_information.view.dart';
import 'package:mi_pichanga/data/rr/request/paginate.request.dart';
import 'package:mi_pichanga/domain/repository/comment.repository.dart';
import 'package:mi_pichanga/domain/repository/field.repository.dart';

class MyReservesInformationPresenter {
  CommentRepository commentRepository;
  FieldRepository fieldRepository;
  MyReservesInformationView view;
  int page = 0;
  int _pageSize = 10;

  MyReservesInformationPresenter({this.commentRepository, this.fieldRepository});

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

  findById(int id) async {
    fieldRepository.findById(
        id,
        await getId(),
            (fieldResponse) => {view.fieldInformation(fieldResponse)},
            (baseException) => {view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }
}