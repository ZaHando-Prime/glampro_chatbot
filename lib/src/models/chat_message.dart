import 'package:intl/intl.dart';
import 'product.dart';

class ChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final List<Product>? products;
  final bool hasProducts;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.products,
  }) : hasProducts = products != null && products.isNotEmpty;

  factory ChatMessage.fromUser(String text) {
    return ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );
  }

  factory ChatMessage.fromBot(Map<String, dynamic> json) {
    List<Product> products = [];
    if (json['products'] != null) {
      products = (json['products'] as List)
          .map((p) => Product.fromJson(p))
          .toList();
    }

    return ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: json['response'] ?? 'No response',
      isUser: false,
      timestamp: DateTime.now(),
      products: products,
    );
  }

  String get formattedTime {
    return DateFormat('HH:mm').format(timestamp);
  }
}