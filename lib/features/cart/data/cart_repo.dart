 

import 'package:app_hungry2/core/netwok/api_error.dart';
import 'package:app_hungry2/core/netwok/api_service.dart';
import 'package:app_hungry2/features/cart/data/cart_model.dart';

class CartRepo {
  final ApiService _apiService = ApiService();

  // ================== Add To Cart ==================
  Future<void> addToCart(CartRequestModel cartData) async {
    try {
      final res = await _apiService.post('/cart/add', cartData.toJson());
 
      if (res is ApiError) {
        throw ApiError(message: res.message);
      }

      
      return;
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  // ================== Get Cart ==================
  Future<GetCartResponse?> getCartData() async {
    try {
      final res = await _apiService.get("/cart");

      if (res is ApiError) {
        throw ApiError(message: res.message);
      }
 
      return GetCartResponse.fromJson(res);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  Future<void> removeCartItem(int id) async {
    try {  
      final res = await _apiService.delete('/cart/remove/$id', {});

      if (res is ApiError) {
        throw ApiError(message: res.message);
      } 
      if (res['status'] == false) {
         throw ApiError(message: res['message'] ?? "Failed to remove item");
      }

      return;  
    } catch (e) { 
      if (e is ApiError) rethrow;
      throw ApiError(message: 'Remove Item Error: ${e.toString()}');
    }
  }




}
