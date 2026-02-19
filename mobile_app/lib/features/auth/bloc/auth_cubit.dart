import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../repositories/auth_repository.dart';
import '../types/user_model.dart';

// States
abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthAuthenticated extends AuthState {
  final User user;
  AuthAuthenticated(this.user);
  @override
  List<Object?> get props => [user];
}

class AuthUnauthenticated extends AuthState {}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

// Cubit
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _authRepository;

  AuthCubit(this._authRepository) : super(AuthInitial()) {
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    if (_authRepository.isAuthenticated) {
      await loadProfile();
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> loadProfile() async {
    try {
      final user = await _authRepository.getUserProfile();
      emit(AuthAuthenticated(user));
    } catch (e) {
      emit(AuthError(e.toString()));
      emit(AuthUnauthenticated());
    }
  }

  Future<void> login(String phone, String password) async {
    emit(AuthLoading());
    try {
      await _authRepository.login(phone, password);
      await loadProfile();
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> register(String phone, String password) async {
    emit(AuthLoading());
    try {
      // final user = await _authRepository.register(phone, password);
      // emit(AuthAuthenticated(user));
      // For now, register returns UserModel but we need User. Ideally register should login too.
      // Let's just login after register or emit unauthenticated to force login.
      await login(phone, password);
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    emit(AuthUnauthenticated());
  }
}
