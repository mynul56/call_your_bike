import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/chat_repository.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<dynamic> messages; // specific type to follow
  ChatLoaded(this.messages);
}

class ChatError extends ChatState {
  final String message;
  ChatError(this.message);
}

class ChatCubit extends Cubit<ChatState> {
  final ChatRepository _chatRepository;
  final List<dynamic> _messages = [];

  ChatCubit(this._chatRepository) : super(ChatInitial());

  void initChat(String bookingId) {
    emit(ChatLoading());
    _chatRepository.connect(bookingId);
    _chatRepository.listenToMessages((message) {
      _messages.add(message);
      emit(ChatLoaded(List.from(_messages)));
    });
    // For now, initial messages load is not implemented in repo, assuming empty start or listening for history event.
    // Ideally we fetch history here.
    emit(ChatLoaded(_messages));
  }

  void sendMessage(String content, String senderId, String bookingId) {
    _chatRepository.sendMessage(content, senderId, bookingId);
  }

  @override
  Future<void> close() {
    _chatRepository.dispose();
    return super.close();
  }
}
