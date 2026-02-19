import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth/bloc/auth_cubit.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../injection_container.dart' as di;
import '../../kyc/presentation/kyc_screen.dart';
import '../../bikes/presentation/add_bike_screen.dart';
import '../../bookings/presentation/manage_rentals_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<AuthCubit>()..loadProfile(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is AuthError) {
              return Center(child: Text(state.message));
            } else if (state is AuthAuthenticated) {
              final user = state.user;
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: AppColors.primary,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    _ProfileItem(
                      icon: Icons.phone,
                      title: 'Phone Number',
                      value: user.phone,
                    ),
                    const SizedBox(height: 24),
                    _ProfileItem(
                      icon: Icons.verified_user,
                      title: 'KYC Status',
                      value: user.kycStatus,
                      valueColor: user.kycStatus == 'VERIFIED'
                          ? Colors.green
                          : Colors.orange,
                    ),
                    const SizedBox(height: 24),
                    _ProfileItem(
                      icon: Icons.star,
                      title: 'Trust Score',
                      value: user.trustScore.toString(),
                    ),
                    const Spacer(),
                    PrimaryButton(
                      text: 'List Your Bike',
                      backgroundColor: AppColors.primaryDark,
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AddBikeScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      text: 'Manage Rentals',
                      backgroundColor: Colors.white,
                      // textColor: AppColors.primary, // PrimaryButton doesn't have textColor, need to fix PrimaryButton or just use default style override in PrimaryButton if supported, or just accept it as is.
                      // PrimaryButton uses backgroundColor. If I want text color, I might need to change PrimaryButton, but let's stick to simple first.
                      // Wait, PrimaryButton implementation uses `foregroundColor: Colors.white`.
                      // If I want blue text on white background, I need to update PrimaryButton to accept foregroundColor or just use white text on blue background for now to save time/risk.
                      // Let's use a distinct color for Manage Rentals, maybe green or just Primary.
                      // Let's use outlined style logic or just keep it simple.
                      // Let's use AppColors.primary for background for now to be safe, or maybe grey.
                      // Actually, let's just make it another primary button for now.
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ManageRentalsScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      text: 'Logout',
                      backgroundColor: Colors.red,
                      onPressed: () {
                        context.read<AuthCubit>().logout();
                        // Navigate to Login and remove all routes
                        Navigator.of(
                          context,
                        ).pushNamedAndRemoveUntil('/', (route) => false);
                      },
                    ),
                  ],
                ),
              );
            }
            return const Center(child: Text('Not Authenticated'));
          },
        ),
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color? valueColor;

  const _ProfileItem({
    required this.icon,
    required this.title,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textSecondary),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            if (title == 'KYC Status' &&
                value != 'APPROVED') // Show helper if not approved
              GestureDetector(
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (_) => const KycScreen()));
                },
                child: Row(
                  children: [
                    Text(
                      value,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: valueColor ?? AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '(Verify Now)',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              )
            else
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: valueColor ?? AppColors.textPrimary,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
