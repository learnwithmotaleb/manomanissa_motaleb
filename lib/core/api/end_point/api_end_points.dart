class ApiEndPoints {
  static const String baseUrl = 'https://pn9hvmp3-3002.asse.devtunnels.ms/api';
  static const String aiBaseUrl = 'http://10.10.20.111:8006';


  // AUTH ENDPOINTS
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String forgotPassword = '/auth/send-reset-otp';
  static const String resetPassword = '/auth/reset-password';
  static const String verifyOtp = '/auth/verify-reg-otp';
  static const String verifyResetOtp = '/auth/verify-reset-otp';
  static const String resendOtp = '/auth/resend-otp';
  static const String changePassword = '/auth/resend-otp';

  static const String userChangePassword = '/users/change-password';
  static const String privacyPolicy = '/legal-content/privacy-policy';
  static const String termsConditions = '/legal-content/terms-and-conditions';
  static const String onboarding = '/onboarding';

  // METRICS ENDPOINTS
  static const String sleepMetric = '/metrics/sleep';
  static const String hydrationMetric = '/metrics/hydration';
  static const String activityMetric = '/metrics/activity';
  static const String nutritionMetric = '/metrics/nutrition';
}
