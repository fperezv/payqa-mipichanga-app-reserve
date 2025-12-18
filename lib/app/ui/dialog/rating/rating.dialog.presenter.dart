import 'package:mi_pichanga/app/model/user.model.dart';
import 'package:mi_pichanga/app/ui/dialog/rating/rating.dialog.view.dart';
import 'package:mi_pichanga/data/rr/request/register_comment.request.dart';
import 'package:mi_pichanga/data/rr/request/register_rating.request.dart';
import 'package:mi_pichanga/domain/repository/comment.repository.dart';
import 'package:mi_pichanga/domain/repository/rating.repository.dart';

class RatingDialogPresenter {
  RatingRepository ratingRepository;
  CommentRepository commentRepository;
  RatingDialogView view;

  RatingDialogPresenter({this.ratingRepository, this.commentRepository});

  registerRating(int reserveId, int fieldId, String description, double stars) {
    final registerRatingRequest =
        RegisterRatingRequest(reserveId: reserveId, stars: stars);

    ratingRepository.register(
        registerRatingRequest,
        () async => {
          if (description.isNotEmpty) {
            await registerComment(fieldId, reserveId, description)
          } else {
            view.onSuccess()
          }
        },
        (baseException) => {view.onError(baseException.message)});
  }

  registerComment(int fieldId, int reserveId, String description) async {
    final registerCommentRequest = RegisterCommentRequest(
        customerId: await getId(),
        fieldId: fieldId,
        reserveId: reserveId,
        description: description);

    commentRepository.register(
        registerCommentRequest,
        (commentResponse) => {view.onSuccess()},
        (baseException) =>
            {view.onError(baseException.message)});
  }

  Future<int> getId() async {
    var id = await UserModel.getCurrentCustomerId();
    return id;
  }
}
