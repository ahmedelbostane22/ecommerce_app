class ApiServices {
  static String users(String userId) => 'users/$userId';
  static String userCart(String userId  , String cartId) => 'users/$userId/cart/$cartId';
  static String cart(String userId) => 'users/$userId/cart/';
  
 static String addPaymentMethod(String userId , String paymentMethodId) => 'users/$userId/paymentMethods/$paymentMethodId';
 static String getPaymentMethod(String userId) => 'users/$userId/paymentMethods';
 static String removePaymentMethod(String userId, String paymentMethodId) => 'users/$userId/paymentMethods/$paymentMethodId';
 static String getSelectedPaymentMethod(String userId , String paymentMethodId) => 'users/$userId/paymentMethods/$paymentMethodId';



  static String products () => 'products/';
  static String productsId(String productId) => 'products/$productId';  

   static String categories() => 'categories/';
   
   
   static String addLocations (String userId , String locationId) => 'users/$userId/locations/$locationId';
   static String locations(String userId) => 'users/$userId/locations/';
   static String userLocations(String userId, String locationId) => 'users/$userId/locations/$locationId';
   static String deleteLocation(String userId, String locationId) => 'users/$userId/locations/$locationId';
    static String userFavorites(String userId, String itemId) => 'users/$userId/favorites/$itemId';
    static String favorites(String userId) => 'users/$userId/favorites/';



//     static String favorites(String userId) =>
//     "users/$userId/favorites";

// static String userFavorites(String userId, String itemId) =>
//     "users/$userId/favorites/$itemId";

}