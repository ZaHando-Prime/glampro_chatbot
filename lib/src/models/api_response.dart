import 'product.dart';

class ApiResponse {
  final String response;
  final List<Product> products;
  final String sessionId;
  final bool success;
  final String? error;

  ApiResponse({
    required this.response,
    required this.products,
    required this.sessionId,
    this.success = true,
    this.error,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    List<Product> productList = [];
    if (json['products'] != null) {
      productList = (json['products'] as List)
          .map((p) => Product.fromJson(p))
          .toList();
    }

    return ApiResponse(
      response: json['response'] ?? '',
      products: productList,
      sessionId: json['session_id'] ?? '',
      success: json['status'] == 'success',
      error: json['error'],
    );
  }

  factory ApiResponse.error(String errorMessage) {
    return ApiResponse(
      response: 'Unable to connect. Please check your connection.',
      products: [],
      sessionId: '',
      success: false,
      error: errorMessage,
    );
  }
}