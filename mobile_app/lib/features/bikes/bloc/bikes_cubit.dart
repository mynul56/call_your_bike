import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../bikes/types/bike.dart';
import '../../bikes/repositories/bikes_repository.dart';

abstract class BikesState extends Equatable {
  @override
  List<Object?> get props => [];
}

class BikesInitial extends BikesState {}

class BikesLoading extends BikesState {}

class BikesLoaded extends BikesState {
  final List<Bike> bikes;
  BikesLoaded(this.bikes);
  @override
  List<Object?> get props => [bikes];
}

class BikesError extends BikesState {
  final String message;
  BikesError(this.message);
  @override
  List<Object?> get props => [message];
}

class BikesCubit extends Cubit<BikesState> {
  final BikesRepository _bikesRepository;

  BikesCubit(this._bikesRepository) : super(BikesInitial());

  Future<void> loadBikes({
    String? search,
    String? brand,
    double? minPrice,
    double? maxPrice,
  }) async {
    emit(BikesLoading());
    try {
      final bikes = await _bikesRepository.getBikes(
        search: search,
        brand: brand,
        minPrice: minPrice,
        maxPrice: maxPrice,
      );
      emit(BikesLoaded(bikes));
    } catch (e) {
      emit(BikesError(e.toString()));
    }
  }

  Future<void> addBike(
    String model,
    String brand,
    double pricePerHour,
    double pricePerDay,
    String location,
    String description,
    String imagePath,
  ) async {
    emit(BikesLoading());
    try {
      await _bikesRepository.createBike(
        model,
        brand,
        pricePerHour,
        pricePerDay,
        location,
        description,
        imagePath,
      );
      // Reload bikes after adding
      await loadBikes();
    } catch (e) {
      emit(BikesError(e.toString()));
      // If error, we might want to reload or just stay in error state?
      // For now, let's try to reload current list so UI isn't empty if it was before.
      // But maybe better to just emit error and let UI handle it.
    }
  }
}
