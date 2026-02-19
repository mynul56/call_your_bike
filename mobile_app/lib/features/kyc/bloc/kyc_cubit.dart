import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../repositories/kyc_repository.dart';

// States
abstract class KycState extends Equatable {
  @override
  List<Object?> get props => [];
}

class KycInitial extends KycState {}

class KycImagesSelected extends KycState {
  final File? idImage;
  final File? selfieImage;

  KycImagesSelected({this.idImage, this.selfieImage});

  @override
  List<Object?> get props => [idImage, selfieImage];

  KycImagesSelected copyWith({File? idImage, File? selfieImage}) {
    return KycImagesSelected(
      idImage: idImage ?? this.idImage,
      selfieImage: selfieImage ?? this.selfieImage,
    );
  }
}

class KycLoading extends KycState {}

class KycSuccess extends KycState {}

class KycError extends KycState {
  final String message;
  KycError(this.message);
  @override
  List<Object?> get props => [message];
}

// Cubit
class KycCubit extends Cubit<KycState> {
  final KycRepository _kycRepository;

  KycCubit(this._kycRepository) : super(KycInitial());

  File? _idImage;
  File? _selfieImage;

  void selectIdImage(File image) {
    _idImage = image;
    emit(KycImagesSelected(idImage: _idImage, selfieImage: _selfieImage));
  }

  void selectSelfieImage(File image) {
    _selfieImage = image;
    emit(KycImagesSelected(idImage: _idImage, selfieImage: _selfieImage));
  }

  Future<void> submitKyc() async {
    if (_idImage == null || _selfieImage == null) {
      emit(KycError('Please select both ID and Selfie images'));
      return;
    }

    emit(KycLoading());
    try {
      await _kycRepository.uploadKyc(_idImage!, _selfieImage!);
      emit(KycSuccess());
    } catch (e) {
      emit(KycError(e.toString()));
      // Emit state again to allow retry and show images
      emit(KycImagesSelected(idImage: _idImage, selfieImage: _selfieImage));
    }
  }
}
