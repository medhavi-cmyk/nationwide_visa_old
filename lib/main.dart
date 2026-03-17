import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nationwidevisasconsultationapp/utils/theme.dart';
import 'package:nationwidevisasconsultationapp/repositories/auth_repository.dart';
import 'package:nationwidevisasconsultationapp/viewmodels/auth/auth_bloc.dart';
import 'package:nationwidevisasconsultationapp/viewmodels/registration/registration_bloc.dart';
import 'package:nationwidevisasconsultationapp/routes/app_routes.dart';
import 'package:nationwidevisasconsultationapp/views/dashboard/dashboard_screen.dart';

//  entry point of the application
//  the app will start from the splash screen
//  the splash screen will display the logo of the company

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [RepositoryProvider(create: (context) => AuthRepository())],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: RepositoryProvider.of<AuthRepository>(context),
            ),
          ),
          BlocProvider(create: (context) => RegistrationBloc()),
        ],

        // child: MaterialApp(
        //   debugShowCheckedModeBanner: false,
        //   title: 'Nationwide Visas',
        //   theme: AppTheme.lightTheme,
        //   home: const DashboardScreen(),
        // ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Nationwide Visas',
          theme: AppTheme.lightTheme,
          initialRoute: AppRoutes.splash,
          onGenerateRoute: AppRouter.generateRoute,
        ),
      ),
    );
  }
}
