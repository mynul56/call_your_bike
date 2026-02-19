import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../types/booking.dart';
import '../repositories/bookings_repository.dart';

abstract class BookingsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class BookingsInitial extends BookingsState {}

class BookingsLoading extends BookingsState {}

class BookingsSuccess extends BookingsState {}

class BookingsLoaded extends BookingsState {
  final List<Booking> bookings;
  BookingsLoaded(this.bookings);
  @override
  List<Object?> get props => [bookings];
}

class BookingsError extends BookingsState {
  final String message;
  BookingsError(this.message);
  @override
  List<Object?> get props => [message];
}

class BookingsCubit extends Cubit<BookingsState> {
  final BookingsRepository _bookingsRepository;

  BookingsCubit(this._bookingsRepository) : super(BookingsInitial());

  Future<void> createBooking(
    String bikeId,
    DateTime startTime,
    DateTime endTime,
  ) async {
    emit(BookingsLoading());
    try {
      await _bookingsRepository.createBooking(bikeId, startTime, endTime);
      emit(BookingsSuccess());
    } catch (e) {
      emit(BookingsError(e.toString()));
    }
  }

  Future<void> loadBookings() async {
    emit(BookingsLoading());
    try {
      final bookings = await _bookingsRepository.getBookings();
      emit(BookingsLoaded(bookings));
    } catch (e) {
      emit(BookingsError(e.toString()));
    }
  }

  Future<void> loadOwnerBookings() async {
    emit(BookingsLoading());
    try {
      final bookings = await _bookingsRepository.getOwnerBookings();
      emit(BookingsLoaded(bookings));
    } catch (e) {
      emit(BookingsError(e.toString()));
    }
  }

  Future<void> updateStatus(String bookingId, String status) async {
    // Optimistic update or reload? Let's reload for now to be safe.
    emit(BookingsLoading());
    try {
      await _bookingsRepository.updateBookingStatus(bookingId, status);
      await loadOwnerBookings(); // Reload list
    } catch (e) {
      emit(BookingsError(e.toString()));
    }
  }
}
