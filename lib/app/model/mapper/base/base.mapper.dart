class MapperModel<M, R> {
  M map(R response) {}

  R reverseMap(M model) {}

  List<M> mapList(List<R> responseList) {
    var modelList = List<M>();
    responseList.forEach((response) {
      modelList.add(map(response));
    });
    return modelList;
  }

  List<R> reverseMapList(List<M> modelList) {
    var responseList = List<R>();
    modelList.forEach((model) {
      responseList.add(reverseMap(model));
    });
    return responseList;
  }
}
