// ignore_for_file: constant_identifier_names

// const String url = String.fromEnvironment("BASE_URL");
// const String url = "http://192.168.40.77:8000";
// const String url = "https://henock.softvencefsd.xyz";
// const String url = "https://puppy.softvencefsd.xyz/api";
const String url = "https://showme.softvencealpha.com/api/v1/";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

final class EndPoints {
  EndPoints._();
  static String login() => "account/login/";
  static String signup() => "account/signup/";
  static String verifyOtp() => "account/verify-otp/";
  static String forgetPass() => "account/password-reset/request/";
  static String verifyForgetPass() => "account/password-reset/verify-otp/";
  static String resendOtp() => "account/resend-otp/";
  static String resendForgetOtp() => "/resend-otp";
  static String resetPassword() => "account/password-reset/set-new-password/";
  static String userProfile() => "profiles/profile/";
  static String editProfile() => "profiles/profile/";
  static String changePassword() => "account/change-password/";
  static String logout() => "/account/logout/";
  static String deleteAccount() => "profiles/account/delete/";
  static String getPrivacy() => "/privacy-policy";
  static String getTerms() => "/terms-and-condition";
  static String getFaq() => "/faqs";

  // trip
  static String addTrip() => "home/trips/create/";
  static String tripDetails(int id) => "home/trips/$id/";
  static String addBooking(int id) => "home/trips/$id/bookings/create/";
  static String getTrip(String status) => "home/trips/?status=$status";
  static String getBooking(int id) => "home/trips/$id/bookings/";
  static String editTrip(int id) => "home/trips/$id/update/";
  static String editBooking(int id) => "home/bookings/$id/update/";
  static String update(int id) => "home/bookings/$id/update/";
  static String getBookingDetails(int id) => "home/bookings/$id/";
  static String accessMember(int id, String userId) =>
      "home/trips/$id/members/$userId/permission/update/";
  static String getSearchTrip(String searchqury) =>
      "home/trips/search/?search=$searchqury";
  static String bookingAttachtament(int id) =>
      "home/bookings/$id/attachments/create/";

  //Expense
  static String expenselist() => "home/trips/";
  static String calender(String date) => "home/bookings/?date=$date";

  // invite member
  static String inviteMember(int id) => "home/trip/$id/invite/";
  static String memberList(int id) => "home/trip/$id/members/";

  // expense
  static String expense(int id) => "expenses/trip/$id/expenses/";
  static String balanceExpense(int id) => "expenses/trip/$id/expenses/balance/";
  static String reimburseBalance(int id) =>
      "expenses/trip/$id/expenses/reimburse/";
  static String addExpense(int id) => "expenses/trip/$id/expenses/create/";
  static String editExpense(int tripId, int expenseId) =>
      "expenses/trip/$tripId/expense/$expenseId/update/";

  //todos
  static String todosList(int id, String status) =>
      "trips/$id/todos/?filter=$status";
  static String toggleTOdo(int id) => "todos/$id/toggle-complete/";
  static String member(int id) => "home/trip/$id/members/";
  static String addTodo(int id) => "trips/$id/todos/";
  static String editTodo(int id) => "todos/$id/";

  //wallet
  static String addDocuments(int id) => "wallet/folder/$id/documents/create/";
  static String editDocuments(int id) => "wallet/documents/$id/edit/";
  static String getDocuments(int id) => "wallet/folder/$id/documents/";
  static String getMemnbers() => "wallet/members/";
  static String addMember() => "wallet/folders/create/";
  static String editMember(int id) => "wallet/folders/$id/edit/";
  static String deleteDocuments(int id) => "wallet/documents/$id/delete/";
  static String deleteMembers(String id) => "wallet/folders/$id/delete/";
  static String searchDocments(String searchQuery) =>
      "wallet/search/?q=$searchQuery";
  static String searchMember(String searchQuery) =>
      "wallet/users/search/?q=$searchQuery";

  //

  static String chatRetrive(int id) => "chat/trips/$id/messages/";
  static String deleteTrip(int id) => "home/trips/$id/delete/";
  static String deleteTodo(int id) => "todos/$id/";

  //notification

  static String token() => "notifications/register-fcm-token/";
  //social login

  static String socialLogin() => "socialauth/google/";
  // privacy policy
  static String privacyPolicy() => "core/privacy/";
  static String termsAndCondition() => "core/terms/";
  static String getPerson() => "wallet/folders/";
  static String getCurrency() => "expenses/currencies/";

  //help center
  static String getMessage() => "supportmessage/support/chat/";
  static String chatCreate() => "supportmessage/support/chat/";
  static String sendMessage() => "supportmessage/support/message/send/";
  static String stripePayment(int id) =>
      "payment/expenses/$id/apple-pay/create-intent/";
  static String expenseDetials(String expenseId) =>
      "expenses/expense/$expenseId/reimburse/";

  //notification

  static String notification() => "notifications/";
  static String tripAccept(String id) => "home/trips/invitations/accept/$id/";
  static String tripInvite(String id) => "home/trips/invitations/decline/$id/";
}
