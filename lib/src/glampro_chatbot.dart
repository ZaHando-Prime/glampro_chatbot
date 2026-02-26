import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/chat_service.dart';
import 'widgets/message_bubble.dart';
import 'widgets/typing_indicator.dart';
import 'widgets/quick_queries.dart';

class BeautyChatbot extends StatefulWidget {
  final String apiBaseUrl;
  final Color primaryColor;
  final Color accentColor;
  final String? welcomeMessage;
  final bool showQuickQueries;
  final Function(String)? onError;
  final InputDecoration? inputDecoration;
  final Widget? customHeader;

  const BeautyChatbot({
    Key? key,
    required this.apiBaseUrl,
    required this.primaryColor,
    required this.accentColor,
    this.welcomeMessage,
    this.showQuickQueries = true,
    this.onError,
    this.inputDecoration,
    this.customHeader,
  }) : super(key: key);

  @override
  State<BeautyChatbot> createState() => _BeautyChatbotState();
}

class _BeautyChatbotState extends State<BeautyChatbot> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late ChatService _chatService;

  @override
  void initState() {
    super.initState();
    _chatService = ChatService(
      baseUrl: widget.apiBaseUrl,
      onError: widget.onError,
    );
    _messageController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _messageController.removeListener(_onTextChanged);
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {});
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage() async {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;

    _messageController.clear();
    await _chatService.sendMessage(message);
    _scrollToBottom();
  }

  void _handleQuickQuery(String query) {
    _messageController.text = query;
    _sendMessage();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _chatService,
      child: Consumer<ChatService>(
        builder: (context, service, child) {
          return Column(
            children: [
              if (widget.customHeader != null) widget.customHeader!,
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.only(top: 8, bottom: 8),
                  itemCount: service.messages.length + 
                      (service.isLoading ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == service.messages.length && service.isLoading) {
                      return TypingIndicator(
                        primaryColor: widget.primaryColor,
                        accentColor: widget.accentColor,
                      );
                    }
                    
                    final message = service.messages[index];
                    return MessageBubble(
                      message: message,
                      primaryColor: widget.primaryColor,
                      accentColor: widget.accentColor,
                    );
                  },
                ),
              ),
              if (widget.showQuickQueries && service.messages.isEmpty)
                QuickQueries(
                  onQuerySelected: _handleQuickQuery,
                  primaryColor: widget.primaryColor,
                  accentColor: widget.accentColor,
                ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: Colors.grey.withOpacity(0.2),
                            ),
                          ),
                          child: TextField(
                            controller: _messageController,
                            maxLines: null,
                            minLines: 1,
                            textCapitalization: TextCapitalization.sentences,
                            decoration: widget.inputDecoration ?? InputDecoration(
                              hintText: 'Ask about beauty products...',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 15,
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 14,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [
                              widget.primaryColor,
                              widget.accentColor,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 20,
                          ),
                          onPressed: _messageController.text.isEmpty || 
                              service.isLoading
                              ? null
                              : _sendMessage,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}