import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_message.dart';
import '../models/api_response.dart';

class ChatService extends ChangeNotifier {
  final String baseUrl;
  final Function(String)? onError;
  
  List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String? _sessionId;
  bool _isInitialized = false;

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;

  ChatService({
    required this.baseUrl,
    this.onError,
  }) {
    _initSession();
  }

  Future<void> _initSession() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _sessionId = prefs.getString('chat_session_id');
      
      if (_sessionId == null) {
        _createNewSession();
      } else {
        _isInitialized = true;
        notifyListeners();
      }
    } catch (e) {
      _handleError('Session initialization failed');
    }
  }

  Future<void> _createNewSession() async {
    _sessionId = 'session_${DateTime.now().millisecondsSinceEpoch}_${_randomString(8)}';
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('chat_session_id', _sessionId!);
    _isInitialized = true;
    notifyListeners();
  }

  String _randomString(int length) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return List.generate(length, 
      (i) => chars[DateTime.now().microsecondsSinceEpoch % chars.length]).join();
  }

  void _handleError(String message) {
    if (onError != null) {
      onError!(message);
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<ApiResponse> sendMessage(String message) async {
    if (message.trim().isEmpty) {
      return ApiResponse.error('Message cannot be empty');
    }

    if (!_isInitialized) {
      await _initSession();
    }

    _isLoading = true;
    _messages.add(ChatMessage.fromUser(message));
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/chat/'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'message': message,
          'session_id': _sessionId,
        }),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final apiResponse = ApiResponse.fromJson(data);
        
        _messages.add(ChatMessage.fromBot(data));
        _isLoading = false;
        notifyListeners();
        
        return apiResponse;
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      _isLoading = false;
      final errorResponse = ApiResponse.error(e.toString());
      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: 'I apologize, but I\'m having trouble connecting. Please try again.',
        isUser: false,
        timestamp: DateTime.now(),
      ));
      notifyListeners();
      _handleError('Connection failed');
      return errorResponse;
    }
  }

  Future<void> startNewConversation() async {
    if (_sessionId != null) {
      try {
        await http.post(
          Uri.parse('$baseUrl/api/session/$_sessionId/clear/'),
        );
      } catch (_) {}
    }
    
    _messages.clear();
    await _createNewSession();
    notifyListeners();
  }

  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }
}