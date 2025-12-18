import 'package:flutter/material.dart';

import 'base.request.dart';

class PaginateRequest implements BaseRequest{

  String filter;
  String filterColumn;
  int page;
  int pageSize;
  Map<String, dynamic> params;
  String sortColumn;
  String sortDirection;

  PaginateRequest({
    this.filter,
    this.filterColumn,
    @required this.page,
    @required this.pageSize,
    @required this.params,
    this.sortColumn,
    this.sortDirection
  });


  @override
  Map<String, dynamic> toJson() {
    return {
      "filter": filter,
      "filterColumn": filterColumn,
      "page": page,
      "pageSize": pageSize,
      "params": params,
      "sortColumn": sortColumn,
      "sortDirection": sortDirection
    };
  }

}