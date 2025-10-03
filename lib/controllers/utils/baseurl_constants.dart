// lib/constants.dart

class ApiConstants {
  static const String baseUrl = 'http://192.168.1.6:8000/api';
  //  static const String baseUrl = 'http://127.0.0.1:8000/api';

// authentication endpoints
  static const String loginUrl = '$baseUrl/login';
  static const String registerUrl = '$baseUrl/register';
  static const String sendOtpUrl = '$baseUrl/send_otp';
  static const String validateOtpUrl = '$baseUrl/validate_otp';
  static const String updatePasswordUrl = '$baseUrl/update_password';

  // Challanges endpoint
  static const String createChallengesUrl = '$baseUrl/create_challenge';
  static const String reactToChallengesUrl = '$baseUrl/like_challenge';
  static const String acceptChallengesUrl = '$baseUrl/accept_challenge';
  static const String addCommentToChallengesPostUrl = '$baseUrl/comment';

  // Foodlogs endpoints
  static const String reactToFoodLogsPostUrl = '$baseUrl/like_food_log';
  static const String reactToFoodLogsPostCommentUrl =
      '$baseUrl/like_food_log_comment';
  static const String createFoodLogsPostUrl = '$baseUrl/create_food_log';
  static const String addCommentToFoodLogsPostUrl = '$baseUrl/comment_food_log';

  // leaderboard endpoints
  static const String leaderboardUrl = '$baseUrl/leaderboard';

  // update profile endpoints
  static const String fetchSocialDetailUrl = '$baseUrl/social_detail';
  static const String updateProfileUrl = '$baseUrl/update_profile';

  // reels endpoints
  static const String getsShortsUrl = '$baseUrl/get_shorts';
  static const String likeShortsUrl = '$baseUrl/like_accepted_challenge';
  static const String uploadReelsUrl = '$baseUrl/accept_challenge_upload';
}
