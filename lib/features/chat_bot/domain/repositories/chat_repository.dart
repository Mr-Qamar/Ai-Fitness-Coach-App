import 'package:final_year_project/features/chat_bot/domain/entities/chat_message.dart';

abstract class ChatRepository {
  Future<String> sendMessage(String message, List<ChatMessage> conversationHistory);
}

