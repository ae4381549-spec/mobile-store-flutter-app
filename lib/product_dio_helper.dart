
import 'package:dio/dio.dart';
import 'product_model.dart';

class ProductDioHelper {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );
  static Future<List<ProductModel>> getMobiles() async {
    try {
      final response = await _dio.get('products/category/smartphones');
      
      if (response.statusCode == 200 && response.data != null) {
        List productsJson = response.data['products'];
        return productsJson.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        return [];
      }
    } catch (e) {
      print('Dio Error: $e');
      return [];
    }
  }
}