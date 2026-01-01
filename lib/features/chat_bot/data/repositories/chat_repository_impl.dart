import 'package:final_year_project/features/chat_bot/data/data_sources/openrouter_data_source.dart';
import 'package:final_year_project/features/chat_bot/domain/entities/chat_message.dart';
import 'package:final_year_project/features/chat_bot/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl implements ChatRepository {
  final OpenRouterDataSource _dataSource;

  ChatRepositoryImpl(this._dataSource);

  @override
  Future<String> sendMessage(String message, List<ChatMessage> conversationHistory) async {
    final history = conversationHistory.map((msg) => {
      'content': msg.content,
      'isUser': msg.isUser.toString(),
    }).toList();

    return await _dataSource.sendMessage(message, history);
  }
}

