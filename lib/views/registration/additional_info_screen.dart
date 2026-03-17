import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../viewmodels/registration/registration_bloc.dart';
import '../../utils/theme.dart';
import '../../routes/app_routes.dart';

class AdditionalInfoScreen extends StatefulWidget {
  const AdditionalInfoScreen({super.key});

  @override
  State<AdditionalInfoScreen> createState() => _AdditionalInfoScreenState();
}

class _AdditionalInfoScreenState extends State<AdditionalInfoScreen> {
  String? _selectedVisaType;
  final _formKey = GlobalKey<FormState>();
  final List<String> _visaTypes = [
    "Canada PR Visa",
    "Australia PR Visa",
    "UK Work Visa",
    "USA H1B Visa",
    "Study Visa",
    "Tourist Visa"
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient matching styling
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
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
                  child: BlocConsumer<RegistrationBloc, RegistrationState>(
                    listener: (context, state) {
                      if (state is RegistrationComplete) {
                        showDialog(
                          context: context, 
                          barrierDismissible: false,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: const Row(
                              children: [
                                Icon(Icons.check_circle, color: AppColors.successGreen),
                                SizedBox(width: 8),
                                Text("Success", style: TextStyle(color: AppColors.primaryRed, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            content: const Text("Profile fully registered!\nYou are ready for video consultation."),
                            actions: [
                              TextButton(
                                 onPressed: () { 
                                   Navigator.pushNamedAndRemoveUntil(
                                     context, 
                                     AppRoutes.dashboard, 
                                     (route) => false,
                                   );
                                 }, 
                                 child: const Text("GO TO DASHBOARD", style: TextStyle(color: AppColors.primaryRed, fontWeight: FontWeight.bold))
                               )
                             ]
                         ));
                      } else if (state is RegistrationError) {
                         ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.message), backgroundColor: AppColors.accentGold),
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
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                Row(
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                                      onPressed: () => Navigator.pushReplacementNamed(context, AppRoutes.basicDetails),
                                    ),
                                    const Text(
                                      "Goals",
                                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "Select your immigration goal so we can match you with the right consultant.",
                                  style: TextStyle(fontSize: 14, color: Colors.white.withAlpha(200)),
                                ),
                                const SizedBox(height: 40),
                                
                                Theme(
                                  data: Theme.of(context).copyWith(
                                    canvasColor: AppColors.primaryRed, // Dropdown menu background
                                  ),
                                  child: DropdownButtonFormField<String>(
                                    style: const TextStyle(color: Colors.white, fontSize: 16),
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please select a visa type';
                                      }
                                      return null;
                                    },
                                    decoration: InputDecoration(
                                      labelText: "Visa Type Interested",
                                      labelStyle: TextStyle(color: Colors.white.withAlpha(150)),
                                      prefixIcon: const Icon(Icons.flight_takeoff, color: AppColors.accentGold),
                                      filled: true,
                                      fillColor: Colors.black.withAlpha(50),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        borderSide: BorderSide.none,
                                      ),
                                      errorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        borderSide: const BorderSide(color: AppColors.accentGold, width: 2),
                                      ),
                                      focusedErrorBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        borderSide: const BorderSide(color: AppColors.accentGold, width: 2),
                                      ),
                                      errorStyle: const TextStyle(color: AppColors.accentGold, fontWeight: FontWeight.bold),
                                    ),
                                    iconEnabledColor: AppColors.accentGold,
                                    dropdownColor: AppColors.primaryRed, // Ensures text is visible against dark red
                                    initialValue: _selectedVisaType,
                                    items: _visaTypes.map((type) => DropdownMenuItem(
                                      value: type,
                                      child: Text(type, style: const TextStyle(color: Colors.white)),
                                    )).toList(),
                                    onChanged: (val) {
                                      setState(() { _selectedVisaType = val; });
                                    },
                                  ),
                                ),
                                
                                const SizedBox(height: 50),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.accentGold,
                                      foregroundColor: AppColors.secondaryRed,
                                      padding: const EdgeInsets.symmetric(vertical: 16),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                      elevation: 5,
                                    ),
                                      onPressed: state is RegistrationLoading 
                                          ? null 
                                          : () {
                                              if (_formKey.currentState!.validate()) {
                                                context.read<RegistrationBloc>().add(
                                                  SubmitAdditionalInfoEvent(
                                                    visaType: _selectedVisaType ?? '',
                                                    consultationLanguage: "English"
                                                  )
                                                );
                                              }
                                            },
                                    child: state is RegistrationLoading 
                                        ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: AppColors.secondaryRed, strokeWidth: 3))
                                        : const Text("FINISH SETUP", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.5)),
                                  ),
                                ),
                              ],
                            ),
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
