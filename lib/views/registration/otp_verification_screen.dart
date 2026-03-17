import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:smart_auth/smart_auth.dart';
import '../../viewmodels/auth/auth_bloc.dart';
import '../../routes/app_routes.dart';
import '../../utils/theme.dart';
import '../widgets/custom_button.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  const OtpVerificationScreen({super.key, required this.phoneNumber});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _otpController = TextEditingController();
  final SmartAuth smartAuth = SmartAuth.instance;

  @override
  void initState() {
    super.initState();
    _startSmsListener();
  }

  void _startSmsListener() async {
    if (kIsWeb) return;
    
    try {
      await smartAuth.getAppSignature();
      final smsRes = await smartAuth.getSmsWithUserConsentApi();

      if (smsRes.hasData && smsRes.data?.code != null) {
        if (mounted) {
          _otpController.text = smsRes.data!.code!;
          context.read<AuthBloc>().add(VerifyOtpEvent(smsRes.data!.code!));
        }
      }
    } catch (e) {
      debugPrint("SmartAuth error: $e");
    }
  }

  @override
  void dispose() {
    if (!kIsWeb) {
      smartAuth.removeUserConsentApiListener();
    }
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    final defaultPinTheme = PinTheme(
      width: 50,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 22,
        color: AppColors.accentGold,
        // color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: Colors.black.withAlpha(50),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withAlpha(50)),
      ),
    );

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF4A0000),
                  Color(0xFF8B0000),
                  Color(0xFF4A0000),
                ],
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0.05,
              child: Image.asset(
                'assets/images/nwdbannner.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const SizedBox(),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 20.0,
                  ),
                  child: BlocConsumer<AuthBloc, AuthState>(
                    listener: (context, state) {
                      if (state is AuthSuccess) {
                        Navigator.pushReplacementNamed(
                          context,
                          AppRoutes.verified,
                        );
                      } else if (state is AuthError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: AppColors.accentGold,
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 500),
                            width: isMobile ? size.width * 0.9 : 450,
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: Colors.white.withAlpha(20),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Colors.white.withAlpha(40),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withAlpha(50),
                                  blurRadius: 30,
                                  offset: const Offset(0, 15),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.arrow_back_ios,
                                      color: Colors.white,
                                    ),
                                    onPressed: () =>
                                        Navigator.pushReplacementNamed(
                                          context,
                                          AppRoutes.phoneInput,
                                        ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                // Illustration/Icon equivalent
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: AppColors.accentGold.withAlpha(20),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.mail_outline_rounded,
                                    size: 60,
                                    color: AppColors.accentGold,
                                  ),
                                ),
                                const SizedBox(height: 40),
                                const Text(
                                  "OTP Verification",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  "Enter the OTP sent to\n${widget.phoneNumber}",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.white.withAlpha(200),
                                    height: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 40),

                                Pinput(
                                  length: 6,
                                  controller: _otpController,
                                  defaultPinTheme: defaultPinTheme,
                                  focusedPinTheme: defaultPinTheme.copyWith(
                                    decoration: defaultPinTheme.decoration!
                                        .copyWith(
                                          border: Border.all(
                                            color: AppColors.accentGold,
                                            width: 2,
                                          ),
                                          color: Colors.white,
                                        ),
                                  ),
                                  submittedPinTheme: defaultPinTheme.copyWith(
                                    decoration: defaultPinTheme.decoration!
                                        .copyWith(
                                          color: Colors.white,
                                          border: Border.all(
                                            color: AppColors.accentGold
                                                .withAlpha(50),
                                          ),
                                        ),
                                  ),
                                  onCompleted: (pin) {
                                    context.read<AuthBloc>().add(
                                      VerifyOtpEvent(pin),
                                    );
                                  },
                                ),

                                const SizedBox(height: 30),

                                // Resend OTP Section
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Didn't receive the OTP? ",
                                      style: TextStyle(
                                        color: Colors.white.withAlpha(200),
                                        fontSize: 14,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        // Add resend functionality here or trigger event
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text("OTP Resent"),
                                          ),
                                        );
                                      },
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      child: const Text(
                                        "Resend OTP",
                                        style: TextStyle(
                                          color: AppColors.accentGold,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 40),
                                SizedBox(
                                  width: double.infinity,
                                  child: AnimatedGradientButton(
                                    text: "Verify",
                                    isLoading: state is AuthLoading,
                                    onPressed: () {
                                      final pin = _otpController.text;
                                      if (pin.length != 6) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Please enter a complete 6-digit OTP.",
                                            ),
                                            backgroundColor:
                                                AppColors.accentGold,
                                          ),
                                        );
                                        return;
                                      }
                                      context.read<AuthBloc>().add(
                                        VerifyOtpEvent(pin),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
