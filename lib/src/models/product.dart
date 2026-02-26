class Product {
  final String name;
  final String brand;
  final String? useCase;
  final String? price;
  final int? relevanceScore;
  final String? keyBenefit;
  final String? whyRecommended;

  Product({
    required this.name,
    required this.brand,
    this.useCase,
    this.price,
    this.relevanceScore,
    this.keyBenefit,
    this.whyRecommended,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] ?? 'Product Name',
      brand: json['brand'] ?? 'Brand',
      useCase: json['use_case'] ?? json['description'],
      price: json['price']?.toString(),
      relevanceScore: json['relevance_score'] ?? json['relevance'],
      keyBenefit: json['key_benefit'],
      whyRecommended: json['why_recommended'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'brand': brand,
      'use_case': useCase,
      'price': price,
      'relevance_score': relevanceScore,
      'key_benefit': keyBenefit,
      'why_recommended': whyRecommended,
    };
  }
}