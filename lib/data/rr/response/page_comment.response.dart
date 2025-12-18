
import 'package:json_annotation/json_annotation.dart';
import 'package:mi_pichanga/data/rr/response/comment.response.dart';

@JsonSerializable(nullable: true)
class PageCommentResponse {

  List<CommentResponse> items;
  int itemsCount;
  int total;

  PageCommentResponse({ this.itemsCount, this.items, this.total });

  factory PageCommentResponse.fromJson(dynamic json) {

    var commentList = json['items'] as List;
    List<CommentResponse> items = commentList.map((item) => CommentResponse.fromJson(item)).toList();

    return PageCommentResponse(
        total: json['total'],
        itemsCount: json['itemsCount'],
        items: json['items'] != null ? items : []
    );
  }

}