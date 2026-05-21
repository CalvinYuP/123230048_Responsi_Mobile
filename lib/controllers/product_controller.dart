import '../models/product_model.dart';
import '../services/api_service.dart';

class ProductController {
  static Future<List<Product>> getAllProducts() async {
    return await ApiService.fetchAllProducts();
  }

  static Future<Product> getProductDetail(int id) async {
    return await ApiService.fetchProductById(id);
  }
}
