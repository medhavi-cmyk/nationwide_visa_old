import os

path = r"c:\Users\medha\Desktop\nationwidevisasconsultationapp\lib\views\registration\otp_verification_screen.dart"
with open(path, 'r', encoding='utf-8') as f:
    text = f.read()

text = text.replace('final _smartAuth = SmartAuth();', 'final _smartAuth = SmartAuth.instance;')
text = text.replace('_smartAuth.removeSmsListener();', '_smartAuth.removeUserConsentApiListener();')

old_listener = """  void _startSmsListener() async {
    final res = await _smartAuth.getSmsCode(
      useUserConsentApi: true,
    );
    if (res.hasData && res.data != null) {
      if (mounted) {
         _otpController.text = res.data!;
         // Auto verify
         context.read<AuthBloc>().add(VerifyOtpEvent(res.data!));
      }
    }
  }"""

new_listener = """  void _startSmsListener() async {
    final res = await _smartAuth.getSmsWithUserConsentApi();
    if (res.hasData && res.data?.code != null) {
      if (mounted) {
         _otpController.text = res.data!.code!;
         // Auto verify
         context.read<AuthBloc>().add(VerifyOtpEvent(res.data!.code!));
      }
    }
  }"""

text = text.replace(old_listener, new_listener)

with open(path, 'w', encoding='utf-8', newline='') as f:
    f.write(text)
print("Done")
