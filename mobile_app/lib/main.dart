import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/login_screen.dart';
import 'features/auth/bloc/auth_cubit.dart';
import 'injection_container.dart' as di;

import 'package:flutter_stripe/flutter_stripe.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  Stripe.publishableKey =
      'pk_test_placeholder'; // Replace with env var in production
  runApp(const CallYourBikeApp());
}

class CallYourBikeApp extends StatelessWidget {
  const CallYourBikeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<AuthCubit>(),
      child: MaterialApp(
        title: 'Call Your Bike',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const LoginScreen(),
      ),
    );
  }
}
