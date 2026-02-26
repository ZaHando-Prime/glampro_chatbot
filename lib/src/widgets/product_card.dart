import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isUser;
  final Color primaryColor;
  final Color accentColor;

  const ProductCard({
    Key? key,
    required this.product,
    required this.isUser,
    required this.primaryColor,
    required this.accentColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 4),
      decoration: BoxDecoration(
        color: isUser ? Colors.white.withOpacity(0.15) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isUser 
              ? Colors.white.withOpacity(0.2) 
              : Colors.grey.withOpacity(0.1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryColor, accentColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.spa,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: isUser ? Colors.white : const Color(0xFF2D3436),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        product.brand,
                        style: TextStyle(
                          fontSize: 13,
                          color: isUser 
                              ? Colors.white.withOpacity(0.8) 
                              : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                if (product.price != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: isUser 
                          ? Colors.white.withOpacity(0.2) 
                          : accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      product.price!,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: isUser ? Colors.white : accentColor,
                      ),
                    ),
                  ),
              ],
            ),
            if (product.useCase != null) ...[
              const SizedBox(height: 10),
              Text(
                product.useCase!,
                style: TextStyle(
                  fontSize: 13,
                  color: isUser 
                      ? Colors.white.withOpacity(0.9) 
                      : Colors.grey[700],
                  height: 1.4,
                ),
              ),
            ],
            if (product.relevanceScore != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: product.relevanceScore! / 100,
                        backgroundColor: isUser 
                            ? Colors.white.withOpacity(0.2) 
                            : Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          isUser ? Colors.white : accentColor,
                        ),
                        minHeight: 4,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${product.relevanceScore}% match',
                    style: TextStyle(
                      fontSize: 11,
                      color: isUser 
                          ? Colors.white.withOpacity(0.8) 
                          : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
            if (product.whyRecommended != null) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(
                    Icons.recommend,
                    size: 14,
                    color: isUser 
                        ? Colors.white.withOpacity(0.8) 
                        : accentColor,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      product.whyRecommended!,
                      style: TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: isUser 
                            ? Colors.white.withOpacity(0.8) 
                            : Colors.grey[600],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}