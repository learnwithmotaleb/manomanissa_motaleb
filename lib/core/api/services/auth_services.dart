import 'dart:developer';
import '../../../views/login/model/login_model.dart';
import '../../../views/otp/model/reset_otp_verify.dart';
import '../../utils/basic_import.dart';
import '../end_point/api_end_points.dart';
import '../model/basic_success_model.dart';
import 'api_request.dart';

class AuthService {
  static final ApiRequest _api = ApiRequest();

  /// =============================================== ✅ Login ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isLoading = false.obs;

  loginProcess() async {
    return await AuthService.loginService(
      isLoading: isLoading,
      email: emailController.text,
      password: passwordController.text,
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<LoginModel> loginService({
    required RxBool isLoading,
    required String email,
    required String password,
  }) async {
    Map<String, dynamic> inputBody = {
      'email': email.trim(),
      'password': password,
    };

    return await _api.post(
      fromJson: LoginModel.fromJson,
      endPoint: ApiEndPoints.login,
      isLoading: isLoading,
      body: inputBody,
      queryParams: {},

      showSuccessSnackBar: false,
      onSuccess: (result) {
        AppStorage.save(token: result.data.accessToken, isLoggedIn: true);
        AppStorage.save(userId: result.data.user.userId);
        Get.offAllNamed(Routes.navigationScreen);
        log('✅ Login successful - Token saved');
      },
    );
  }

  /// =============================================== ✅ Register ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isLoading = false.obs;

  registerProcess() async {
    return await AuthService.registerService(
      isLoading: isLoading,
      fullName: nameController.text,
      email: emailController.text,
      password: passwordController.text,
      phone: phoneController.text, // optional
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<BasicSuccessModel> registerService({
    required RxBool isLoading,
    required String email,
    required String password,
    required String role,
    String? doctorId,
    String? phone,
  }) async {
    Map<String, dynamic> inputBody = {
      'email': email.trim(),
      'password': password,
      'role': role,
    };

    return await _api.post(
      fromJson: BasicSuccessModel.fromJson,
      endPoint: ApiEndPoints.register,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: true,
      onSuccess: (result) {
        Get.toNamed(
          Routes.verificationScreen,
          arguments: {"email": email.trim()},
        );
        log('✅ Registration successful - Token saved');
      },
    );
  }

  /// =============================================== ✅ OTP Verification ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isLoading = false.obs;

  otpVerifyProcess() async {
    return await AuthService.registerOtpVerifyService(
      isLoading: isLoading,
      code: otpController.text,
      email: email,
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<LoginModel> registerOtpVerifyService({
    required RxBool isLoading,
    required String code,
    required String email,
  }) async {
    Map<String, dynamic> inputBody = {
      'email': email.trim(),
      'otp': code.trim(),
    };

    return await _api.post(
      fromJson: LoginModel.fromJson,
      endPoint: ApiEndPoints.verifyOtp,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: false,
      onSuccess: (result) {
        AppStorage.save(token: result.data.accessToken);
        Get.toNamed(Routes.profile_setupScreen);
        log('✅ OTP verified successfully');
      },
    );
  }

  static Future<ResetOtpVerifyModel> forgotOtpVerifyService({
    required RxBool isLoading,
    required String code,
    required String email,
  }) async {
    Map<String, dynamic> inputBody = {
      'email': email.trim(),
      'otp': code.trim(),
    };

    return await _api.post(
      fromJson: ResetOtpVerifyModel.fromJson,
      endPoint: ApiEndPoints.verifyResetOtp,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: false,
      onSuccess: (result) {
        AppStorage.save(
          temporaryToken: result.data.resetToken,
        );
        Get.toNamed(Routes.reset_passwordScreen);
        log('✅ OTP verified successfully');
      },
    );
  }

  /// =============================================== ✅ Resend OTP ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isResending = false.obs;

  resendOtpProcess() async {
    return await AuthService.resendOtpService(
      isLoading: isResending,
      email: email,
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<BasicSuccessModel> resendOtpService({
    required RxBool isLoading,
    required String email,
  }) async {
    Map<String, dynamic> inputBody = {'email': email.trim()};

    return await _api.post(
      fromJson: BasicSuccessModel.fromJson,
      endPoint: ApiEndPoints.resendOtp,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: true,
      onSuccess: (result) {
        log('✅ OTP resent successfully');
      },
    );
  }

  /// =============================================== ✅ Forgot Password ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isLoading = false.obs;

  forgotPasswordProcess() async {
    return await AuthService.forgotPasswordService(
      isLoading: isLoading,
      email: emailController.text,
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<BasicSuccessModel> forgotPasswordService({
    required RxBool isLoading,
    required String email,
  }) async {
    Map<String, dynamic> inputBody = {'email': email.trim()};

    return await _api.post(
      fromJson: BasicSuccessModel.fromJson,
      endPoint: ApiEndPoints.forgotPassword,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: true,
      onSuccess: (result) {
        Get.toNamed(Routes.otpScreen);

        log('✅ Forgot password email sent - OTP verification required');
      },
    );
  }

  /// =============================================== ✅ Reset Password ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isLoading = false.obs;

  resetPasswordProcess() async {
    return await AuthService.resetPasswordService(
      isLoading: isLoading,
      password: passwordController.text,
      email: email,
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<BasicSuccessModel> resetPasswordService({
    required RxBool isLoading,
    required String password,
    // required String email,
  }) async {
    Map<String, dynamic> inputBody = {
      // 'email': email.trim(),
      'resetToken': AppStorage.temporaryToken,
      'newPassword': password,
    };

    return await _api.post(
      fromJson: BasicSuccessModel.fromJson,
      endPoint: ApiEndPoints.resetPassword,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: true,
      onSuccess: (result) {
        AppStorage.save(temporaryToken: '');
        Get.toNamed(Routes.confirmScreen);
        log('✅ Password reset successful - Please login with new password');
      },
    );
  }

  /// =============================================== ✅ Change Password ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  RxBool isLoading = false.obs;

  changePasswordProcess() async {
    return await AuthService.changePasswordService(
      isLoading: isLoading,
      oldPassword: currentPasswordController.text,
      newPassword: newPasswordController.text,
    );
  }
  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<BasicSuccessModel> changePasswordService({
    required RxBool isLoading,
    required String oldPassword,
    required String newPassword,
  }) async {
    Map<String, dynamic> inputBody = {
      'oldPassword': oldPassword,
      'newPassword': newPassword,
      // 'confirmPassword': newPassword,
    };

    return await _api.patch(
      fromJson: BasicSuccessModel.fromJson,
      endPoint: ApiEndPoints.userChangePassword,
      isLoading: isLoading,
      body: inputBody,
      showSuccessSnackBar: true,
      onSuccess: (result) {
        // Get.offAll(
        //   ConfirmationWidget(
        //     iconPath: Assets.icons.vector,
        //     title: "Password Update Successfully",
        //     subtitle: 'your password has been changed successfully',
        //   ),
        // );
        Get.offAllNamed(Routes.navigationScreen);
        log('✅ Password changed successfully');
      },
    );
  }

  /// =============================================== ✅ Logout ================================================== ///
  /*
  Usage:
  ──────────────────────────────────────────────────────────────────────────
  // Option 1: Simple logout (no API call)
  logoutProcess() {
    AuthService.logoutService();
  }

  // Option 2: Logout with API call
  RxBool isLoading = false.obs;

  logoutProcess() async {
    await AuthService.logoutService(
      isLoading: isLoading,
      callApi: true, // if backend requires logout endpoint
    );
  }

  ──────────────────────────────────────────────────────────────────────────
  */
  static Future<void> logoutService({
    RxBool? isLoading,
    bool callApi = false,
    bool showSuccessSnackBar = true,
  }) async {
    try {
      if (callApi) {
        await _api.post(
          fromJson: BasicSuccessModel.fromJson,
          endPoint: ApiEndPoints.logout,
          isLoading: isLoading ?? false.obs,
          body: {'token': AppStorage.temporaryToken},
          showSuccessSnackBar: showSuccessSnackBar,
        );
      }

      AppStorage.clear();
      Get.offAllNamed(Routes.loginScreen);
      log('✅ Logout successful - All data cleared');
    } catch (e) {
      log('⚠️ Logout API failed, but clearing local data anyway');
      AppStorage.clear();
      Get.offAllNamed(Routes.loginScreen);
    }
  }
}
