class ApiConstants {

  //URL BASE
  static const url_base = "https://int.payqa.dev/";

  //URL MICROSERVICES
  static const url_base_dataaccess = url_base + "payqa-mipichanga-ws-dataaccess/";
  static const url_base_security = url_base + "payqa-mipichanga-ws-security/";
  static const url_base_customer = url_base + "payqa-mipichanga-ws-customer/";
  static const url_base_reserve = url_base + "payqa-mipichanga-ws-reserve/";

  //LOGIN - POST 200
  static const securityLogin = ApiConstants.url_base_security + "api-user/login/app";
  static securityLoginSocial(String social) => ApiConstants.url_base_security + "api-user/login/social/$social";

  //CUSTOMER REGISTER - POST 200 / UPDATE - PUT 200
  static const customer = ApiConstants.url_base_customer + "api";

  //APP INFORMATION - GET 200
  static const appInfo = ApiConstants.url_base_dataaccess + "api-information/app";

  //TUTORIAL
  static const tutorial = ApiConstants.url_base_dataaccess + "api-information/tutorial";

  //SCHEDULE HOUR
  static availableHours(int date) => ApiConstants.url_base_dataaccess + "api-schedule/hours/$date";

  //SCHEDULE HOUR BY FIELD
  static availableHoursByField(int date, int id) => ApiConstants.url_base_dataaccess + "api-schedule/hours/$date/field/$id";

  //FIELDS
  static listFavoriteByCustomer(int customerId) => ApiConstants.url_base_dataaccess + "api-field/favorite/$customerId";

  static const paginateFields = ApiConstants.url_base_dataaccess + "api-field/paginate";

  static fieldById(int id, int customerId) => ApiConstants.url_base_dataaccess + "api-field/$id/customer/$customerId";

  //RESERVE
  static listReserveByCustomer(int customerId) => ApiConstants.url_base_reserve + "api/customer/$customerId";

  static const paginateReserves = ApiConstants.url_base_reserve + "api/paginate";

  static const cancel = ApiConstants.url_base_reserve + "api/cancel";

  static const availableFields = ApiConstants.url_base_dataaccess + "api-field/available";

  static const registerReserve = ApiConstants.url_base_reserve + "api";

  static const preparePayment = ApiConstants.url_base_reserve + "api/prepare-payment";

  //REQUEST PASSWORD
  //static const requestPassword = ApiConstants.url_base_security + "api-user/password/request";
  static requestPassword(String email) => ApiConstants.url_base_security + "api-user/email/$email/request/password";

  //REQUEST CODE
  //static const requestCode = ApiConstants.url_base_security + "api-user/code/request";
  static requestCode(int customerId) => ApiConstants.url_base_security + "api/$customerId/request/code";

  //CUSTOMER BY ID
  static getCustomer(int customerId) => ApiConstants.url_base_customer + "api/$customerId";

  //FIND CUSTOMER BY ID - GET 200
  static findCustomerById(int customerId) => ApiConstants.url_base_customer + "api/user/$customerId";

  //CHECK AUTHORIZER CODE
  //static checkAuthorizerCode(String code, int id) => ApiConstants.url_base_security + "api-user/code/check/$code/user/$id";
  static checkAuthorizerCode(String code, int id) => ApiConstants.url_base_security + "api-user/$id/check/code/$code";

  //CHANGE PASSWORD
  //static const changePassword = ApiConstants.url_base_security + "api-user/password/change";
  static changePassword(int id) => ApiConstants.url_base_security + "api-user/$id/password";

  //NOTIFICATIONS
  static paginateNotifications(int id) => ApiConstants.url_base_dataaccess + "api-notification/customer/$id";

  //CUSTOMER RESET NOTIFICATIONS
  static resetNotifications(int id) => ApiConstants.url_base_customer + "api/reset/notifications/customer/$id";

  //FAVORITE FIELD / NO FAVORITE FIELD
  static favoriteField(int id, int customerId) => ApiConstants.url_base_reserve + "api-rating/favorite/field/$id/customer/$customerId";

  static noFavoriteField(int id, int customerId) => ApiConstants.url_base_reserve + "api-rating/no-favorite/field/$id/customer/$customerId";

  //VALIDATE USER CODE TO REGISTER
  //static validate(String code, int id) => ApiConstants.url_base_security + "api-user/validate/code/$code/user/$id";
  static validate(String code, int id) => ApiConstants.url_base_security + "api-user/$id/validate/code/$code";

  //REGISTER RATING
  static const registerRating = ApiConstants.url_base_reserve + "api-rating";

  //COMMENTS
  static const paginateComments = ApiConstants.url_base_reserve + "api-comment/paginate";
  static const registerComment = ApiConstants.url_base_reserve + "api-comment";

  //FIREBASE
  static updateFirebaseToken(String token, int id) => ApiConstants.url_base_security + "api-user/$id/firebase/token/$token";

  //USER LOCATION
  static const registerLocation = ApiConstants.url_base_security + "api-user/location";

  //USER FIND BY ID (VERIFICAR SI EXISTE ESE USUARIO)
  static userFindById(int id) => ApiConstants.url_base_security + "api-user/$id";

  //LOCATION
  static listByLocation(double latitude, double longitude, int ratio) {
    if (ratio != null) {
      return ApiConstants.url_base_dataaccess + "api-location/map-location?latitude=$latitude&longitude=$longitude&ratio=$ratio";
    }
    return ApiConstants.url_base_dataaccess + "api-location/map-location?latitude=$latitude&longitude=$longitude";
  }

  //FIND BY CODE COUPON
  static findByCodeCoupon(String code) => ApiConstants.url_base_reserve + "api-coupon/code/$code";
  
  //FIELD
  //LISTBYLOCATION
  static listFieldByLocation(int location) => ApiConstants.url_base_dataaccess + "api-field/location/$location";

  //LIST ALL LOCATIONS
  static const listAllLocations = ApiConstants.url_base_dataaccess + "api-location/all?show-empty=false";

}
