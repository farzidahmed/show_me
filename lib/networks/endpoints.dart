// ignore_for_file: constant_identifier_names

// const String url = String.fromEnvironment("BASE_URL");
// const String url = "http://192.168.40.77:8000";
// const String url = "https://henock.softvencefsd.xyz";
// const String url = "https://puppy.softvencefsd.xyz/api";
const String url = "https://breatheasy222.com/api";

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
  static String login() => "/login";
  static String signup() => "/register";
  static String verifyOtp() => "/register-otp-verify";
  static String forgetPass() => "/forgot-password";
  static String verifyForgetPass() => "/verify-otp";
  static String resendOtp() => "/api/register";
  static String resendForgetOtp() => "/resend-otp";
  static String resetPassword() => "/reset-password";
  static String userProfile() => "/profile";
  static String editProfile() => "/update-profile";
  static String logout() => "/logout";
  static String deleteAccount() => "/delete-profile";
  static String getPrivacy() => "/privacy-policy";
  static String getTerms() => "/terms-and-condition";
  static String getFaq() => "/faqs";
  static String addNotes(int id) => "/note/create/$id";
  static String getNotes() => "/my-notes";
  static String editNotes(int id) => "/api/register";
  static String noteDetails(int id) => "/api/register";
  static String deleteNote(int id) => "/note/delete/$id";

  static String addWater() => "/water/goal";
  static String getWaterStatus() => "/water";
  static String decrementWater() => "/water/delete";
  static String incrementWater() => "/water/add";

  static String createPost() => "/post/create";
  static String getPost() => "/posts";
  static String getMyPost() => "/my-posts";
  static String deletePost(int id) => "/post/delete/$id";

  static String likePost() => "/post/react";
  static String createComment() => "/post/comment";
  static String replyComment() => "/post/comment/reply";
  static String getComment(int id) => "/comments/$id";

  static String createMood() => "/mood/create";
  static String yogacategoryDetails(
    String category,
    String? level,
    String? type,
    String? duration,
  ) => "/$category?level=$level&type=$type&duration=$duration";

  static String getGuidedMeditation() => "/latest/guided-meditation";
  static String getActivity(String date) => "/user-video-activity?date=$date";
  static String uploadVideoDuration() => "/user-video-activity/store";
  static String getContentType() => "/content-type";
  static String search(String? search) => "/search?search=$search";

  static String getOverAllActivity() => "/overall-activity";
  static String getMoodList(String month, String year) =>
      "/mood?month=$month&year=$year";

  static String dailyVideo() => "/daily-video";
}
