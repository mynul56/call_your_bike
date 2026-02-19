import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import '../repositories/payments_repository.dart';

abstract class PaymentState {}

class PaymentInitial extends PaymentState {}

class PaymentLoading extends PaymentState {}

class PaymentSuccess extends PaymentState {}

class PaymentFailure extends PaymentState {
  final String message;
  PaymentFailure(this.message);
}

class PaymentCubit extends Cubit<PaymentState> {
  final PaymentsRepository _paymentsRepository;

  PaymentCubit(this._paymentsRepository) : super(PaymentInitial());

  Future<void> makePayment(String bookingId, double amount) async {
    emit(PaymentLoading());
    try {
      // 1. Create Payment Intent
      final clientSecret = await _paymentsRepository.createPaymentIntent(
        bookingId,
      );

      // 2. Initialize Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: 'Call Your Bike',
          style: ThemeMode.light,
        ),
      );

      // 3. Present Payment Sheet
      await Stripe.instance.presentPaymentSheet();

      // 4. Confirm Payment (Backend handles confirmation via webhook usually, but for simple flow we might assume success here if presentPaymentSheet doesn't throw)
      // Actually, we might want to call backend to update status to CONFIRMED if webhook is not set up.
      // But let's assume success state here.
      emit(PaymentSuccess());
    } on StripeException catch (e) {
      emit(PaymentFailure(e.error.localizedMessage ?? 'Payment failed'));
    } catch (e) {
      emit(PaymentFailure(e.toString()));
    }
  }
}
