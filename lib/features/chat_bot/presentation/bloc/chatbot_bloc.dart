import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:final_year_project/features/chat_bot/domain/entities/chat_message.dart';
import 'package:final_year_project/features/chat_bot/domain/repositories/chat_repository.dart';
import 'package:final_year_project/features/chat_bot/presentation/bloc/chatbot_events.dart';
import 'package:final_year_project/features/chat_bot/presentation/bloc/chatbot_state.dart';

class ChatbotBloc extends Bloc<ChatbotEvent, ChatbotState> {
  final ChatRepository chatRepository;

  ChatbotBloc(this.chatRepository) : super(const ChatbotInitial()) {
    on<SendMessageEvent>(_onSendMessage);
    on<ClearChatEvent>(_onClearChat);
  }

  Future<void> _onSendMessage(SendMessageEvent event, Emitter<ChatbotState> emit) async {
    final currentMessages = state is ChatbotLoaded
        ? (state as ChatbotLoaded).messages
        : state is ChatbotLoading
            ? (state as ChatbotLoading).messages
            : state is ChatbotError
                ? (state as ChatbotError).messages
                : <ChatMessage>[];

    // Add user message
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: event.message,
      isUser: true,
      timestamp: DateTime.now(),
    );

    final updatedMessages = [...currentMessages, userMessage];
    emit(ChatbotLoading(updatedMessages));

    try {
      // Get AI response
      final response = await chatRepository.sendMessage(event.message, currentMessages);

      // Add AI message
      final aiMessage = ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: response,
        isUser: false,
        timestamp: DateTime.now(),
      );

      emit(ChatbotLoaded([...updatedMessages, aiMessage]));
    } catch (e) {
      emit(ChatbotError(e.toString(), updatedMessages));
    }
  }

  void _onClearChat(ClearChatEvent event, Emitter<ChatbotState> emit) {
    emit(const ChatbotInitial());
  }
}

