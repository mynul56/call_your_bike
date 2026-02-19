import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bookings/types/booking.dart';
import '../bloc/payment_cubit.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/theme/app_colors.dart';
import '../../../injection_container.dart' as di;

class PaymentScreen extends StatelessWidget {
  final Booking booking;

  const PaymentScreen({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<PaymentCubit>(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Payment')),
        body: BlocConsumer<PaymentCubit, PaymentState>(
          listener: (context, state) {
            if (state is PaymentSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Payment Successful!')),
              );
              Navigator.of(
                context,
              ).pop(true); // Return true to indicate success
            } else if (state is PaymentFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}')),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is PaymentLoading;

            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Booking Summary',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 16),
                  _SummaryRow(
                    label: 'Bike',
                    value: '${booking.bike.brand} ${booking.bike.model}',
                  ),
                  _SummaryRow(
                    label: 'Total Amount',
                    value: '৳${booking.totalAmount.toStringAsFixed(0)}',
                  ),
                  const Spacer(),
                  PrimaryButton(
                    text: 'Pay Now',
                    isLoading: isLoading,
                    onPressed: () {
                      context.read<PaymentCubit>().makePayment(
                        booking.id,
                        booking.totalAmount,
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;

  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
