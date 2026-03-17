import 'dart:async';

class AuthRepository {
  // Simulating an API call to a backend or Firebase to send OTP
  Future<void> sendOtp(String phoneNumber) async {
    await Future.delayed(const Duration(seconds: 2));
    // Here we would interact with a true HTTP client
    return;
  }

  // Simulating the OTP verification API call
  Future<bool> verifyOtp(String otp) async {
    await Future.delayed(const Duration(seconds: 2));
    // For manual testing purposes, accept '123456' as a successful mocked OTP
    return otp == '123456';
  }
}
