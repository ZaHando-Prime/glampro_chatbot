import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../models/chat_message.dart';
import 'product_card.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;
  final Color primaryColor;
  final Color accentColor;

  const MessageBubble({
    Key? key,
    required this.message,
    required this.primaryColor,
    required this.accentColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        mainAxisAlignment: 
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) _buildAvatar(context),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.75,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: message.isUser
                          ? primaryColor
                          : Colors.grey[50],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: Radius.circular(
                          message.isUser ? 20 : 4,
                        ),
                        bottomRight: Radius.circular(
                          message.isUser ? 4 : 20,
                        ),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MarkdownBody(
                          data: message.text,
                          styleSheet: MarkdownStyleSheet(
                            p: TextStyle(
                              color: message.isUser 
                                  ? Colors.white 
                                  : const Color(0xFF2D3436),
                              fontSize: 15,
                              height: 1.5,
                            ),
                            strong: TextStyle(
                              color: message.isUser 
                                  ? Colors.white 
                                  : accentColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          message.formattedTime,
                          style: TextStyle(
                            color: message.isUser
                                ? Colors.white.withOpacity(0.7)
                                : Colors.grey[500],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (message.hasProducts) ...[
                    const SizedBox(height: 8),
                    ...message.products!.map((product) => ProductCard(
                      product: product,
                      isUser: message.isUser,
                      primaryColor: primaryColor,
                      accentColor: accentColor,
                    )),
                  ],
                ],
              ),
            ),
          ),
          if (message.isUser) const SizedBox(width: 8),
          if (message.isUser) _buildAvatar(context),
        ],
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: message.isUser
            ? LinearGradient(
                colors: [Colors.grey[400]!, Colors.grey[500]!],
              )
            : LinearGradient(
                colors: [primaryColor, accentColor],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
      ),
      child: Center(
        child: Icon(
          message.isUser ? Icons.person_outline : Icons.auto_awesome,
          size: 18,
          color: Colors.white,
        ),
      ),
    );
  }
}