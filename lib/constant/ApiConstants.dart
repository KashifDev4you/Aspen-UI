class ApiConstants {
  ApiConstants._();

  static const String baseUrl = "https://dummyjson.com";

  static const int connectTimeoutSeconds = 20;

  // Auth endpoints
  //User Model
  static const String allUser = "users";
  static const String addUser = "/users/add";
  static const String userWithParameter = "users/search?q={{firstName}}";
  static const String userWithFilter = "users/filter?key=hair.color&value=Black";
  static const String userWithLimitSkip = "users?limit=5&skip=10";
  static const String userWithKeysSelected = "users?select=username,password";



  //Product Model
  static const String allproducts = "products";
  static const String productsWithPara = "products/search?q=samsung";
  static const String productsCategories = "products/categories";
  static const String productsFromCategories = "products/category/furniture";
  static const String newProduct = "products/add";
  static const String updateProduct = "products/1";
  static const String deleteProduct = "products/1";

  // Example authenticated endpoint (for future modules)
  static const String userProfile = "/users";
} 